import os
import sys
import json
import time
import requests

def run():
    if len(sys.argv) < 3:
        print("Usage: python generate_fal.py <prompt_json_file> <output_file> [aspect_ratio]")
        sys.exit(1)

    prompt_file = sys.argv[1]
    output_file = sys.argv[2]
    aspect_ratio = sys.argv[3] if len(sys.argv) > 3 else "auto"

    env_path = os.path.join(os.path.dirname(__file__), '..', '.env')
    if not os.path.exists(env_path):
        print(f"ERROR: .env not found at {env_path}")
        sys.exit(1)

    api_key = None
    with open(env_path, 'r') as f:
        for line in f:
            if line.startswith('FAL_KEY='):
                api_key = line.strip().split('=', 1)[1].strip('"\'')
                break

    if not api_key:
        print("ERROR: FAL_KEY not found in .env")
        sys.exit(1)

    with open(prompt_file, 'r', encoding='utf-8') as f:
        prompt_json = json.load(f)

    image_input = prompt_json.pop("image_input", None)
    api_parameters = prompt_json.pop("api_parameters", {})

    prompt_string = json.dumps(prompt_json) if isinstance(prompt_json, dict) else str(prompt_json)

    # fal.ai model endpoint (default: flux-dev, can be overridden in api_parameters)
    model_id = api_parameters.pop("model_id", "fal-ai/flux/dev")

    submit_url = f"https://queue.fal.run/{model_id}"
    headers = {
        "Content-Type": "application/json",
        "Authorization": f"Key {api_key}"
    }

    payload = {
        "prompt": prompt_string,
        "image_size": {
            "width": 1024,
            "height": 1024
        },
        "num_images": 1,
        "enable_safety_checker": False
    }

    # Apply aspect ratio
    aspect_map = {
        "1:1": (1024, 1024),
        "4:5": (896, 1120),
        "5:4": (1120, 896),
        "3:4": (896, 1152),
        "4:3": (1152, 896),
        "16:9": (1344, 768),
        "9:16": (768, 1344),
    }

    ar = api_parameters.get("aspect_ratio", aspect_ratio)
    if ar in aspect_map:
        w, h = aspect_map[ar]
        payload["image_size"] = {"width": w, "height": h}

    if image_input:
        payload["image_url"] = image_input[0] if isinstance(image_input, list) else image_input

    print(f"Submitting task to fal.ai ({model_id})...")
    try:
        response = requests.post(submit_url, headers=headers, json=payload, timeout=30)
        response.raise_for_status()
        result = response.json()
    except Exception as e:
        print(f"ERROR submitting task: {e}")
        if 'response' in locals() and response is not None:
            print(response.text)
        sys.exit(1)

    request_id = result.get("request_id")
    if not request_id:
        # Synchronous response - image might be directly available
        images = result.get("images", [])
        if images:
            image_url = images[0].get("url", "")
            if image_url:
                print(f"Downloading image from {image_url}")
                img_resp = requests.get(image_url, timeout=60)
                img_resp.raise_for_status()
                with open(output_file, 'wb') as f:
                    f.write(img_resp.content)
                print(f"Successfully saved to {output_file}")
                sys.exit(0)
        print("ERROR: No request_id or images returned")
        print(json.dumps(result, indent=2))
        sys.exit(1)

    print(f"Task submitted. Request ID: {request_id}. Polling...")

    status_url = f"https://queue.fal.run/{model_id}/requests/{request_id}/status"
    result_url = f"https://queue.fal.run/{model_id}/requests/{request_id}"

    attempts = 0
    while attempts < 60:
        time.sleep(4)
        attempts += 1

        try:
            poll_resp = requests.get(status_url, headers=headers, timeout=15)
            poll_resp.raise_for_status()
            poll_result = poll_resp.json()
        except Exception as e:
            print(f"Poll {attempts} Error: {e}")
            continue

        status = poll_result.get("status")
        print(f"Poll {attempts}: status = {status}")

        if status == "COMPLETED":
            try:
                res_resp = requests.get(result_url, headers=headers, timeout=30)
                res_resp.raise_for_status()
                res_data = res_resp.json()
            except Exception as e:
                print(f"ERROR fetching result: {e}")
                sys.exit(1)

            images = res_data.get("images", [])
            if images and len(images) > 0:
                image_url = images[0].get("url", "")
                if image_url:
                    print(f"Downloading image from {image_url}")
                    try:
                        img_resp = requests.get(image_url, timeout=60)
                        img_resp.raise_for_status()
                        with open(output_file, 'wb') as f:
                            f.write(img_resp.content)
                        print(f"Successfully saved to {output_file}")
                        sys.exit(0)
                    except Exception as e:
                        print(f"ERROR downloading image: {e}")
                        sys.exit(1)

            print("ERROR: Could not find image URL in result. Dumping data:")
            print(json.dumps(res_data, indent=2))
            sys.exit(1)

        elif status == "FAILED":
            print("ERROR: Task failed on server side.")
            print(json.dumps(poll_result, indent=2))
            sys.exit(1)

    print("ERROR: Timed out waiting for job completion")
    sys.exit(1)

if __name__ == "__main__":
    run()

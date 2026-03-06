import os
import sys
import json
import requests

def run():
    if len(sys.argv) < 3:
        print("Usage: python get_fal_image.py <request_id> <output_file> [model_id]")
        sys.exit(1)

    request_id = sys.argv[1]
    output_file = sys.argv[2]
    model_id = sys.argv[3] if len(sys.argv) > 3 else "fal-ai/flux/dev"

    env_path = os.path.join(os.path.dirname(__file__), '..', '.env')
    api_key = None
    with open(env_path, 'r') as f:
        for line in f:
            if line.startswith('FAL_KEY='):
                api_key = line.strip().split('=', 1)[1].strip('"\'')
                break

    if not api_key:
        print("ERROR: FAL_KEY not found in .env")
        sys.exit(1)

    result_url = f"https://queue.fal.run/{model_id}/requests/{request_id}"
    headers = {
        "Content-Type": "application/json",
        "Authorization": f"Key {api_key}"
    }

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
            img_resp = requests.get(image_url, timeout=60)
            img_resp.raise_for_status()
            with open(output_file, 'wb') as f:
                f.write(img_resp.content)
            print(f"Successfully saved to {output_file}")
        else:
            print("No image URL found in result")
    else:
        status = res_data.get("status", "unknown")
        print(f"Task status: {status}")
        if status != "COMPLETED":
            print("Task not yet complete. Try again later.")

if __name__ == "__main__":
    run()

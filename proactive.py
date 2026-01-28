import requests
import json

def get_atlas_assets_by_type(asset_type, atlas_host, auth, limit=2000):
    print(f"Fetching assets of type: {asset_type}...")
    search_url = f"{atlas_host}/api/atlas/v2/search/basic"
    params = {
        "typeName": asset_type,
        "limit": limit,
        "classification": "_NOT_CLASSIFIED",
        "excludeDeletedEntities": True
    }
    
    try:
        response = requests.get(search_url, params=params, auth=auth)
        response.raise_for_status()
        return response.json().get('entities', [])
    except requests.exceptions.RequestException as e:
        print(f"    ERROR fetching assets of type '{asset_type}': {e}")
        return []

def classify_asset_with_llm(asset, tags, client, llm_model):
    asset_name = asset['displayText']
    asset_type = asset['typeName']

    system_prompt = "You are a data governance expert specializing in GDPR."
    user_prompt = f"""
    Classify the following data asset.
    For each sensitive classification you identify, you MUST provide the relevant GDPR article as evidence.
    Your response MUST be a valid JSON list of objects, where each object has a "tag" and an "evidence" key.
    Use tags from the following options: {tags}.
    If no tags apply, respond with an empty list: [].

    Asset Metadata to Classify:
    - Name: {asset_name}
    - Type: {asset_type}
    - Description: {asset.get('description', 'N/A')}
    """

    try:
        response = client.chat.completions.create(
            model=llm_model,
            messages=[
                {"role": "system", "content": system_prompt},
                {"role": "user", "content": user_prompt}
            ],
            temperature=0.1,
            max_tokens=400,
            tool_choice="none"
        )

        content = response.choices[0].message.content.strip()
        structured_response = None
            
        try:
            structured_response = json.loads(content)
        except json.JSONDecodeError:
            print(f"    -> Initial JSON parsing failed. Attempting to repair...")
            match = re.search(r'\[.*\]', content, re.DOTALL)
            if match:
                repaired_json_str = match.group(0)
                try:
                    structured_response = json.loads(repaired_json_str)
                    print(f"    -> JSON repair successful.")

                except json.JSONDecodeError:
                    print(f"    -> JSON repair failed. Invalid JSON: '{repaired_json_str}'")
            else:
                print(f"    -> Could not find a JSON list in the LLM response: '{content}'")
        if structured_response is not None:
            if structured_response:
                tags_to_apply = [item['tag'] for item in structured_response if 'tag' in item and isinstance(item, dict)]
                evidence_string = json.dumps(structured_response)
                
                return tags_to_apply, evidence_string
            else:
                return [], None
    except Exception as e:
        print(f"    -> An unexpected error occurred in the LLM call: {e}")
        return [], None

def apply_tags_to_atlas(asset_guid, tags, atlas_host, auth):
    for tag in tags:
        apply_url = f"{atlas_host}/api/atlas/v2/entity/guid/{asset_guid}/classifications"
        headers = {"Content-Type": "application/json"}
        payload = [{"typeName": tag}]
    
        response = requests.post(apply_url, headers=headers, json=payload, auth=auth)
        response.raise_for_status()
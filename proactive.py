import requests
import json
import re
import logging

def get_atlas_assets_by_type(asset_type, atlas_host, auth, limit=2000, logger=None):
    if logger is None:
        logger = logging.getLogger(__name__)
    logger.info(f"Fetching assets of type: {asset_type}...")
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
        logger.error(f"ERROR fetching assets of type '{asset_type}': {e}")
        return []


def parse_json_response(content, logger):
    """Parse LLM response and extract JSON. Returns (structured_response, error)."""
    try:
        return json.loads(content), None
    except json.JSONDecodeError:
        logger.debug(f"Initial JSON parsing failed. Attempting repair...")
        match = re.search(r'\[.*\]', content, re.DOTALL)
        if match:
            try:
                return json.loads(match.group(0)), None
            except json.JSONDecodeError:
                return None, f"JSON repair failed: '{match.group(0)}'"
        return None, f"No JSON found in response: '{content}'"


def classify_asset_with_llm(asset, tags, client, llm_model, reasoning_effort="none", logger=None):
    """Single LLM classification attempt. Returns (tags, evidence) or raises exception."""
    if logger is None:
        logger = logging.getLogger(__name__)
    qualified_name = asset['attributes'].get('qualifiedName', '')
    asset_type = asset.get('typeName', '')

    # Parse qualifiedName: db.table.column@namespace
    parts = qualified_name.split('.')
    if len(parts) >= 2:
        db = parts[0].split('@')[0]
        table = parts[1]
        column = parts[2].split('@')[0] if len(parts) > 2 else ''
    else:
        db, table, column = '', '', qualified_name

    system_prompt = "You are a data governance expert specializing in GDPR and personal data classification. Your task is to identify sensitive data attributes (PII) in database columns. Classify ONLY if the column contains data that could identify a natural person. Respond ONLY with valid JSON - no explanations outside the JSON structure."
    user_prompt = f"""
    Classify the following database column for PII sensitivity.

    COLUMN TO CLASSIFY:
    - Column: {column}
    - Table: {table}
    - Database: {db}
    - Type: {asset_type}

    PII DEFINITION:
    Personal Data includes any information relating to an identified or identifiable natural person:
    - Direct identifiers: name, SSN, email, phone, address, IP address
    - Indirect identifiers: date of birth, gender, occupation
    - Special categories: health, biometric, genetic, ethnic origin, political opinions

    RESPONSE FORMAT:
    Return a JSON array. Each object must have "tag" and "evidence" keys.
    Example: [{{"tag": "PII", "evidence": "GDPR Article 9 - Health data"}}]
    If no PII found, return: []

    TAGS AVAILABLE: {tags}


    IMPORTANT: Respond with ONLY valid JSON.
    """

    logger.debug(f"Classifying: {db}.{table}.{column}")

    response = client.chat.completions.create(
        model=llm_model,
        messages=[
            {"role": "system", "content": system_prompt},
            {"role": "user", "content": user_prompt}
        ],
        temperature=0.1,
        max_tokens=1024,
        tool_choice="none",
        reasoning_effort=reasoning_effort
    )

    content = response.choices[0].message.content.strip()
    logger.debug(f"LLM raw response: {content}")

    structured_response, error = parse_json_response(content, logger)
    if error:
        logger.error(error)
        raise ValueError(error)

    if structured_response:
        tags_to_apply = [item['tag'] for item in structured_response if 'tag' in item and isinstance(item, dict)]
        evidence_string = json.dumps(structured_response)
        return tags_to_apply, evidence_string
    else:
        return [], None


def apply_tags_to_atlas(asset_guid, tags, atlas_host, auth):
    for tag in tags:
        apply_url = f"{atlas_host}/api/atlas/v2/entity/guid/{asset_guid}/classifications"
        headers = {"Content-Type": "application/json"}
        payload = [{"typeName": tag}]
    
        response = requests.post(apply_url, headers=headers, json=payload, auth=auth)
        response.raise_for_status()
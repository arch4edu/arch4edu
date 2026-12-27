#!/usr/bin/env python
import json
import os
import sys
from pathlib import Path

POLICY_PATH = Path("/etc/vscode/policy.json")
STATE_PATH = Path("/var/lib/rscode-marketplace/state.json")
POLICY_NAME = "ExtensionStores"
MARKETPLACE_STORES = [
    {
        "id": "marketplace",
        "name": "Visual Studio Marketplace",
        "type": "vscode",
        "url": "https://marketplace.visualstudio.com/_apis/public/gallery",
        "verify": "none",
    }
]


def read_json_object(path):
    try:
        text = path.read_text()
    except FileNotFoundError:
        return {}
    try:
        value = json.loads(text)
    except json.JSONDecodeError as error:
        raise SystemExit(f"rscode-marketplace: {path} is not valid JSON: {error}")
    if not isinstance(value, dict):
        raise SystemExit(f"rscode-marketplace: {path} is not a JSON object")
    return value


def write_json(path, value):
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_name(path.name + ".tmp")
    temporary.write_text(json.dumps(value, indent=2) + "\n")
    os.replace(temporary, path)


def apply(policy_path=POLICY_PATH, state_path=STATE_PATH):
    policy = read_json_object(policy_path)
    if not state_path.exists():
        write_json(
            state_path,
            {
                "had_key": POLICY_NAME in policy,
                "previous": policy.get(POLICY_NAME),
                "file_existed": policy_path.exists(),
                "dir_existed": policy_path.parent.exists(),
            },
        )
    policy[POLICY_NAME] = MARKETPLACE_STORES
    write_json(policy_path, policy)


def revert(policy_path=POLICY_PATH, state_path=STATE_PATH):
    state_exists = state_path.exists()
    state = read_json_object(state_path) if state_exists else {}
    if policy_path.exists():
        policy = read_json_object(policy_path)
        if state_exists:
            if state.get("had_key"):
                policy[POLICY_NAME] = state.get("previous")
            else:
                policy.pop(POLICY_NAME, None)
        elif policy.get(POLICY_NAME) == MARKETPLACE_STORES:
            policy.pop(POLICY_NAME, None)
        if policy or not state_exists or state.get("file_existed", True):
            write_json(policy_path, policy)
        else:
            policy_path.unlink()
            if not state.get("dir_existed", True):
                try:
                    policy_path.parent.rmdir()
                except OSError:
                    pass
    if state_path.exists():
        state_path.unlink()
        try:
            state_path.parent.rmdir()
        except OSError:
            pass


def main():
    if "-R" in sys.argv[1:]:
        revert()
    else:
        apply()


if __name__ == "__main__":
    main()

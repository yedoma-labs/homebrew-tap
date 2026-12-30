#!/usr/bin/env python3
"""Moves every formula to the latest release of the repository that its URLs point at."""

import json
import pathlib
import re
import subprocess

DOWNLOAD = re.compile(
    r'url "https://github\.com/(?P<repo>[^/"]+/[^/"]+)/releases/download/[^/"]+/(?P<asset>[^/"]+)"'
    r'(?P<gap>\s+)sha256 "[0-9a-f]{64}"'
)

releases = {}


def latest(repo):
    if repo not in releases:
        releases[repo] = json.loads(subprocess.check_output(["gh", "api", f"repos/{repo}/releases/latest"]))
    return releases[repo]


def update(match):
    repo, asset = match["repo"], match["asset"]
    release = latest(repo)
    tag = release["tag_name"]
    digest = next((a.get("digest") or "" for a in release["assets"] if a["name"] == asset), "")
    if not digest.startswith("sha256:"):
        raise SystemExit(f"{repo} {tag}: no checksum for {asset}")
    url = f"https://github.com/{repo}/releases/download/{tag}/{asset}"
    return f'url "{url}"{match["gap"]}sha256 "{digest.removeprefix("sha256:")}"'


for formula in sorted(pathlib.Path(__file__).resolve().parent.parent.glob("Formula/*.rb")):
    text = formula.read_text()
    new = DOWNLOAD.sub(update, text)
    if new != text:
        formula.write_text(new)
        print(f"updated {formula.name}")

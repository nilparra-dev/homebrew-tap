"""Update the formula from a published Tonka release. Requires the GitHub CLI."""

import json
from pathlib import Path
import re
import subprocess
import sys


if len(sys.argv) != 2 or not re.fullmatch(r"v\d+\.\d+\.\d+(-rc\.\d+)?", sys.argv[1]):
    sys.exit("Usage: python scripts/update-tonka.py v0.1.0-rc.1")

tag = sys.argv[1]
version = tag[1:]
release = json.loads(subprocess.check_output([
    "gh", "api", f"repos/nilparra-dev/tonka/releases/tags/{tag}",
]))
if release["draft"] or release["tag_name"] != tag:
    sys.exit(f"Expected a published release for {tag}")
digests = {item["name"]: item["digest"] for item in release["assets"]}


def replace_checksum(match):
    filename = f"tonka-{version}-{match['target']}.tar.gz"
    digest = digests.get(filename)
    if not digest or not re.fullmatch(r"sha256:[0-9a-f]{64}", digest):
        sys.exit(f"Missing SHA-256 for {filename}")
    return match["prefix"] + digest.removeprefix("sha256:")


formula = Path(__file__).resolve().parents[1] / "Formula/tonka.rb"
source = formula.read_text(encoding="utf-8")
source, versions = re.subn(r'^  version "[^"]+"$', f'  version "{version}"', source, flags=re.M)
source, hashes = re.subn(
    r'(?P<prefix>tonka-#\{version\}-(?P<target>[\w-]+)\.tar\.gz"\n +sha256 ")[0-9a-f]{64}',
    replace_checksum, source,
)
if (versions, hashes) != (1, 4):
    sys.exit("Expected one version and four checksums. Check the formula layout.")
formula.write_text(source, encoding="utf-8", newline="\n")

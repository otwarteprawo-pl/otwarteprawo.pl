#!/bin/sh
# Packs the ChatGPT plugin for OpenAI's plugin directory.
# OpenAI's manifests, plugin.json and mcp.json, live in openai/, outside the Claude plugin's
# folder: from an organisation that is not Verified, Anthropic's directory accepts only the
# files its policy lists, and it refused the folder while they sat in it. The skills have one source,
# plugins/otwarteprawo/skills/, and the logo is the Claude plugin's .claude-plugin/icon.png.
# The ZIP is assembled in a staging directory with the layout OpenAI reads: plugin.json and
# mcp.json at its root, skills/, and assets/icon.png, the path plugin.json names.
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
out="$root/otwarteprawo-openai.zip"
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
cp "$root/openai/plugin.json" "$root/openai/mcp.json" "$stage/"
cp -R "$root/plugins/otwarteprawo/skills" "$stage/skills"
mkdir "$stage/assets"
cp "$root/plugins/otwarteprawo/.claude-plugin/icon.png" "$stage/assets/icon.png"
rm -f "$out"
cd "$stage"
zip -qrX "$out" plugin.json mcp.json skills assets
unzip -l "$out"

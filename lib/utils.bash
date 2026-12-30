#!/usr/bin/env bash

set -euo pipefail

PYPI_PACKAGE_URL="https://pypi.org/pypi/ansible"
TOOL_NAME="ansible"
TOOL_TEST="ansible --version"

fail() {
	echo -e "asdf-$TOOL_NAME: $*"
	exit 1
}

curl_opts=(-fsSL)

sort_versions() {
	sed 'h; s/[+-]/./g; s/.p\([[:digit:]]\)/.z\1/; s/$/.z/; G; s/\n/ /' | LC_ALL=C sort -t. -k 1,1n -k 2,2n -k 3,3n -k 4,4n -k 5,5n | awk '{print $2}'
}

list_all_versions() {
	curl "${curl_opts[@]}" "${PYPI_PACKAGE_URL}/json" | python3 -c '
import json
import re
import sys

data = json.load(sys.stdin)
versions = []
for version, files in data["releases"].items():
	if not re.fullmatch(r"[0-9]+(?:\.[0-9]+)*", version):
		continue
	if files and all(f.get("yanked", False) for f in files):
		continue
	versions.append(version)
print("\n".join(versions))
'
}

pypi_wheel_url() {
	local version="$1"
	curl "${curl_opts[@]}" "${PYPI_PACKAGE_URL}/${version}/json" | python3 -c '
import json
import sys

data = json.load(sys.stdin)
for f in data["urls"]:
	if f["packagetype"] == "bdist_wheel" and not f["yanked"]:
		print(f["url"])
		break
'
}

download_release() {
	local version filename url
	version="$1"
	filename="$2"

	url="$(pypi_wheel_url "$version")"
	if [ -z "$url" ]; then
		fail "Could not find a wheel for $TOOL_NAME $version"
	fi

	echo "* Downloading $TOOL_NAME release $version..."
	curl "${curl_opts[@]}" --output "$filename" "$url" || fail "Could not download $url"
}

install_version() {
	local install_type="$1"
	local version="$2"
	local install_path="${3%/bin}/bin"
	local venv_path="${install_path%/bin}"

	if [ "$install_type" != "version" ]; then
		fail "asdf-$TOOL_NAME supports release installs only"
	fi

	(
		local wheels=("$ASDF_DOWNLOAD_PATH"/*.whl)
		if [ ! -f "${wheels[0]}" ]; then
			fail "Could not find a downloaded wheel for $TOOL_NAME $version"
		fi

		mkdir -p "$install_path"
		python3 -m venv "$venv_path" || fail "Could not create Python virtual environment"
		"$install_path/pip" install --disable-pip-version-check "${wheels[0]}" ||
			fail "Could not install $TOOL_NAME $version"

		local tool_cmd
		tool_cmd="$(echo "$TOOL_TEST" | cut -d' ' -f1)"
		test -x "$install_path/$tool_cmd" || fail "Expected $install_path/$tool_cmd to be executable."

		echo "$TOOL_NAME $version installation was successful!"
	) || (
		rm -rf "$venv_path"
		fail "An error occurred while installing $TOOL_NAME $version."
	)
}

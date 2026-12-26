#!/usr/bin/env bats

# Renders the template for a work or personal machine, then loads it.
load_functions() {
	printf '[data]\nwork = %s\n' "$1" >"$BATS_TEST_TMPDIR/chezmoi.toml"
	chezmoi -c "$BATS_TEST_TMPDIR/chezmoi.toml" --config-format=toml \
		--source "$BATS_TEST_DIRNAME/../.." --destination "$BATS_TEST_TMPDIR/home" \
		execute-template --file "$BATS_TEST_DIRNAME/10-functions.sh.tmpl" \
		>"$BATS_TEST_TMPDIR/10-functions.sh"
	source "$BATS_TEST_TMPDIR/10-functions.sh"
}

@test "cleanup removes macos metadata files and nothing else" {
	load_functions false
	mkdir -p "$BATS_TEST_TMPDIR/files/nested"
	cd "$BATS_TEST_TMPDIR/files"
	touch .DS_Store nested/._photo.jpg nested/photo.jpg

	run cleanup

	[ "$status" -eq 0 ]
	[ "$output" = "Removed 2 files" ]
	[ ! -e .DS_Store ]
	[ ! -e nested/._photo.jpg ]
	[ -e nested/photo.jpg ]
}

@test "a work machine gets the coach console shortcuts" {
	load_functions true
	[ "$(type -t @stage)" = function ]
	[ "$(type -t @production)" = function ]
}

@test "a personal machine does not get the coach console shortcuts" {
	load_functions false
	[ "$(type -t fco)" = function ]
	[ -z "$(type -t @stage)" ]
	[ -z "$(type -t @production)" ]
}

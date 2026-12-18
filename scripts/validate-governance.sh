#!/usr/bin/env bash

set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_root"

failures=0

require_file() {
  local path="$1"
  if [[ ! -f "$path" ]]; then
    printf 'Missing required file: %s\n' "$path" >&2
    failures=$((failures + 1))
  fi
}

require_text() {
  local path="$1"
  local text="$2"
  if ! grep -Fq -- "$text" "$path"; then
    printf 'Missing required text in %s: %s\n' "$path" "$text" >&2
    failures=$((failures + 1))
  fi
}

required_files=(
  AGENTS.md
  PROJECT-RECIPE.md
  SPEC.md
  README.md
  SECURITY.md
  DEFERRED-SCOPE.md
  .editorconfig
  docs/CHANGELOG.md
  docs/USER-STORIES.md
  docs/VERIFICATION.md
  docs/UI-DESIGN.md
)

for path in "${required_files[@]}"; do
  require_file "$path"
done

require_text docs/USER-STORIES.md '### [US-'
require_text AGENTS.md 'SPEC.md'
require_text PROJECT-RECIPE.md 'SPEC.md'
require_text README.md 'SPEC.md'
require_text AGENTS.md 'docs/UI-DESIGN.md'
require_text PROJECT-RECIPE.md 'docs/UI-DESIGN.md'
require_text README.md 'docs/UI-DESIGN.md'
require_text docs/UI-DESIGN.md '## Design lifecycle'
require_text docs/UI-DESIGN.md '## UXPeak-inspired review guidance'
require_text docs/CHANGELOG.md '## Version history'
require_text docs/CHANGELOG.md '- User story:'
require_text docs/CHANGELOG.md '- Verification and evidence:'
require_text docs/VERIFICATION.md '## Initial verification'
require_text docs/VERIFICATION.md '### 2026-12-05 [CHANGE-003]'
require_text .editorconfig 'max_line_length = 120'

if grep -Fq -- '- Review status: Pending verification' CHANGELOG.md; then
  printf 'Unreconciled pending review remains in CHANGELOG.md\n' >&2
  failures=$((failures + 1))
fi

if ! git diff --check; then
  printf 'Whitespace errors found by git diff --check\n' >&2
  failures=$((failures + 1))
fi

source_extensions="bash c cc cpp cs go h hpp java js jsx kt php py rb rs sh swift ts tsx zsh"

while IFS= read -r -d '' path; do
  extension="${path##*.}"
  case " $source_extensions " in
    *" $extension "*)
      if ! awk -v path="$path" '
        length($0) > 120 {
          print path ":" NR ": line exceeds 120 characters"
          bad = 1
        }
        END { exit bad }
      ' "$path"; then
        failures=$((failures + 1))
      fi
      ;;
  esac
done < <(git ls-files -z --cached --others --exclude-standard)

if (( failures > 0 )); then
  printf 'Governance validation failed with %d issue(s).\n' "$failures" >&2
  exit 1
fi

printf '%s\n' 'Governance validation passed.'

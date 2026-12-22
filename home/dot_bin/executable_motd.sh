#!/bin/sh

# The art should be roughly square (about twice as many columns as rows) and at
# most 45 columns wide, to sit well next to the information.
DIR_MOTDS="$HOME/.local/share/ascii"
INFO_WIDTH=54 # columns to keep free for the information next to the art

motds=$(ls "$DIR_MOTDS" 2>/dev/null)
length_motds=$(printf '%s\n' "$motds" | grep -c .)

_help() {
  echo "Description: A collection of terminal motds."
  echo
  echo "Usage: motd.sh [OPTION] [SCRIPT NAME/INDEX]"
  echo
  printf "  %-3s\t%s\n" \
    "-h" "Print this help." \
    "-l" "List all installed motds." \
    "-r" "Run a random motd." \
    "-e" "Run a specified motd by NAME or INDEX."
}

_list() {
  echo "There are $length_motds installed motds:"
  i=1
  for script in $motds; do
    printf "%d\t%s\n" "$i" "$script"
    i=$((i + 1))
  done
}

# Show a motd as the logo of fastfetch, or on its own if fastfetch is missing.
_show() {
  command -v fastfetch >/dev/null 2>&1 || exec "$1"
  # Drop blank lines around the art, so that it lines up with the information.
  art=$("$1" | sed '/[^[:space:]]/,$!d')
  esc=$(printf '\033')
  width=$(printf '%s\n' "$art" | sed "s/$esc\\[[0-9;]*m//g" | wc -L)
  columns=$(stty size 2>/dev/null </dev/tty | cut -d' ' -f2)
  [ "${columns:-0}" -gt 0 ] || columns=80
  if [ $((width + INFO_WIDTH)) -le "$columns" ]; then
    position=left
  else
    position=top
  fi
  printf '%s\n' "$art" | fastfetch --logo-type file-raw --logo - --logo-position "$position"
}

_random() {
  # No motds installed: show the system information with the usual OS logo.
  if [ "$length_motds" -eq 0 ]; then
    command -v fastfetch >/dev/null 2>&1 && fastfetch
    exit 0
  fi
  random_index=$(od -An -N2 -tu2 /dev/urandom | awk -v max="$length_motds" '{print ($1 % max) + 1}')
  chosen_script=$(printf '%s\n' "$motds" | sed -n "${random_index}p")
  _show "$DIR_MOTDS/$chosen_script"
}

_run_motd() {
  input="$1"
  if printf '%s\n' "$input" | grep -Eq '^[0-9]+$'; then
    if [ "$input" -lt 1 ] || [ "$input" -gt "$length_motds" ]; then
      echo "Error: Invalid index '$input'. Use 1-$length_motds." >&2
      exit 1
    fi
    script_name=$(printf '%s\n' "$motds" | sed -n "${input}p")
  else
    if [ ! -f "$DIR_MOTDS/$input" ]; then
      echo "Error: The '$input' script does not exist." >&2
      exit 1
    fi
    script_name="$input"
  fi
  _show "$DIR_MOTDS/$script_name"
}

case "$#" in
0)
  _help
  ;;
1)
  case "$1" in
  -h) _help ;;
  -l) _list ;;
  -r) _random ;;
  *)
    echo "Error: Invalid option '$1'." >&2
    exit 1
    ;;
  esac
  ;;
2)
  case "$1" in
  -e)
    _run_motd "$2"
    ;;
  *)
    echo "Error: Invalid option '$1'." >&2
    exit 1
    ;;
  esac
  ;;
*)
  echo "Input error, too many arguments." >&2
  exit 1
  ;;
esac

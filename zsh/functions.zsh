# Simple terminal AI helpers
ai() {
  ollama run "$OLLAMA_MODEL" "$*"
}

aicmd() {
  cmd=$(ollama run "$OLLAMA_MODEL" "Return ONLY the bash command without explanation: $*")

  echo ""
  echo "Generated command:"
  echo "  $cmd"
  echo ""

  read "choice?Run [r], edit [e], or cancel [c]: "

  case $choice in
    r|R)
      eval "$cmd"
      ;;
    e|E)
      echo ""
      edited="$cmd"
      vared -p "Edit command: " edited
      eval "$edited"
      ;;
    *)
      echo "Cancelled."
      ;;
  esac
}

aiexplain() {
  ollama run "$OLLAMA_MODEL" "Explain this terminal error and how to fix it: $*"
}

ailog() {
  input=$(cat)
  ollama run "$OLLAMA_MODEL" "Explain this terminal output:\n$input"
}

aifix() {
  ollama run "$OLLAMA_MODEL" "Fix this bash command and return the correct command only: $*"
}

aicode() {
  ollama run "$OLLAMA_MODEL" "Write code for: $*"
}

aifixlast() {
  cmd=$(fc -ln -1)
  ollama run "$OLLAMA_MODEL" "Fix this bash command and return the corrected command only: $cmd"
}

aiexplainlast() {
  cmd=$(fc -ln -1)
  ollama run "$OLLAMA_MODEL" "Explain what this command does and possible issues: $cmd"
}

dsl() {
  docker service logs -f "$(docker service ls --format '{{.Name}}' | fzf)"
}

dexec() {
  local cid=""
  local target_name=""

  if [ -n "$1" ]; then
    target_name="$1"
  fi

  if [ -z "$cid" ] && [ -n "$target_name" ]; then
    cid=$(docker ps --format '{{.ID}} {{.Names}}' | awk -v name="$target_name" '$2 ~ name { print $1; exit }')
  fi

  if [ -z "$cid" ]; then
    cid=$(docker ps --format '{{.ID}} {{.Names}}' | fzf | awk '{print $1}')
  fi

  [ -z "$cid" ] && return

  docker exec -it "$cid" sh -c '
    if command -v bash >/dev/null 2>&1; then
      exec bash
    elif command -v ash >/dev/null 2>&1; then
      exec ash
    else
      exec sh
    fi
  '
}

drun() {
  local cid="${DRUN_CID:-}"
  local target_name=""
  local -a exec_flags

  if [ -n "$1" ]; then
    target_name="$1"
  fi

  if [ -z "$cid" ] && [ -n "$target_name" ]; then
    cid=$(docker ps --format '{{.ID}} {{.Names}}' | awk -v name="$target_name" '$2 ~ name { print $1; exit }')
    if [ -n "$cid" ]; then
      shift
    fi
  fi

  if [ -z "$cid" ]; then
    cid=$(docker ps --format '{{.ID}} {{.Names}}' | fzf | awk '{print $1}')
  fi
  [ -z "$cid" ] && return

  if [ "${DRUN_NO_TTY:-0}" = "1" ]; then
    exec_flags=(-i)
  else
    exec_flags=(-it)
  fi

  docker exec "${exec_flags[@]}" "$cid" "$@"
}

kread() {
  local env="$1"
  local topic="$2"

  if [ -z "$env" ] || [ -z "$topic" ]; then
    echo "Usage: kread <dev|prod> <topic>"
    return 1
  fi

  case "$env" in
    dev)
      dcdev2 || return 1
      ;;
    prod)
      dcprod2 || return 1
      ;;
    *)
      echo "Invalid environment: '$env' (expected: dev or prod)"
      return 1
      ;;
  esac

  DRUN_NO_TTY=1 drun kafka-2 kafka-console-consumer \
    --bootstrap-server kafka-1:9092 \
    --topic "$topic" \
    --from-beginning
}

function basalt-claude --description "Start Claude Code on the local Basalt LLM"
    set -l url http://127.0.0.1:8080

    set -l health (curl -s --max-time 5 "$url/health" | string collect)
    set -l model (printf '%s' "$health" | jq -r '.model // empty' 2>/dev/null)
    set -l context (printf '%s' "$health" | jq -r '.max_context // empty' 2>/dev/null)
    if test -z "$model"
        echo "Basalt is not answering on $url. Start it with basalt-start in another terminal." >&2
        return 1
    end

    set -lx ANTHROPIC_BASE_URL $url
    set -lx ANTHROPIC_AUTH_TOKEN basalt
    set -lx ANTHROPIC_API_KEY ""
    # Every model tier, so background tasks and subagents stay local too
    set -lx ANTHROPIC_MODEL $model
    set -lx ANTHROPIC_DEFAULT_FABLE_MODEL $model
    set -lx ANTHROPIC_DEFAULT_OPUS_MODEL $model
    set -lx ANTHROPIC_DEFAULT_SONNET_MODEL $model
    set -lx ANTHROPIC_DEFAULT_HAIKU_MODEL $model
    set -lx CLAUDE_CODE_SUBAGENT_MODEL $model
    set -lx CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC 1
    test -n "$context"; and set -lx CLAUDE_CODE_MAX_CONTEXT_TOKENS $context

    claude $argv
end

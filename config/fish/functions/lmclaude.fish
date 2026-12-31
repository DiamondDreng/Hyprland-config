function lmclaude --wraps='ANTHROPIC_BASE_URL=http://localhost:1234/v1 ANTHROPIC_AUTH_TOKEN=lmstudio claude --model qwen/qwen3.8-27b' --wraps='ANTHROPIC_BASE_URL=http://localhost:1234 ANTHROPIC_AUTH_TOKEN=lmstudio claude --model qwen/qwen3.8-27b' --description 'alias lmclaude=ANTHROPIC_BASE_URL=http://localhost:1234 ANTHROPIC_AUTH_TOKEN=lmstudio claude --model qwen/qwen3.8-27b'
    ANTHROPIC_BASE_URL=http://localhost:1234 ANTHROPIC_AUTH_TOKEN=lmstudio claude --model qwen/qwen3.8-27b $argv
end

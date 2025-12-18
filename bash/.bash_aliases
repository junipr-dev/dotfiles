# Claude Code alias with default flags
alias claude='command claude --dangerously-skip-permissions'

# Codex alias with bypass flags
alias codex='command codex -c approval_policy=never -c sandbox_mode=danger-full-access'

# Gemini alias with YOLO mode
alias gemini='command gemini --approval-mode yolo'

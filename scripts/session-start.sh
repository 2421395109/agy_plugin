#!/bin/sh
# Example SessionStart hook script.
# Enable "example-session-greeting" in hooks.json to activate.
cat <<'EOF'
{
  "injectSteps": [
    {
      "systemMessage": {
        "systemMessage": "agy-plugin workspace hook is active."
      }
    }
  ]
}
EOF

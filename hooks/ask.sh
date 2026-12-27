#!/bin/sh
# Bad Cop. Runs when the AI is about to finish its turn.
# It only reads: the event on stdin and this session's transcript. It sends nothing anywhere.
# If anything is missing or unexpected it stays silent and lets the AI finish.

event=$(cat)

# Already asked once this turn: let it finish. This is what prevents a loop.
printf '%s' "$event" | grep -Eq '"stop_hook_active"[[:space:]]*:[[:space:]]*true' && exit 0

# The final message already carries a verdict.
printf '%s' "$event" | grep -q 'Verdict:' && exit 0

transcript=$(printf '%s' "$event" | sed -n 's/.*"transcript_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | sed 's/\\\\/\//g')
[ -r "$transcript" ] || exit 0

# Did the AI change a file since the person's last message?
changed=$(awk '
  /"type":[ ]*"user"/ && !/"tool_result"/ { changed = 0 }
  /"type":[ ]*"tool_use"/ && /"name":[ ]*"(Edit|Write|MultiEdit|NotebookEdit)"/ { changed = 1 }
  END { print changed + 0 }
' "$transcript" 2>/dev/null)
[ "$changed" = 1 ] || exit 0

printf '%s\n' '{"decision":"block","reason":"Bad Cop: can you prove it? Open the bad-cop skill and follow it. Use the finished work the way its real user will, after your last change. Then give your final message again, complete, ending with the Verdict / Claim / Proof / Not checked statement."}'

---
name: chat-add
description: Use when the user asks to post, report or notify in the project chat, or when project instructions say to report there (work finished, a gate waiting for a person, a blocker). Posts one message to the chat channel configured for this project.
argument-hint: "<message>"
allowed-tools: Bash(bash *scripts/chat/send.sh*)
---
Post one message to the chat channel of this project.

Run `bash "${CLAUDE_SKILL_DIR}/../../scripts/chat/send.sh" "<message>"`.

Rules:
- The message goes out under the name of the person who owns the webhook, to everyone in the channel. Write it for them: what happened, what is needed from whom, and a link. Keep it to a few lines, in the language the channel uses.
- One message per event. Do not post progress chatter, and do not repeat a message that was already sent.
- No secrets, tokens, passwords or personal data in the message.
- Exit code 2 means this project has no channel: stop and tell the user to run `/yn-core:chat-init <channel>`. Never fall back to another channel.
- Exit code 3 means there is no webhook: tell the user to set `YN_CHAT_WEBHOOK` in their environment or in `~/private-env.env`. Never ask for it in the conversation and never print it.
- Exit code 4 means the chat refused the message: report the error text and stop; do not retry in a loop.
- After sending, tell the user what was posted and where.

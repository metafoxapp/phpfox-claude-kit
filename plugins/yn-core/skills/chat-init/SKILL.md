---
name: chat-init
description: Set the chat channel of this project (one channel per project, stored in .yn/chat/config.yaml).
argument-hint: "<channel, e.g. chat12345>"
disable-model-invocation: true
allowed-tools: Bash(bash *scripts/chat/init.sh*)
---
Every project must have its own chat channel. The channel id is not a secret and is committed with the project; the webhook is personal and never goes into the project.

1. Take the channel from the argument. From a chat link, it is the value of `IM_DIALOG` (for example `chat12345`). If none was given, ask for it; do not guess and do not reuse the channel of another project.
2. Run `bash "${CLAUDE_SKILL_DIR}/../../scripts/chat/init.sh" <channel>`.
3. Tell the user that `.yn/chat/config.yaml` should be committed, and that each person needs their own webhook in `YN_CHAT_WEBHOOK` (or `BITRIX_WEBHOOK`), in the environment or in `~/private-env.env`. Never ask the user to paste the webhook into the conversation.

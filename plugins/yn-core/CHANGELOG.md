# Changelog: yn-core

## 0.2.0

- Tool mới **chat**: mỗi project có một channel chat riêng, Claude gửi tin vào đó.
- `chat-init <channel>` ghi channel vào `.yn/chat/config.yaml`. ID channel không phải bí mật nên file này được commit.
- `chat-add <message>` gửi một tin vào channel của project. Project chưa có channel thì lệnh dừng với mã 2, không gửi sang channel khác.
- Webhook là của từng người và không bao giờ nằm trong project: đọc từ `YN_CHAT_WEBHOOK` hoặc `BITRIX_WEBHOOK` trong môi trường, hoặc từ `~/private-env.env`. Script không in webhook ra.
- `chat-add` không đặt `disable-model-invocation`, để Claude tự báo vào chat khi người dùng hoặc hướng dẫn của project yêu cầu. Đây là ngoại lệ có chủ ý so với `docs/CONVENTIONS.md` mục 3.

## 0.1.1

- Sửa race của khóa trong `add.sh` và `worker.sh`: khóa giờ thuộc về tiến trình tạo được file `owner` bằng redirect độc quyền (noclobber), không chỉ dựa vào `mkdir`. Một số bản `mkdir` báo thành công khi tiến trình khác vừa tạo thư mục trước, làm hai lệnh `add` song song lấy trùng ID (CI trên Ubuntu 26.04 đỏ ở `test_add.sh`).

## 0.1.0

- Khung đầu tiên: `queue-init`, `queue-add`, `queue-triage`, `queue-run`, `queue-status`.
- Agent `queue-worker` (một nhóm một worktree), Stop hook tùy chọn (`.yn/queue/.autorun`).
- Worker headless `worker.sh` (verify độc lập, retry, không push).
- Preset: generic, laravel, node, java-e2e.

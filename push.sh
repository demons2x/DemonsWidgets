#!/data/data/com.termux/files/usr/bin/bash
# Dùng: bash push.sh https://github.com/TEN_BAN/TEN_REPO.git
set -e
[ -z "$1" ] && echo "Thiếu URL repo. Ví dụ: bash push.sh https://github.com/user/repo.git" && exit 1
git remote remove origin 2>/dev/null || true
git remote add origin "$1"
git push -u origin main

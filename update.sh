#!/bin/bash

REPO="Em4nn26/em4nnn"
BRANCH="main"

echo "🔎 Güncelleme kontrol ediliyor..."

# Latest version (release varsa)
LATEST_VERSION=$(curl -s https://api.github.com/repos/$REPO/releases/latest | grep tag_name | cut -d '"' -f4)

# Eğer release yoksa fallback
if [ -z "$LATEST_VERSION" ]; then
    LATEST_VERSION=$(git ls-remote https://github.com/$REPO.git refs/heads/$BRANCH | cut -f1)
fi

# Local commit
LOCAL_VERSION=$(git rev-parse HEAD 2>/dev/null)

if [ "$LOCAL_VERSION" != "$LATEST_VERSION" ]; then
    echo "⚡ Güncelleme bulundu!"
    echo "📥 Güncelleniyor..."

    git fetch origin
    git reset --hard origin/$BRANCH

    echo "✅ Güncellendi!"
else
    echo "✅ Zaten güncelsin."
fi

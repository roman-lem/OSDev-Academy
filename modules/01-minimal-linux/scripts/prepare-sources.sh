if [ -f .env ]; then
    set -a
    source .env
    set +a
fi

if [ -f "$START/linux" ]; then
else
    git clone "$KERNEL_REPO" linux
    git -C "$START/linux" checkout "$KERNEL_COMMIT"
fi
if [ -f "$START/busybox" ] then
else
    git clone "$BB_REPO" busybox
    git -C "$START/busybox" checkout "$BB_COMMIT"
    git -C "$START/busybox" apply "$START/patches/busybox-compat.patch"
fi
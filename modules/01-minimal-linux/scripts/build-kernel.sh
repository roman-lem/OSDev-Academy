if [ -f .env ]; then
    set -a
    source .env
    set +a
fi

if [ -f "$START/linux-build" ]; then
else
    mkdir "$START/linux-build"
fi
make -C "$START/linux" O="$START/linux-build" defconfig
cp "$START/configs/kernel.config" "$START/linux-build/.config"
make -C "$START/linux" O="$START/linux-build" -j6 bzImage
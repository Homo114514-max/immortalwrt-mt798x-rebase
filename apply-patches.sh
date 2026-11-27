#!/bin/sh
# 在 ImmortalWrt 源码根目录下执行：把 cudy_tr3000-v1 改为 112M UBI 布局（与当前软路由一致）
set -e

DTS=target/linux/mediatek/dts/mt7981b-cudy-tr3000-v1.dts
[ -f "$DTS" ] || { echo "找不到 $DTS（请在源码根目录执行）"; exit 1; }

sed -i 's/model = "Cudy TR3000 v1";/model = "Cudy TR3000 v1 (112M multi-layout)";/' "$DTS"
sed -i 's/reg = <0x5c0000 0x4000000>;/reg = <0x5c0000 0x7000000>;/' "$DTS"

echo "=== 修改后关键行 ==="
grep -nE 'model = |reg = <0x5c0000' "$DTS"

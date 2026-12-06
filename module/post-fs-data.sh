#!/system/bin/sh
TS_DIR=/data/adb/tailscale
MODDIR=${0%/*}
mkdir -p "$TS_DIR/bin" "$TS_DIR/state" "$TS_DIR/log"
chmod 755 "$TS_DIR" "$TS_DIR/bin" "$TS_DIR/state" "$TS_DIR/log"

# 留一份干净的 module.prop 副本，供 update_desc.sh 在正式文件被写坏（异常重启后
# 整份变成 \0）时整份重建。每次开机都从模块目录刷新，升级后版本号自动跟上。
cp -f "$MODDIR/module.prop" "$TS_DIR/module.prop.default" 2>/dev/null

# 发行包不再附带内置二进制（bins/），首次安装请用 WebUI 安装页在线安装或从本地
# 文件装入。只有自建带 bins/ 的 zip 才需要这一步；没有 bins/ 时直接跳过，免得
# 每次开机都在 install_bins.log 里留一行"无离线包"的错误。
if [ -d "$MODDIR/bins" ]; then
  sh "$MODDIR/install_bins.sh" >"$TS_DIR/log/install_bins.log" 2>&1
fi

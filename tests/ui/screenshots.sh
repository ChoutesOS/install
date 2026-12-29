#!/usr/bin/env bash
# Pictures of the main pages of Setup in an Arch Linux container, with the real Qt, Kirigami
# and org.choutes.ui. The C++ part of org.choutes.setup is left out: a small stand-in gives
# the pages the daemon properties they read.
#   tests/ui/screenshots.sh <source> <out>
set -euo pipefail
SRC="$1"; OUT="$2"
mkdir -p "${OUT}"
pacman -Syu --noconfirm --needed git python python-pyqt6 qt6-declarative qt6-svg qt6-5compat \
  kirigami breeze-icons noto-fonts >/dev/null
git clone -q --depth 1 https://github.com/ChoutesOS/ui /tmp/ui
stage=/tmp/stage
sh "${SRC}/tests/ui/stage-module.sh" "${stage}"
m="${stage}/org/choutes/setup"
sed -i '/^classname /d;/^plugin /d;/^typeinfo /d' "${m}/qmldir"
echo 'InstallerDaemonBridge 1.0 InstallerDaemonBridge.qml' >> "${m}/qmldir"
cat > "${m}/InstallerDaemonBridge.qml" <<'QML'
import QtQuick
QtObject {
    signal probeFinished(bool ok)
    property bool daemonAvailable: false
    property string preflightVerdict: ""
    property string cpuLevel: ""
    property bool amd: false
    property bool uefiMode: true
    property string installStageMessage: ""
    property string lastError: ""
    property var probedDisks: []
    function probe() {}
}
QML
status=0
while read -r page step scenario; do
  LANG=en_US.UTF-8 python3 "${SRC}/tests/ui/screenshot.py" "${stage}" /tmp/ui "${OUT}/installer-${step}.png" \
    "${page}" "${step}" "${scenario}" 2>"${OUT}/${step}.log" || { status=1; tail -20 "${OUT}/${step}.log"; }
done <<'PAGES'
Language.qml language cable
Network.qml network wifi
User.qml user plain
Disk.qml disk linux
Ready.qml ready encrypted
Done.qml done keep-done
PAGES
exit "${status}"

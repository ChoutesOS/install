# Draws one page of Setup with tests/ui/page-preview.qml, without a screen, into a PNG file.
#   python3 tests/ui/screenshot.py <stage> <ui-qml-dir> <out.png> <Page.qml> <step> <scenario>
# <stage> is a folder laid out by stage-module.sh.
import os, sys, time
stage, ui, out, page, step, scenario = sys.argv[1:7]
top = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
os.environ.update(QT_QPA_PLATFORM="offscreen", QT_QUICK_BACKEND="software", QML_XHR_ALLOW_FILE_READ="1")
from PyQt6 import sip
from PyQt6.QtCore import QUrl
from PyQt6.QtGui import QGuiApplication
from PyQt6.QtQml import QQmlApplicationEngine
from PyQt6.QtQuick import QQuickWindow

# page-preview.qml reads the page from the last three program arguments
app = QGuiApplication(["screenshot", "--", page, step, scenario])
engine = QQmlApplicationEngine()
for path in (os.path.join(top, "tests/ui/fakes"), stage, ui):
    engine.addImportPath(path)
engine.load(QUrl.fromLocalFile(os.path.join(top, "tests/ui/page-preview.qml")))
if not engine.rootObjects():
    sys.exit(f"problem: could not load {page}")
win = sip.cast(engine.rootObjects()[0], QQuickWindow)
win.setWidth(1280)
win.setHeight(800)
for _ in range(200):
    app.processEvents()
    time.sleep(0.01)
win.grabWindow().save(out)
print("saved", out)

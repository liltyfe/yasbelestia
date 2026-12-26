import QtQuick
import Yasb
import Yasb.Bar
import "../FrameWelcome"

// Track the primary screen's local picture or Wallpaper Engine preview, even if Windows still
// reports the previous picture. The timestamp also detects a new image written to the same path.
Item {
    id: sync

    required property BarBase bar
    // On every screen's bar, but only the main screen's runs matugen
    readonly property bool primary: Qt.application.screens.length > 0 && Qt.application.screens[0].name === bar.screenName

    property string lastSource: ""

    implicitWidth: 0
    implicitHeight: 0

    // wallpaper-watch.ps1 writes the wallpaper here as soon as it changes, from a process of its own that outlives YASB
    // to give the taskbar back (FrameWelcome's taskbar.ps1); it also keeps the taskbar hidden while that's picked
    readonly property string wallpaperFile: ThemeSettings.colourSourceFile

    Process {
        id: watch

        command: ["powershell.exe", "-NoProfile", "-NonInteractive", "-ExecutionPolicy", "Bypass", "-File",
            decodeURIComponent(Qt.resolvedUrl("wallpaper-watch.ps1").toString().replace("file:///", "")),
            "-Out", sync.wallpaperFile, "-State", ThemeSettings.dataFolder.file("taskbar.json")]
        onFailed: console.warn("The wallpaper watch didn't start:", error)
    }

    // Only read the small source descriptor here. Matugen runs when its contents change.
    Timer {
        interval: 2000
        repeat: true
        running: sync.primary
        onTriggered: {
            const source = FileStore.read(sync.wallpaperFile)
            if (!source || source === sync.lastSource)
                return
            let image
            try {
                image = JSON.parse(source).image
            } catch (error) {
                // A read during a write will be retried on the next tick.
                return
            }
            if (image) {
                ThemeSettings.applyColours(image)
                sync.lastSource = source
            }
        }
    }

    Component.onCompleted: {
        if (primary)
            watch.run()
    }
}

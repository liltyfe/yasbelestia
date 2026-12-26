pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "../FrameWallpapers" as Wallpapers

Rectangle {
    id: page

    required property var dashboard
    readonly property var picker: dashboard.bar.wallpaperPicker ?? null
    readonly property bool showing: visible && dashboard.services.panel.visible
    readonly property var library: picker?.items ?? []
    property string filter: "all"
    readonly property var entries: !picker ? []
        : filter === "local" ? picker.localItems
        : filter === "engine" ? picker.projects
        : filter === "favorites" ? library.filter(item => picker.favorites.includes(item.key)) : library
    property Item hoveredTile: null

    Connections {
        target: page.picker
        function onEngineModeChanged() {
            if (!page.picker.engineMode && (page.filter === "engine" || page.filter === "local"))
                page.filter = "all"
        }
    }

    implicitWidth: 750
    implicitHeight: 12 + toolbar.implicitHeight + 10 + grid.height + 12
    color: dashboard.cardColor
    radius: dashboard.cardRadius

    function apply(item: var) {
        if (!picker || !item)
            return
        dashboard.close()
        // The full picker normally commits after its own exit animation. It isn't open here.
        picker.commit(item)
    }

    function shuffle() {
        const choices = entries.filter(item => item.key !== picker.appliedKey)
        if (choices.length)
            apply(choices[Math.floor(Math.random() * choices.length)])
    }

    component Chip: Rectangle {
        id: chip

        required property string glyph
        property string label: ""
        property string tip: ""
        property bool selected: false
        signal clicked()

        implicitHeight: 32
        implicitWidth: label ? row.implicitWidth + 20 : 32
        radius: height / 2
        color: selected ? page.dashboard.accentColor
            : hover.hovered ? page.dashboard.trackColor : "transparent"
        opacity: enabled ? 1 : 0.4
        scale: tap.pressed ? 0.94 : 1
        ToolTip.visible: hover.hovered && tip !== ""
        ToolTip.text: tip
        ToolTip.delay: 500
        Behavior on color { ColorAnimation { duration: 140 } }
        Behavior on scale { NumberAnimation { duration: 120 } }

        Row {
            id: row
            anchors.centerIn: parent
            spacing: 5

            Text {
                id: symbol
                anchors.verticalCenter: parent.verticalCenter
                text: chip.glyph
                color: chip.selected ? page.dashboard.textOnAccentColor : page.dashboard.textColor
                font.family: page.dashboard.iconFont.family
                font.pixelSize: 17
            }
            Text {
                anchors.verticalCenter: parent.verticalCenter
                visible: chip.label !== ""
                text: chip.label
                color: symbol.color
                font.family: page.dashboard.font.family
                font.pixelSize: page.dashboard.font.pixelSize
                font.weight: chip.selected ? 600 : 400
            }
        }

        HoverHandler {
            id: hover
            cursorShape: Qt.PointingHandCursor
        }
        TapHandler {
            id: tap
            onTapped: chip.clicked()
        }
    }

    RowLayout {
        id: toolbar
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.margins: 12
        spacing: 4

        Chip {
            glyph: "photo_library"
            label: qsTr("All · %1").arg(page.library.length)
            selected: page.filter === "all"
            onClicked: page.filter = "all"
        }
        Chip {
            visible: page.picker?.engineMode ?? false
            glyph: "folder"
            label: qsTr("Local · %1").arg(page.picker?.localItems.length ?? 0)
            selected: page.filter === "local"
            onClicked: page.filter = "local"
        }
        Chip {
            visible: page.picker?.engineMode ?? false
            glyph: "motion_photos_on"
            label: qsTr("Engine · %1").arg(page.picker?.projects.length ?? 0)
            tip: qsTr("Wallpaper Engine")
            selected: page.filter === "engine"
            onClicked: page.filter = "engine"
        }
        Chip {
            glyph: "star"
            tip: qsTr("Favourites")
            selected: page.filter === "favorites"
            onClicked: page.filter = "favorites"
        }
        Text {
            Layout.fillWidth: true
            Layout.minimumWidth: 0
            horizontalAlignment: Text.AlignHCenter
            text: page.hoveredTile?.modelData?.title ?? (page.entries.length ? qsTr("Right-click to favourite") : "")
            textFormat: Text.PlainText
            elide: Text.ElideMiddle
            color: page.dashboard.secondaryColor
            font.family: page.dashboard.font.family
            font.pixelSize: page.dashboard.font.pixelSize
        }
        Chip {
            glyph: "refresh"
            tip: qsTr("Refresh library")
            enabled: !!page.picker && !page.picker.refreshing
            onClicked: page.picker.refreshLibrary()
        }
        Chip {
            glyph: "shuffle"
            tip: qsTr("Shuffle")
            enabled: page.entries.some(item => item.key !== page.picker.appliedKey)
            onClicked: page.shuffle()
        }
        Chip {
            glyph: "open_in_full"
            label: qsTr("Full picker")
            enabled: !!page.picker
            onClicked: {
                page.dashboard.close()
                page.picker.openLibrary(page.filter)
            }
        }
    }

    GridView {
        id: grid
        anchors.top: toolbar.bottom
        anchors.topMargin: 10
        anchors.horizontalCenter: parent.horizontalCenter
        width: parent.width - 16
        height: 2 * cellHeight - 8
        cellWidth: width / 4
        cellHeight: Math.round((cellWidth - 8) * 9 / 16) + 8
        clip: true
        boundsBehavior: Flickable.StopAtBounds
        // Don't decode thumbnails while the panel is closed or a different tab is showing.
        model: page.showing ? page.entries : []
        currentIndex: page.showing ? page.entries.findIndex(item => item.key === page.picker.appliedKey) : -1
        ScrollIndicator.vertical: ScrollIndicator {
            width: 4
            minimumSize: 0.1
            padding: 0
            contentItem: Rectangle {
                radius: 2
                color: page.dashboard.accentColor
                opacity: parent.active ? 0.9 : 0.35
            }
        }

        delegate: Item {
            id: cell
            required property var modelData
            width: grid.cellWidth
            height: grid.cellHeight

            Wallpapers.Tile {
                anchors.horizontalCenter: parent.horizontalCenter
                width: cell.width - 8
                height: cell.height - 8
                picker: page.picker
                item: cell.modelData
                isPicked: tileHover.hovered
                // Use the picker's artwork and badges, with single-click controls here.
                enabled: false
                scale: tileTap.pressed ? 0.96 : 1
                Behavior on scale { NumberAnimation { duration: 120 } }
            }
            HoverHandler {
                id: tileHover
                cursorShape: Qt.PointingHandCursor
                onHoveredChanged: {
                    if (hovered)
                        page.hoveredTile = cell
                    else if (page.hoveredTile === cell)
                        page.hoveredTile = null
                }
            }
            TapHandler {
                id: tileTap
                onTapped: page.apply(cell.modelData)
            }
            TapHandler {
                acceptedButtons: Qt.RightButton
                onTapped: page.picker.toggleFavorite(cell.modelData.key)
            }
        }
    }

    Text {
        anchors.centerIn: grid
        visible: page.entries.length === 0
        text: !page.picker ? qsTr("The wallpaper picker is unavailable")
            : page.picker.refreshing ? qsTr("Loading wallpapers…")
            : page.filter === "favorites" ? qsTr("Right-click a wallpaper to add it here")
            : page.filter === "engine" ? qsTr("No Wallpaper Engine projects found")
            : page.picker.source === "wallpaperengine" ? qsTr("Choose Automatic in Settings → Colours & wallpaper to include your folder")
            : qsTr("Choose a folder in Settings → Colours & wallpaper")
        color: page.dashboard.secondaryColor
        font.family: page.dashboard.font.family
        font.pixelSize: page.dashboard.font.pixelSize
    }
}

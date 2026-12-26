pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Yasb
import Yasb.Bar
import Yasb.Common
import Yasb.Themes
import "../FrameWelcome"

// A search field and one page of live previews. The widget takes no space on the bar.
Item {
    id: switcher

    required property BarBase bar
    readonly property Theme theme: bar.theme
    readonly property var colors: theme.colors
    property string hotkey: ThemeSettings.windowSwitcherHotkey

    // Keep the original stacking order when the popup itself takes focus.
    property var order: []
    property var results: []
    property int current: -1
    property real wheelDelta: 0
    readonly property int count: results.length
    readonly property int columns: Math.max(1, Math.min(3, order.length, Math.floor((Screen.width - 48) / 230)))
    readonly property int rows: Screen.height >= 580 ? 2 : 1
    readonly property int pageSize: columns * rows
    readonly property int page: Math.floor(Math.max(0, Math.min(current, count - 1)) / pageSize)
    readonly property int pages: Math.ceil(count / pageSize)
    readonly property int pageCount: Math.min(pageSize, count - page * pageSize)
    readonly property int gap: 10
    readonly property int inset: 16
    readonly property int cardWidth: Math.floor((popup.width - 2 * inset - gap * (columns - 1)) / columns)
    readonly property int cardHeight: 50 + Math.min(Math.round((cardWidth - 20) * 9 / 16),
        Math.floor((Screen.height - 176) / rows) - 50)

    function processName(entry: var): string {
        return (entry?.process ?? "").replace(/\.exe$/i, "")
    }

    function refresh(reset: bool) {
        const previous = results[current]?.hwnd
        const live = new Map()
        for (const entry of windows.windows)
            live.set(entry.hwnd, entry)
        const terms = search.text.toLowerCase().trim().split(/\s+/)
        const matches = []
        for (const hwnd of order) {
            const entry = live.get(hwnd)
            if (!entry)
                continue
            const label = ((entry.title ?? "") + " " + (entry.process ?? "")).toLowerCase()
            if (terms.every(term => label.includes(term)))
                matches.push(entry)
        }
        results = matches
        const kept = matches.findIndex(entry => entry.hwnd === previous)
        current = !count ? -1 : reset ? 0 : kept >= 0 ? kept : Math.min(Math.max(0, current), count - 1)
    }

    function toggle() {
        if (popup.visible && !popup.closing) {
            advance(1)
            return
        }
        search.clear()
        wheelDelta = 0
        order = windows.windows.map(entry => entry.hwnd)
        refresh(true)
        if (count > 1 && windows.inFront(results[0].hwnd))
            current = 1
        popup.open()
        windows.takeFocus(popup.window)
        search.forceActiveFocus()
    }

    function advance(step: int) {
        if (count > 0)
            current = (current + step + count) % count
    }

    function changePage(step: int) {
        if (pages < 2)
            return
        const next = (page + step + pages) % pages
        current = Math.min(count - 1, next * pageSize + current % pageSize)
    }

    function activate(index: int) {
        const entry = results[index]
        if (!entry || popup.closing)
            return
        popup.close()
        windows.switchTo(entry.hwnd)
    }

    Hotkey {
        keys: switcher.hotkey
        screen: "cursor"
        onActivated: switcher.toggle()
    }

    WindowList {
        id: windows
        onWindowsChanged: {
            if (popup.visible && !popup.closing)
                switcher.refresh(false)
        }
    }

    Component.onDestruction: popup.hide()

    component Glyph: Text {
        color: switcher.colors.accent
        font.family: switcher.theme.popup.iconFont.family
        font.pixelSize: 20
    }

    component Caption: Text {
        color: switcher.colors.textSecondary
        font.family: switcher.theme.popup.font.family
        font.pixelSize: 12
        textFormat: Text.PlainText
        elide: Text.ElideRight
    }

    component PageButton: Rectangle {
        id: button
        required property int step
        implicitWidth: 30
        implicitHeight: 28
        radius: 14
        color: hover.hovered ? switcher.colors.hover : "transparent"
        Glyph {
            anchors.centerIn: parent
            text: button.step < 0 ? "chevron_left" : "chevron_right"
        }
        HoverHandler { id: hover; cursorShape: Qt.PointingHandCursor }
        TapHandler { onTapped: switcher.changePage(button.step) }
    }

    BackdropPopup {
        id: popup

        property real reveal: 0
        anchor: switcher
        title: "Frame Window Switcher"
        theme: switcher.theme
        backdropItem: surface
        width: Math.min(switcher.Screen.width - 48, Math.max(450, 32 + switcher.columns * 270 + (switcher.columns - 1) * switcher.gap))
        height: 120 + grid.height
        x: Math.round(switcher.Screen.virtualX + (switcher.Screen.width - width) / 2)
        y: Math.round(switcher.Screen.virtualY + (switcher.Screen.height - height) / 2)
        enter: NumberAnimation {
            target: popup
            property: "reveal"
            to: 1
            duration: 190
            easing.type: Easing.OutCubic
        }
        exit: NumberAnimation {
            target: popup
            property: "reveal"
            to: 0
            duration: 120
            easing.type: Easing.InCubic
        }
        onVisibleChanged: {
            if (!visible) {
                reveal = 0
                switcher.results = []
                switcher.order = []
                switcher.current = -1
                search.clear()
            }
        }

        Rectangle {
            id: surface
            anchors.fill: parent
            radius: 24
            color: switcher.colors.background
            border.color: switcher.colors.controlBorder
            opacity: popup.reveal
            scale: 0.965 + 0.035 * popup.reveal

            WheelHandler {
                target: null
                acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
                onWheel: event => {
                    const delta = event.angleDelta.y || event.angleDelta.x || event.pixelDelta.y || event.pixelDelta.x
                    switcher.wheelDelta += delta
                    if (Math.abs(switcher.wheelDelta) >= 120) {
                        switcher.advance(switcher.wheelDelta > 0 ? -1 : 1)
                        switcher.wheelDelta = 0
                    }
                    event.accepted = true
                }
            }

            RowLayout {
                x: switcher.inset + 6
                width: parent.width - 2 * x
                height: 62
                spacing: 12

                Glyph { text: "search"; font.pixelSize: 24 }

                TextField {
                    id: search
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    padding: 0
                    background: null
                    color: switcher.colors.text
                    selectionColor: switcher.colors.accent
                    selectedTextColor: switcher.colors.textOnAccent
                    placeholderTextColor: switcher.colors.textSecondary
                    placeholderText: qsTr("Search windows")
                    font.family: switcher.theme.popup.font.family
                    font.pixelSize: 16
                    selectByMouse: true
                    onTextChanged: {
                        if (popup.visible && !popup.closing)
                            switcher.refresh(true)
                    }
                    Accessible.name: placeholderText
                    onAccepted: switcher.activate(switcher.current)
                    Keys.onPressed: event => {
                        // Let the IME navigate Chinese candidates before handling window navigation.
                        if (inputMethodComposing || (event.modifiers & (Qt.ControlModifier | Qt.AltModifier | Qt.MetaModifier)))
                            return
                        const rowStep = switcher.count > switcher.columns ? switcher.columns : 1
                        switch (event.key) {
                        case Qt.Key_Right: case Qt.Key_Tab: switcher.advance(1); break
                        case Qt.Key_Left: case Qt.Key_Backtab: switcher.advance(-1); break
                        case Qt.Key_Down: switcher.advance(rowStep); break
                        case Qt.Key_Up: switcher.advance(-rowStep); break
                        case Qt.Key_PageDown: switcher.changePage(1); break
                        case Qt.Key_PageUp: switcher.changePage(-1); break
                        case Qt.Key_Escape: popup.close(); break
                        default: return
                        }
                        event.accepted = true
                    }
                }

                Glyph {
                    visible: search.text.length > 0
                    text: "close"
                    color: clearHover.hovered ? switcher.colors.text : switcher.colors.textSecondary
                    HoverHandler { id: clearHover; cursorShape: Qt.PointingHandCursor }
                    TapHandler {
                        onTapped: {
                            search.clear()
                            search.forceActiveFocus()
                        }
                    }
                }

                Rectangle {
                    implicitHeight: 26
                    implicitWidth: countText.implicitWidth + 20
                    radius: 13
                    color: switcher.colors.selected
                    Caption {
                        id: countText
                        anchors.centerIn: parent
                        color: switcher.colors.accent
                        text: switcher.count === 1 ? qsTr("1 window") : qsTr("%1 windows").arg(switcher.count)
                    }
                }
            }

            // Page the previews instead of clipping a moving strip of native DWM thumbnails.
            Item {
                id: grid
                x: switcher.inset
                y: 62
                width: parent.width - 2 * x
                height: switcher.cardHeight + (switcher.pageCount > switcher.columns ? switcher.cardHeight + switcher.gap : 0)

                Caption {
                    anchors.centerIn: parent
                    visible: !switcher.count
                    text: search.text ? qsTr("No matching windows") : qsTr("No open windows")
                    font.pixelSize: 14
                }

                Repeater {
                    model: switcher.pageCount
                    delegate: Rectangle {
                        id: card
                        required property int index
                        readonly property int position: switcher.page * switcher.pageSize + index
                        readonly property var entry: switcher.results[position] ?? null
                        readonly property bool selected: position === switcher.current
                        Accessible.role: Accessible.Button
                        Accessible.name: entry?.title || switcher.processName(entry)
                        Accessible.onPressAction: switcher.activate(position)
                        readonly property int row: Math.floor(index / switcher.columns)
                        readonly property int rowSize: Math.min(switcher.columns, switcher.pageCount - row * switcher.columns)
                        width: switcher.cardWidth
                        height: switcher.cardHeight
                        x: Math.round((index % switcher.columns + (switcher.columns - rowSize) / 2) * (width + switcher.gap))
                        y: row * (height + switcher.gap)
                        color: selected ? Qt.tint(switcher.colors.card, switcher.colors.selected)
                            : cardHover.hovered ? switcher.colors.controlHover : switcher.colors.card
                        radius: 16
                        border.width: 2
                        border.color: selected ? switcher.colors.accent : "transparent"
                        Behavior on color { ColorAnimation { duration: 100 } }

                        RowLayout {
                            x: 13
                            width: parent.width - 2 * x
                            height: 40
                            spacing: 8
                            Image {
                                id: icon
                                Layout.preferredWidth: 19
                                Layout.preferredHeight: 19
                                sourceSize: Qt.size(32, 32)
                                source: card.entry?.icon ?? ""
                                visible: status === Image.Ready
                                asynchronous: true
                            }
                            Glyph {
                                visible: !icon.visible
                                text: "web_asset"
                                font.pixelSize: 19
                            }
                            Caption {
                                Layout.fillWidth: true
                                Layout.minimumWidth: 0
                                text: card.Accessible.name
                                color: card.selected ? switcher.colors.accent : switcher.colors.text
                                font.weight: 600
                                font.pixelSize: 13
                            }
                        }

                        Rectangle {
                            x: 10
                            y: 40
                            width: parent.width - 20
                            height: parent.height - y - 10
                            radius: 8
                            color: switcher.colors.backgroundSecondary

                            WindowThumbnail {
                                id: preview
                                readonly property real aspect: sourceWidth > 0 && sourceHeight > 0
                                    ? sourceWidth / sourceHeight : 16 / 9
                                anchors.centerIn: parent
                                width: Math.min(parent.width, parent.height * aspect)
                                height: width / aspect
                                // DWM can still provide a thumbnail while the source window is minimized.
                                hwnd: popup.visible && !popup.closing ? (card.entry?.hwnd ?? 0) : 0
                            }

                            Caption {
                                visible: preview.sourceWidth <= 0 || preview.sourceHeight <= 0
                                anchors.centerIn: parent
                                width: parent.width - 16
                                horizontalAlignment: Text.AlignHCenter
                                text: switcher.processName(card.entry)
                            }
                        }

                        HoverHandler { id: cardHover; cursorShape: Qt.PointingHandCursor }
                        TapHandler { onTapped: switcher.activate(card.position) }
                    }
                }
            }

            RowLayout {
                anchors.top: grid.bottom
                x: switcher.inset + 4
                width: parent.width - 2 * x
                height: 58
                spacing: 7

                Repeater {
                    model: [{ key: "Tab", hint: qsTr("Next") }, { key: "Enter", hint: qsTr("Switch") }, { key: "Esc", hint: qsTr("Close") }]
                    delegate: Row {
                        id: hint
                        required property var modelData
                        spacing: 6
                        rightPadding: 7
                        Rectangle {
                            width: keyLabel.implicitWidth + 12
                            height: 22
                            radius: 6
                            color: switcher.colors.control
                            Caption {
                                id: keyLabel
                                anchors.centerIn: parent
                                text: hint.modelData.key
                                color: switcher.colors.text
                                font.pixelSize: 11
                                font.weight: 600
                            }
                        }
                        Caption { anchors.verticalCenter: parent.verticalCenter; text: hint.modelData.hint }
                    }
                }
                Item { Layout.fillWidth: true }
                RowLayout {
                    visible: switcher.pages > 1
                    spacing: 2
                    PageButton { step: -1 }
                    Caption { text: (switcher.page + 1) + " / " + switcher.pages }
                    PageButton { step: 1 }
                }
            }
        }
    }
}

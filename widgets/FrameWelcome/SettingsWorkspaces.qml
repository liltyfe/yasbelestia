pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts

// Windows virtual desktop settings
ColumnLayout {
    id: workspaces

    // The guide (FrameWelcome): its colours, checks and functions
    required property var guide

    component Setting: SettingCard {
        guide: workspaces.guide
    }

    spacing: 8

    Setting {
        title: qsTr("Window icons")
        description: qsTr("The active workspace's pill shows the icons of its windows.")
        key: "workspaceIcons"
    }
    Setting {
        title: qsTr("Hide empty workspaces")
        description: qsTr("Only workspaces with windows, and the active one, get a pill.")
        key: "hideEmptyWorkspaces"
    }
    Setting {
        title: qsTr("Virtual desktops")
        description: qsTr("Show Windows virtual desktops on the side bar.")
        key: "virtualDesktops"
    }
}

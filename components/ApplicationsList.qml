import Quickshell
import QtQuick
import QtQuick.Layouts

ListView {
    property string searchText: ""

    Layout.fillWidth: true
    Layout.fillHeight: true

    clip: true

    function launchFirst()
    {
        model[0].execute()
    }

    model: DesktopEntries.applications.values
        .filter(el => el.name.toLowerCase().includes(searchText.toLowerCase()))
        .sort((a, b) => a.name.localeCompare(b.name))

    delegate: Rectangle {
        width: ListView.view.width
        height: 40
        color: "#151515"

        RowLayout
        {
            spacing: 5

            Image {
                source: Quickshell.iconPath(modelData.icon)
                sourceSize.width: 16
                sourceSize.height: 16
            }

            Text {
                text: modelData.name
                color: "white"
            }
        }

        MouseArea {
            anchors.fill: parent

            onDoubleClicked: {
                modelData.execute()
            }
        }
    }
}
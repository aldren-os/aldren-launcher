import Quickshell
import Quickshell.Widgets
import QtQuick
import QtQuick.Layouts

import "components"
import "services"

Window {
    id: launcher

    visible: true
    title: "Aldren Launcher"

    width: 600
    height: 450

    flags: Qt.FramelessWindowHint | Qt.WindowStaysOnTopHint

    color: "#151515"

    ColumnLayout
    {
        anchors.fill: parent
        spacing: 1
        
        SearchBox {
            id: searchBox

            onLaunchRequested: applicationsList.launchApp()

            onSearchChanged: text => {
                applicationsList.searchText = text
            }
            
            onFavoriteApp: applicationsList.favoriteApp()

            onMoveSelectorUp: applicationsList.moveSelectorUp();
            onMoveSelectorDown: applicationsList.moveSelectorDown();
        }

        ApplicationsList {
            id: applicationsList
        }      
    }
}
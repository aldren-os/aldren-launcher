import Quickshell
import Quickshell.Widgets
import QtQuick
import QtQuick.Layouts

import "components"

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

        FavoritesHandler {
            id: favorites
        }

        SearchBox {
            id: searchBox

            onLaunchRequested: applicationsList.launchFirst()

            onSearchChanged: text => {
                applicationsList.searchText = text
            }
            
            onFavoriteApp: applicationsList.favoriteApp()
        }

        ApplicationsList {
            id: applicationsList
            favoritesList: favorites
        }      
    }
}
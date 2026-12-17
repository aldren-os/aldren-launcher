import Quickshell
import QtQuick
import QtQuick.Layouts

import "../services"

ListView {
    property string searchText: ""

    Layout.fillWidth: true
    Layout.fillHeight: true

    clip: true

    Connections {
        target: FavoritesManager

        function onFavoritesChanged() {
            refreshModel()
        }

        function onShowFavoritesChanged() {
            refreshModel()
        }
    }

    Component.onCompleted:
    {
        refreshModel()
    }

    function moveSelectorDown()
    {
        if (currentIndex + 1 < model.length) {
            currentIndex++
            console.log(`Moved down. New index: ${currentIndex}`)
        }
    }

    function moveSelectorUp()
    {
        if (currentIndex - 1 >= 0) {
            currentIndex--
            console.log(`Moved up. New index: ${currentIndex}`)
        }
    }

    function launchApp()
    {
        model[currentIndex].execute()
        console.log(`Launching: ${model[currentIndex].name} [${model[currentIndex].id}]`)
    }

    function favoriteApp()
    {
        const app = model[currentIndex]

        if (!app)
            return

        if (FavoritesManager.isFavorite(app.id)) {
            FavoritesManager.remove(app)
            console.log(`Unfavoriting: ${app.name} [${app.id}]`)
        } else {
            FavoritesManager.add(app)
            console.log(`Favoriting: ${app.name} [${app.id}]`)
        }
    }

    function toggleFavoritesDisplay()
    {
        console.log(`Toggling Favorites display to ${!FavoritesManager.showFavorites}`)
        FavoritesManager.toggleFavoritesDisplay()
    }

    function refreshModel() {
        model = getApplications()
    }

    function getApplications() {
        return DesktopEntries.applications.values
            .filter(el => el.name.toLowerCase().includes(searchText.toLowerCase()))
            .slice()
            .sort((a, b) => {
                if (FavoritesManager.showFavorites) {
                    const aFav = FavoritesManager.isFavorite(a.id)
                    const bFav = FavoritesManager.isFavorite(b.id)

                    if (aFav !== bFav)
                        return Number(bFav) - Number(aFav)
                }

                return a.name.localeCompare(b.name)
            })
    }

    delegate: Rectangle {
        width: ListView.view.width
        height: 40
        color: {
            if (index === currentIndex) {
                "#4B0082"
            } else if (FavoritesManager.isFavorite(modelData.id)) {
                "#6a00b6"
            } else {
                "#000000"
            }
        }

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
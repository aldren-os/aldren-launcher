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

    onSearchTextChanged: refreshModel()

    Component.onCompleted: refreshModel()

    function moveSelectorDown() {
        if (currentIndex + 1 < count) {
            currentIndex++
            console.log(`Moved down. New index: ${currentIndex}`)
        }
    }

    function moveSelectorUp()
    {
        if (currentIndex - 1 >= 0) {
            currentIndex--
        }
    }

    function launchApp() {
        const app = model[currentIndex]

        if (!app)
            return

        app.execute()
        console.log(`Launching: ${app.name} [${app.id}]`)
    }

    function favoriteApp() {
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

    function toggleFavoritesDisplay() {
        console.log(`Toggling Favorites display to ${!FavoritesManager.showFavorites}`)
        FavoritesManager.toggleFavoritesDisplay()
    }

    function refreshModel() {
        // Preserve selected application
        const selectedApp = currentIndex >= 0
            ? model[currentIndex]
            : null

        const apps = getApplications()

        model = apps

        if (apps.length === 0) {
            currentIndex = -1
            return
        }

        if (selectedApp) {
            const newIndex = apps.findIndex(
                app => app.id === selectedApp.id
            )

            currentIndex = newIndex >= 0
                ? newIndex
                : Math.min(currentIndex, apps.length - 1)
        } else {
            currentIndex = 0
        }
    }

    function getApplications() {
        return DesktopEntries.applications.values
            .filter(el =>
                el.name.toLowerCase().includes(searchText.toLowerCase())
            )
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

import Quickshell
import QtQuick
import QtQuick.Layouts

import "../services"

ListView {
    property string searchText: ""

    Layout.fillWidth: true
    Layout.fillHeight: true

    clip: true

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
        if(FavoritesManager.isFavorite(model[currentIndex].id))
        {
            FavoritesManager.remove(model[currentIndex])
            console.log(`Unfavoriting: ${model[currentIndex].name} [${model[currentIndex].id}]`)

        } else {
            FavoritesManager.add(model[currentIndex])
            console.log(`Favoriting: ${model[currentIndex].name} [${model[currentIndex].id}]`)
        }
        
        FavoritesManager.save()
    }

    model: DesktopEntries.applications.values
        .filter(el => el.name.toLowerCase().includes(searchText.toLowerCase()))
        .slice()
        .sort((a, b) => {
            let aFav = FavoritesManager.isFavorite(a.id)
            let bFav = FavoritesManager.isFavorite(b.id)

            if (aFav !== bFav)
                return Number(bFav) - Number(aFav)

            return a.name.localeCompare(b.name)
        })

    delegate: Rectangle {
        width: ListView.view.width
        height: 40
        color: index === currentIndex ? "#4B0082" : "#000000"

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
import Quickshell
import QtQuick
import QtQuick.Layouts

import "../services"

ListView {
    property string searchText: ""

    Layout.fillWidth: true
    Layout.fillHeight: true

    clip: true

    function launchFirst()
    {
        model[0].execute()
        console.log(`Launching: ${model[0].name} [${model[0].id}]`)
    }

    function favoriteApp()
    {
        if(FavoritesManager.isFavorite(model[0].id))
        {
            FavoritesManager.remove(model[0])
            console.log(`Unfavoriting: ${model[0].name} [${model[0].id}]`)

        } else {
            FavoritesManager.add(model[0])
            console.log(`Favoriting: ${model[0].name} [${model[0].id}]`)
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
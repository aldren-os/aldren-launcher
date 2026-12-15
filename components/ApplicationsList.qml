import Quickshell
import QtQuick
import QtQuick.Layouts

import "../components"

ListView {
    property string searchText: ""
    property var favoritesList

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
        if(favoritesList.favorites.includes(model[0].id))
        {
           favoritesList.favorites = favoritesList.favorites.filter(el => el !== model[0].id) 
            console.log(`Unfavoriting: ${model[0].name} [${model[0].id}]`)

        } else {
            favoritesList.favorites = [
                ...favoritesList.favorites,
                model[0].id
            ]
            console.log(`Favoriting: ${model[0].name} [${model[0].id}]`)
        }
        
        favoritesList.save()
    }

    model: DesktopEntries.applications.values
        .filter(el => el.name.toLowerCase().includes(searchText.toLowerCase()))
        .sort((a, b) => {
            let aFav = favoritesList.favorites.includes(a.id)
            let bFav = favoritesList.favorites.includes(b.id)

            if (aFav !== bFav)
                return bFav - aFav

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
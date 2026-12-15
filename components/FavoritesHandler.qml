import Quickshell.Io
import Quickshell

FileView {
    id: favoritesFile

    property alias favorites: favoritesList.favorites

    path: Quickshell.env("HOME") + "/.config/aldren/launcher.json"

    function save() {
        writeAdapter()
    }

    JsonAdapter {
        property list<string> favorites: [
        ]

        property bool showFavorites: true

        id: favoritesList
    }

    onAdapterUpdated: writeAdapter()

    onLoadFailed: error => {
        if (error === FileViewError.FileNotFound) {
            console.log("Favorites File not found. Creating file.")
            writeAdapter()
        }
    }
}
pragma Singleton

import Quickshell.Io
import Quickshell

FileView {
    property alias favorites: configFile.favorites
    property alias showFavorites: configFile.showFavorites

    path: Quickshell.env("HOME") + "/.config/aldren/launcher.json"

    function save() {
        writeAdapter()
    }

    JsonAdapter {
        id: configFile

        property list<string> favorites: []
        property bool showFavorites: true

        property list<string> hidden: []
    }

    onAdapterUpdated: writeAdapter()

    onLoadFailed: error => {
        if (error === FileViewError.FileNotFound) {
            console.log("Favorites File not found. Creating file.")
            writeAdapter()
        }
    }
}
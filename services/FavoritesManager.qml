pragma Singleton

import QtQml
import Quickshell

QtObject {
    readonly property var favorites: ConfigManager.favorites
    readonly property bool showFavorites: ConfigManager.showFavorites

    function add(app) {
        if (isFavorite(app.id))
            return

        ConfigManager.favorites = [...ConfigManager.favorites, app.id]
        ConfigManager.save()
    }

    function remove(app) {
        ConfigManager.favorites =
            ConfigManager.favorites.filter(id => id !== app.id)

        ConfigManager.save()
    }

    function isFavorite(appId) {
        return favorites.includes(appId)
    }

    function toggleFavoritesDisplay() {
        ConfigManager.showFavorites = !ConfigManager.showFavorites
        ConfigManager.save()
    }
}
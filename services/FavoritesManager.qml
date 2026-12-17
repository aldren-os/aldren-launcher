pragma Singleton

import Quickshell.Io
import Quickshell

FileView {
    signal favoritesChanged()
    signal showFavoritesChanged()

    path: Quickshell.env("HOME") + "/.config/aldren/launcher.json"

    function add(app) {
        ConfigManager.favorites = [
            ...ConfigManager.favorites,
            app.id
        ]
        ConfigManager.save()
        favoritesChanged()
    }

    function remove(app) {
        ConfigManager.favorites = ConfigManager.favorites.filter(el => el !== app.id)
        ConfigManager.save()
        favoritesChanged()
    }

    function isFavorite(appId) {
        return ConfigManager.favorites.includes(appId)
    }

    function toggleFavoritesDisplay()
    {
        ConfigManager.showFavorites = !ConfigManager.showFavorites
        showFavoritesChanged()
    }
}
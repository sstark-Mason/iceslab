// Managed by iceslab (py/plasma-updates): taskbar pins.
// Plasma runs this once per user profile; the guest's is new every session.
// Pins that were already changed are left alone. Plasma remembers the file
// name, so admins only get a later edit if the file is renamed.
var iceslabLaunchers = [
    "applications:systemsettings.desktop",
    "applications:org.kde.konsole.desktop",
    "preferred://filemanager",
    "applications:org.mozilla.firefox.desktop",
    "applications:chromium-browser.desktop",
];

panels().forEach(function (panel) {
    panel.widgets("org.kde.plasma.icontasks").forEach(function (widget) {
        widget.currentConfigGroup = ["General"];
        if (String(widget.readConfig("launchers", "")) === "") {
            widget.writeConfig("launchers", iceslabLaunchers);
            widget.reloadConfig();
        }
    });
});

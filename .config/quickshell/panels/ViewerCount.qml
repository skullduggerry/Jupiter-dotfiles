import QtQuick

// Counts whoever holds it among a service's viewers while `shown`, once, and
// stops when it goes, shown or not, as a pager's or the dropdown's Loader
// destroys a page while its `active` is still true:
// `ViewerCount { shown: root.active; onCount: by => Brightness.viewers += by }`.
QtObject {
    id: root

    required property bool shown
    property bool counting: false

    signal count(int by)

    function sync() {
        if (root.shown === root.counting)
            return;

        root.count(root.shown ? 1 : -1);
        root.counting = root.shown;
    }

    onShownChanged: root.sync()
    Component.onCompleted: root.sync()
    Component.onDestruction: {
        if (root.counting)
            root.count(-1);
    }
}

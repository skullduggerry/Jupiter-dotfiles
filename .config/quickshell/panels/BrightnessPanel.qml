import "../icons"
import "../services"
import "../style"
import QtQuick

PanelFrame {
    id: root

    // On screen: the pagers build every page up front.
    required property bool active

    implicitHeight: root.chromeHeight + rows.implicitHeight
    title: "Brightness"

    // Counted while shown, so the level is read meanwhile.
    ViewerCount {
        shown: root.active
        onCount: by => Brightness.viewers += by
    }

    Binding {
        target: Brightness
        property: "active"
        value: true
    }

    Column {
        id: rows

        width: parent.width

        SliderRow {
            visible: Brightness.available
            width: parent.width
            icon: Icons.sunMedium
            value: Brightness.fraction
            onMoved: position => Brightness.setPercent(Math.round(position * 100))
        }

        ShellText {
            visible: !Brightness.available
            text: "No backlight found"
            color: Colors.text.muted
        }
    }
}

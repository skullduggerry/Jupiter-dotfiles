import "../../icons"
import "../../panels"
import "../../services"
import "../../style"
import QtQuick

Item {
    id: root

    required property QuickPager pager
    // The bar's drawer is out, so the icon is on screen.
    required property bool shown
    readonly property list<string> ramp: [Icons.sunDim, Icons.sunMedium, Icons.sun]

    visible: Brightness.available
    implicitWidth: visible ? icon.implicitWidth + Style.widgets.padding * 2 : 0
    implicitHeight: Style.bar.height

    // Counted while shown, so the level is read meanwhile.
    ViewerCount {
        shown: root.shown
        onCount: by => Brightness.viewers += by
    }

    Binding {
        target: Brightness
        property: "active"
        value: true
    }

    Icon {
        id: icon

        anchors.centerIn: parent
        text: root.ramp[Math.round(Brightness.fraction * (root.ramp.length - 1))]
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.pager.toggleAt(root.pager.pageBrightness, root)
        onWheel: wheel => Brightness.adjust(wheel.angleDelta.y > 0 ? Brightness.step : -Brightness.step)
    }
}

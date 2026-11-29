import "../../services"
import "../../style"
import QtQuick
import Quickshell

Item {
    id: root

    required property ShellScreen screen

    implicitWidth: clock.implicitWidth + Style.widgets.padding * 2
    implicitHeight: Style.bar.height

    ShellText {
        id: clock

        anchors.centerIn: parent
        text: Time.time
    }

    MouseArea {
        anchors.fill: parent
        onClicked: DropdownState.toggle(DropdownState.zoneCalendar, root.screen)
    }
}

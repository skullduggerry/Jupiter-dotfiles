import "../style"
import QtQuick

// A row of a FormCard: its label in a column of its own, then the control,
// which may wrap onto more lines.
Item {
    id: root

    property string label: ""
    default property alias content: field.data

    width: parent ? parent.width : implicitWidth
    implicitHeight: Math.max(Style.popup.itemHeight, field.childrenRect.height)

    ShellText {
        width: Style.settings.rowLabelWidth - Style.bar.spacing
        height: Style.popup.itemHeight
        verticalAlignment: Text.AlignVCenter
        text: root.label
        elide: Text.ElideRight
    }

    Item {
        id: field

        x: Style.settings.rowLabelWidth
        width: root.width - field.x
        height: root.height
    }
}

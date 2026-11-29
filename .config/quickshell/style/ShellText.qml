import QtQuick

// The shell's text: its font, colour and size unless told otherwise, and
// plain, as much of what it shows comes from outside (networks, devices,
// notifications, PAM) and Text's default, AutoText, renders whatever looks
// like markup as such, fetching an <img> from wherever it points. In style/ so
// the login screen, given a copy of this folder, has it too.
Text {
    color: Colors.text.base
    font.family: Style.text.font
    font.pixelSize: Style.text.size
    textFormat: Text.PlainText
}

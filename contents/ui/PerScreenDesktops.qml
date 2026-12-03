// SPDX-FileCopyrightText: 2026 Thuan Phat <laithuanphat@gmail.com>
// SPDX-License-Identifier: GPL-2.0-or-later

import QtQuick
import org.kde.plasma.plasma5support as P5Support

Item {
    id: setting
    visible: false

    property bool active: false
    readonly property string command:
        "kreadconfig6 --file kwinrc --group Windows --key PerOutputVirtualDesktops --default false"

    function refresh() {
        read.restart();
    }

    P5Support.DataSource {
        id: reader
        engine: "executable"
        onNewData: (sourceName, data) => {
            reader.disconnectSource(sourceName);
            setting.active = data["exit code"] === 0 && String(data.stdout ?? "").trim() === "true";
        }
    }
    Timer {
        id: read
        interval: 200
        running: true
        onTriggered: reader.connectSource(setting.command)
    }
}

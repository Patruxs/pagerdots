// SPDX-FileCopyrightText: 2026 Thuan Phat <laithuanphat@gmail.com>
// SPDX-License-Identifier: GPL-2.0-or-later

pragma ComponentBehavior: Bound

import QtQuick
import ".." as UI

Motion {
    id: base

    required property UI.Dot dot

    travel: kind === "slide" ? Math.max(leadDuration, trailDelay + trailDuration)
                             : dot.unit * 2

    leadDuration: dot.unit * 2
    thickness: dot.size

    property real fromX: 0
    property real fromY: 0

    function setFrom(old, progress = 1) {
        fromX += (old.x + old.width / 2 - fromX) * progress;
        fromY += (old.y + old.height / 2 - fromY) * progress;
    }

    anchors.fill: parent
}

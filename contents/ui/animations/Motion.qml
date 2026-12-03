// SPDX-FileCopyrightText: 2026 Thuan Phat <laithuanphat@gmail.com>
// SPDX-License-Identifier: GPL-2.0-or-later

pragma ComponentBehavior: Bound

import QtQuick

Item {
    property string kind: "slide"

    property int travel: 0

    property int leadDuration: 0
    property int leadEasing: Easing.BezierSpline
    property int trailDelay: 0
    property int trailDuration: leadDuration
    property int trailEasing: leadEasing
    property bool tethered: false
    property real thickness: 0

    property real along: 0
    property real across: 0
    property real squish: 1
    property real lift: 1
    property real flatten: 1
    property real fade: 1
    property real extent: 1
    property real keep: 0

    function start(old, target) {}
}

// SPDX-FileCopyrightText: 2026 Thuan Phat <laithuanphat@gmail.com>
// SPDX-License-Identifier: GPL-2.0-or-later

import QtQuick
import QtQuick.Window
import "../contents/ui/Desktops.js" as Desktops

Window {
    id: win
    visible: true
    property int failures: 0

    function check(actual, expected, label) {
        const a = JSON.stringify(actual), e = JSON.stringify(expected);
        if (a !== e) {
            console.warn("desktops: FAIL " + label + ": got " + a + ", expected " + e);
            win.failures++;
        } else {
            console.warn("desktops: ok " + label);
        }
    }

    Component.onCompleted: {
        check(Desktops.plan(["a", "b", "c", "d"], {}, 0), { create: false, remove: ["d", "c", "b"] }, "boot with no windows at 0");
        check(Desktops.plan(["a", "b", "c", "d"], {}, 2), { create: false, remove: ["d", "b", "a"] }, "boot with no windows at 2");
        check(Desktops.plan(["a", "b", "c", "d"], { a: ["w"] }, 0), { create: false, remove: ["d", "c"] }, "one used desktop keeps the trailing one");
        check(Desktops.plan(["a", "b"], { a: ["w"], b: ["x"] }, 0), { create: true, remove: [] }, "last desktop used creates one");
        check(Desktops.plan(["a", "b", "c"], { a: ["w"] }, 1), { create: false, remove: ["c"] }, "empty desktop in the middle is removed");
        check(Desktops.plan([], {}, -1), { create: false, remove: [] }, "no desktops");

        check(Desktops.nextName(["Desktop 1", "Desktop 3"], "Desktop"), "Desktop 4", "next name skips an existing one");
        check(Desktops.nextName(["Desktop 1", "Desktop 2"], ""), "", "next name defaults to KWin");
        check(Desktops.nextName(["Work 5"], "Work"), "Work 6", "next name follows the highest number");

        check(Desktops.renames(["a", "b", "c"], ["Desktop 1", "Desktop 3", "Desktop 4"], "Desktop").map(r => r.name),
              ["Desktop 2", "Desktop 3"], "gaps are closed");
        check(Desktops.renames(["a", "b"], ["Desktop 1", "Desktop 2"], "Desktop"), [], "sequential names are left alone");
        check(Desktops.renames(["a", "b", "c"], ["Desktop 1", "Work 7", "Desktop 3"], "").map(r => r.name),
              ["Work 1", "Desktop 2"], "each prefix is numbered on its own");
        check(Desktops.renames(["a", "b", "c"], ["Desktop 1", "Work 7", "Desktop 3"], "Desktop").map(r => r.id),
              ["c"], "a configured base leaves other prefixes alone");
        check(Desktops.renames(["a"], ["Games"], "Desktop"), [], "custom names are left alone");
    }

    Timer {
        interval: 100
        running: true
        onTriggered: {
            console.warn(win.failures ? "desktops: FAILED " + win.failures : "desktops: done");
            Qt.exit(win.failures ? 1 : 0);
        }
    }
}

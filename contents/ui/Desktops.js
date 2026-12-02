// SPDX-FileCopyrightText: 2026 Thuan Phat <laithuanphat@gmail.com>
// SPDX-License-Identifier: GPL-2.0-or-later
.pragma library

function plan(ids, titles, currentIndex) {
    const empty = ids.map(id => !(titles[id]?.length > 0));
    const lastUsed = empty.lastIndexOf(false);
    const keep = lastUsed >= 0 ? lastUsed + 1 : Math.max(currentIndex, 0);
    const remove = [];
    for (let i = ids.length - 1; i >= 0; i--) {
        if (empty[i] && i !== keep && i !== currentIndex) remove.push(ids[i]);
    }
    return { create: ids.length > 0 && !empty[ids.length - 1], remove };
}

const NUMBERED = /^(.*\S)\s+(\d+)$/;

function nextName(names, base) {
    if (!base) return "";
    let highest = 0;
    for (const name of names) {
        const match = NUMBERED.exec(name ?? "");
        if (match && match[1] === base) highest = Math.max(highest, Number(match[2]));
    }
    return base + " " + (highest + 1);
}

function renames(ids, names, base) {
    if (!base) return [];
    const result = [];
    let number = 0;
    for (let i = 0; i < ids.length; i++) {
        const name = names[i] ?? "";
        if (NUMBERED.exec(name)?.[1] !== base) continue;
        number++;
        const wanted = base + " " + number;
        if (wanted !== name) result.push({ id: ids[i], name: wanted });
    }
    return result;
}

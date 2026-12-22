// Draws the panel's textures (white shapes with alpha, tinted in the game): node make_art.js [folder for PNG copies]
// round.tga  filled rounded square, cut into nine parts by Theme.lua   shadow.tga  the same, blurred   icons.tga  4 x 8 symbols
// disc.tga, pill.tga  the switch
const fs = require('fs'), path = require('path'), zlib = require('zlib');
const out = path.join(__dirname, 'TortoiseForeverSelfbotPanel', 'Art');
fs.mkdirSync(out, { recursive: true });

const clamp = v => Math.max(0, Math.min(1, v));
function raster(w, cover, h = w) {                 // cover(x, y) = share of the pixel that is filled
    const a = new Uint8Array(w * h);
    for (let y = 0; y < h; y++) for (let x = 0; x < w; x++) a[y * w + x] = Math.round(255 * clamp(cover(x + 0.5, y + 0.5)));
    return a;
}
function tga(a, w, h) {
    const head = Buffer.alloc(18); head[2] = 2; head.writeUInt16LE(w, 12); head.writeUInt16LE(h, 14); head[16] = 32; head[17] = 8;
    const px = Buffer.alloc(w * h * 4, 255);
    for (let y = 0; y < h; y++) for (let x = 0; x < w; x++) px[((h - 1 - y) * w + x) * 4 + 3] = a[y * w + x];
    return Buffer.concat([head, px]);
}
function png(a, w, h) {
    const raw = Buffer.alloc((w * 4 + 1) * h, 255);
    for (let y = 0; y < h; y++) { raw[y * (w * 4 + 1)] = 0; for (let x = 0; x < w; x++) raw[y * (w * 4 + 1) + 1 + x * 4 + 3] = a[y * w + x]; }
    const chunk = (t, d) => { const b = Buffer.concat([Buffer.from(t), d]), l = Buffer.alloc(4), c = Buffer.alloc(4); l.writeUInt32BE(d.length); c.writeUInt32BE(zlib.crc32(b)); return Buffer.concat([l, b, c]); };
    const ihdr = Buffer.alloc(13); ihdr.writeUInt32BE(w, 0); ihdr.writeUInt32BE(h, 4); ihdr[8] = 8; ihdr[9] = 6;
    return Buffer.concat([Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]), chunk('IHDR', ihdr), chunk('IDAT', zlib.deflateSync(raw)), chunk('IEND', Buffer.alloc(0))]);
}
function save(name, a, w, h) {
    fs.writeFileSync(path.join(out, name + '.tga'), tga(a, w, h));
    if (process.argv[2]) fs.writeFileSync(path.join(process.argv[2], name + '.png'), png(a, w, h));
}

const rrect = (x, y, w, h, r) => (px, py) => {
    const dx = Math.abs(px - x - w / 2) - w / 2 + r, dy = Math.abs(py - y - h / 2) - h / 2 + r;
    return Math.hypot(Math.max(dx, 0), Math.max(dy, 0)) + Math.min(Math.max(dx, dy), 0) - r;
};
const disc = (x, y, r) => (px, py) => Math.hypot(px - x, py - y) - r;
const seg = (x1, y1, x2, y2, r) => (px, py) => {
    const dx = x2 - x1, dy = y2 - y1, t = clamp(((px - x1) * dx + (py - y1) * dy) / (dx * dx + dy * dy || 1));
    return Math.hypot(px - x1 - t * dx, py - y1 - t * dy) - r;
};
const ring = (x, y, R, r) => (px, py) => Math.abs(Math.hypot(px - x, py - y) - R) - r;
const arc = (x, y, R, r, from, to) => {             // degrees, clockwise from the top
    const at = d => [x + R * Math.sin(d * Math.PI / 180), y - R * Math.cos(d * Math.PI / 180)];
    const a = at(from), b = at(to);
    return (px, py) => {
        let d = Math.atan2(px - x, y - py) * 180 / Math.PI; while (d < from) d += 360;
        return d <= to ? Math.abs(Math.hypot(px - x, py - y) - R) - r : Math.min(Math.hypot(px - a[0], py - a[1]), Math.hypot(px - b[0], py - b[1])) - r;
    };
};
const poly = pts => (px, py) => {
    let d = Infinity, inside = false;
    for (let i = 0, j = pts.length - 1; i < pts.length; j = i++) {
        const [xi, yi] = pts[i], [xj, yj] = pts[j];
        d = Math.min(d, seg(xi, yi, xj, yj, 0)(px, py));
        if ((yi > py) !== (yj > py) && px < (xj - xi) * (py - yi) / (yj - yi) + xi) inside = !inside;
    }
    return inside ? -d : d;
};
const any = (...f) => (x, y) => Math.min(...f.map(g => g(x, y)));
const cut = (f, g) => (x, y) => Math.max(f(x, y), -g(x, y));
const both = (f, g) => (x, y) => Math.max(f(x, y), g(x, y));

save('round', raster(64, (x, y) => 0.5 - rrect(0, 0, 64, 64, 24)(x, y)), 64, 64);
save('disc', raster(64, (x, y) => 0.5 - disc(32, 32, 31)(x, y)), 64, 64);
save('pill', raster(128, (x, y) => 0.5 - rrect(1, 1, 126, 62, 31)(x, y), 64), 128, 64);
save('shadow', raster(64, (x, y) => { const v = clamp(-(rrect(0, 0, 64, 64, 24)(x, y)) / 22); return v * v * (3 - 2 * v); }), 64, 64);

const teeth = [0, 45, 90, 135].map(d => { const s = Math.sin(d * Math.PI / 180), c = Math.cos(d * Math.PI / 180); return seg(32 - 21 * s, 32 - 21 * c, 32 + 21 * s, 32 + 21 * c, 4.5); });
const icons = [
    any(rrect(10, 10, 19, 24, 4), rrect(35, 10, 19, 14, 4), rrect(10, 40, 19, 14, 4), rrect(35, 30, 19, 24, 4)),                    // overview
    any(...[[17, 42], [32, 22], [47, 38]].flatMap(([y, k]) => [cut(seg(11, y, 53, y, 2.6), disc(k, y, 9)), ring(k, y, 5, 2.4)])),     // abilities
    cut(poly([[17, 9], [47, 9], [47, 55], [32, 43], [17, 55]]), poly([[23, 15], [41, 15], [41, 43], [32, 36], [23, 43]])),            // profiles
    any(disc(25, 22, 9), both(disc(25, 52, 18), rrect(0, 0, 64, 52, 0)), cut(disc(44, 25, 7), disc(25, 22, 12)), cut(both(disc(45, 52, 14), rrect(0, 0, 64, 52, 0)), disc(25, 52, 21))),   // group
    any(ring(21, 32, 10, 3), seg(32, 32, 54, 32, 3), seg(53, 32, 53, 41, 3), seg(44, 32, 44, 39, 3)),                                // key
    cut(any(disc(32, 32, 17), ...teeth), disc(32, 32, 8)),                                                                          // settings
    any(arc(32, 34, 18, 3, 38, 322), seg(32, 11, 32, 32, 3)),                                                                       // power
    any(seg(18, 18, 46, 46, 3), seg(46, 18, 18, 46, 3)),                                                                            // close
    any(cut(rrect(15, 29, 34, 25, 5), disc(32, 41, 4)), both(ring(32, 25, 11, 3), rrect(0, 0, 64, 31, 0))),                         // lock
    any(cut(rrect(15, 29, 34, 25, 5), disc(32, 41, 4)), arc(32, 21, 11, 3, 270, 420), seg(21, 21, 21, 30, 3)),                      // unlock
    any(arc(32, 32, 18, 3, 60, 350), poly([[27, 4], [27, 24], [41, 14]])),                                                          // refresh
    any(ring(28, 28, 14, 3), seg(39, 39, 52, 52, 3.6)),                                                                             // search
    any(seg(14, 19, 50, 19, 2.6), seg(26, 12, 38, 12, 2.6), cut(rrect(18, 19, 28, 36, 5), any(seg(27, 28, 27, 46, 2), seg(37, 28, 37, 46, 2)))),   // delete
    cut(any(rrect(9, 13, 46, 32, 9), poly([[18, 42], [34, 42], [18, 56]])), any(disc(22, 29, 3.4), disc(32, 29, 3.4), disc(42, 29, 3.4))),         // chat
    any(rrect(12, 24, 30, 28, 7), cut(disc(43, 35, 10), disc(43, 35, 5)), seg(21, 17, 21, 11, 2.2), seg(32, 17, 32, 11, 2.2)),      // cup
    poly([[36, 6], [14, 36], [29, 36], [25, 58], [50, 26], [34, 26]]),                                                              // bolt
    any(...[14, 32, 50].map(y => any(disc(15, y, 5), seg(27, y, 51, y, 3)))),                                                       // rotation
    any(seg(32, 15, 32, 49, 3.2), seg(15, 32, 49, 32, 3.2)),                                                                        // plus
    any(seg(16, 40, 32, 24, 3.4), seg(32, 24, 48, 40, 3.4)),                                                                        // up
    any(seg(16, 24, 32, 40, 3.4), seg(32, 40, 48, 24, 3.4)),                                                                        // down
    any(seg(24, 40, 46, 18, 5), poly([[12, 52], [16, 40], [24, 48]])),                                                              // edit
    any(seg(20, 32, 45, 17, 2.4), seg(20, 32, 45, 47, 2.4), disc(18, 32, 7.5), disc(46, 16, 7.5), disc(46, 48, 7.5)),               // share
];
const atlas = new Uint8Array(256 * 512);
icons.forEach((f, i) => {
    const a = raster(64, (x, y) => 0.5 - f(x, y));
    for (let y = 0; y < 64; y++) for (let x = 0; x < 64; x++) atlas[((i >> 2) * 64 + y) * 256 + (i % 4) * 64 + x] = a[y * 64 + x];
});
save('icons', atlas, 256, 512);

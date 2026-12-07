using Toybox.ActivityMonitor;
using Toybox.Graphics;
using Toybox.Time;
using Toybox.Time.Gregorian;
using Toybox.Math;
using Toybox.System;
using Toybox.Timer;
using Toybox.WatchUi;

class PinkDotsView extends WatchUi.WatchFace {
    private var PAPER = Graphics.COLOR_BLACK;
    private var INK = Graphics.COLOR_WHITE;
    private var ROSE = Graphics.COLOR_WHITE;
    private var PINK = Graphics.COLOR_WHITE;
    private var awake = false;
    private var driftTimer;
    private var wakeAt = 0;
    private var startPhase = 0;
    private var phase = 0;
    private var drifting = false;

    function initialize() {
        WatchFace.initialize();
        driftTimer = new Timer.Timer();
    }

    function setAwake(value) {
        awake = value;
        PAPER = awake ? 0xFFF4F6 : Graphics.COLOR_BLACK;
        INK = awake ? 0x80163F : Graphics.COLOR_WHITE;
        ROSE = awake ? 0xB5427A : Graphics.COLOR_WHITE;
        PINK = awake ? 0xF8BDDA : Graphics.COLOR_WHITE;
    }

    function onExitSleep() {
        setAwake(true);
        driftTimer.stop();
        wakeAt = System.getTimer();
        startPhase = phase;
        drifting = false;
        driftTimer.start(method(:animate), 50, true);
        WatchUi.requestUpdate();
    }

    function animate() {
        var elapsed = System.getTimer() - wakeAt;
        var remaining = elapsed < 850 ? 1.0 - elapsed / 850.0 : 0.0;
        var distance = 24 * (1 - remaining * remaining * remaining) + elapsed * 0.005;
        var next = (startPhase + distance.toNumber()) % 64;
        if (!drifting && elapsed >= 850) {
            drifting = true;
            driftTimer.stop();
            driftTimer.start(method(:animate), 200, true);
        }
        if (next != phase) {
            phase = next;
            WatchUi.requestUpdate();
        }
    }

    function onEnterSleep() {
        driftTimer.stop();
        setAwake(false);
        WatchUi.requestUpdate();
    }

    function onHide() {
        driftTimer.stop();
        setAwake(false);
    }

    function onUpdate(dc) {
        var center = Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER;
        dc.setColor(PAPER, PAPER);
        dc.clear();
        dc.setColor(PINK, Graphics.COLOR_TRANSPARENT);
        for (var row = 0; row <= 11; row++) {
            var dotY = 12 + row * 32 - phase;
            for (var col = -1; col <= 5; col++) {
                var dotX = 12 + col * 64 + (row % 2) * 32 - phase;
                if (dotX >= -8 && dotX < 288 && dotY >= -8 && dotY < 288) {
                    dc.fillCircle(dotX, dotY, 8);
                }
            }
        }
        dc.setColor(ROSE, Graphics.COLOR_TRANSPARENT);
        if (awake) {
            dc.drawCircle(140, 140, 135);
            dc.setColor(PINK, Graphics.COLOR_TRANSPARENT);
            dc.fillRoundedRectangle(20, 89, 240, 109, 41);
        } else {
            dc.drawCircle(140, 140, 132);
            dc.drawCircle(140, 140, 137);
            dc.drawCircle(140, 140, 138);
        }
        dc.setColor(ROSE, Graphics.COLOR_TRANSPARENT);
        dc.fillRoundedRectangle(20, 86, 240, 109, 41);
        dc.setColor(PAPER, Graphics.COLOR_TRANSPARENT);
        dc.fillRoundedRectangle(22, 88, 236, 105, 39);
        dc.setColor(PINK, Graphics.COLOR_TRANSPARENT);
        for (var x = 61; x <= 219; x += 6) {
            dc.fillCircle(x, 92, 1);
            dc.fillCircle(x, 189, 1);
        }
        for (var y = 127; y <= 155; y += 6) {
            dc.fillCircle(26, y, 1);
            dc.fillCircle(254, y, 1);
        }
        for (var i = 1; i < 9; i++) {
            var angle = i * Math.PI / 18;
            var dx = (35 * Math.cos(angle)).toNumber();
            var dy = (35 * Math.sin(angle)).toNumber();
            dc.fillCircle(61 - dx, 127 - dy, 1);
            dc.fillCircle(219 + dx, 127 - dy, 1);
            dc.fillCircle(61 - dx, 154 + dy, 1);
            dc.fillCircle(219 + dx, 154 + dy, 1);
        }
        sparkle(dc, 65, 85);
        sparkle(dc, 222, 191);
        dc.setColor(ROSE, Graphics.COLOR_TRANSPARENT);
        dc.drawLine(192, 109, 192, 158);

        var clock = System.getClockTime();
        var hour = clock.hour % 12;
        var time = (hour == 0 ? 12 : hour).format("%d") + ":" + clock.min.format("%02d");
        var timeFont = Graphics.FONT_NUMBER_HOT;
        if (dc.getTextWidthInPixels(time, timeFont) > 145) {
            timeFont = Graphics.FONT_NUMBER_MEDIUM;
        }
        dc.setColor(INK, Graphics.COLOR_TRANSPARENT);
        dc.drawText(115, 133, timeFont, time, center);
        drawSeconds(dc, clock.sec);
        dc.drawText(221, 152, Graphics.FONT_SMALL, clock.hour < 12 ? "AM" : "PM", center);
        var date = Gregorian.info(Time.now(), Time.FORMAT_MEDIUM);
        dc.drawText(140, 174, Graphics.FONT_TINY, date.day_of_week + ", " + date.day.format("%d") + " " + date.month, center);

        var battery = System.getSystemStats().battery;
        drawStat(dc, 60, battery.format("%.0f") + "%", battery);
        var steps = ActivityMonitor.getInfo().steps;
        var count = steps == null ? "--" : steps.format("%d");
        for (var i = count.length() - 3; i > 0; i -= 3) {
            count = count.substring(0, i) + "," + count.substring(i, count.length());
        }
        drawStat(dc, 236, count, null);
    }

    function drawStat(dc, y, text, battery) {
        var font = Graphics.FONT_SMALL;
        var left = (280 - dc.getTextWidthInPixels(text, font) - 24) / 2;
        dc.setColor(PAPER, Graphics.COLOR_TRANSPARENT);
        dc.fillRoundedRectangle(left - 6, y - 14, 292 - 2 * left, 28, 14);
        dc.setColor(INK, Graphics.COLOR_TRANSPARENT);
        if (battery != null) {
            dc.drawRoundedRectangle(left, y - 5, 15, 10, 2);
            dc.fillRectangle(left + 16, y - 2, 2, 4);
            var fill = (11 * battery / 100).toNumber();
            if (fill > 0) { dc.fillRectangle(left + 2, y - 3, fill, 6); }
        } else {
            dc.drawRoundedRectangle(left + 1, y - 7, 5, 7, 2);
            dc.drawRoundedRectangle(left + 3, y + 2, 5, 4, 2);
            dc.drawRoundedRectangle(left + 11, y - 8, 5, 7, 2);
            dc.drawRoundedRectangle(left + 10, y + 1, 5, 4, 2);
        }
        dc.drawText(left + 24, y, font, text, Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);
    }

    function onPartialUpdate(dc) {
        dc.setClip(199, 102, 44, 36);
        dc.setColor(PAPER, Graphics.COLOR_TRANSPARENT);
        dc.fillRectangle(199, 102, 44, 36);
        drawSeconds(dc, System.getClockTime().sec);
        dc.clearClip();
    }

    function drawSeconds(dc, seconds) {
        dc.setColor(INK, Graphics.COLOR_TRANSPARENT);
        dc.drawText(221, 120, Graphics.FONT_TINY, seconds.format("%02d"),
                    Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER);
    }

    function sparkle(dc, x, y) {
        dc.setColor(PAPER, Graphics.COLOR_TRANSPARENT);
        dc.fillCircle(x, y, 11);
        dc.setColor(ROSE, Graphics.COLOR_TRANSPARENT);
        dc.fillPolygon([[x, y-10], [x+3, y-3], [x+10, y], [x+3, y+3],
                        [x, y+10], [x-3, y+3], [x-10, y], [x-3, y-3]]);
    }
}

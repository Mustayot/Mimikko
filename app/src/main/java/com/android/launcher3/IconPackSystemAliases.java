package com.android.launcher3;

import java.util.Map;

/** Exact stock-component families recovered from the launcher's own icon-pack extension table. */
final class IconPackSystemAliases {
    private IconPackSystemAliases() {}

    private static final String[] PHONE = {
            "com.android.dialer/com.android.dialer.DialtactsActivity",
            "com.android.dialer/com.android.dialer.app.DialtactsActivity",
            "com.android.contacts/com.android.contacts.activities.DialerActivity",
            "com.android.contacts/com.android.contacts.activities.DialtactsActivity",
            "com.android.contacts/com.android.dialer.DialtactsActivity",
            "com.android.mms/com.yulong.android.contacts.dial.DialActivity",
    };

    private static final String[] CONTACTS = {
            "com.android.contacts/com.android.contacts.activities.PeopleActivity",
    };

    private static final String[] EMAIL = {
            "com.android.email/com.android.email.activity.Welcome",
            "com.android.email/com.android.email.activity.EmailActivity",
    };

    private static final String[] GALLERY = {
            "com.android.gallery3d/com.android.gallery3d.app.GalleryActivity",
    };

    private static final String[] SMS = {
            "com.android.contacts/com.android.mms.ui.ConversationList",
            "com.android.mms/com.android.mms.ui.BootActivity",
            "com.android.mms/com.android.mms.ui.ConversationList",
            "com.android.mms/com.android.mms.ui.traditional.MessageLaunchActivity",
            "com.android.mms/com.yulong.android.mms.ui.MmsConversationListActivity",
    };

    private static final String[] CAMERA = {
            "com.android.camera/com.android.camera.CameraActivity",
            "com.android.camera/com.android.camera.Camera",
            "com.android.camera/com.android.camera.CameraActivityWraper",
            "com.android.camera/com.android.camera.CameraLauncher",
            "com.android.camera2/com.android.camera.CameraLauncher",
            "com.mediatek.camera/com.android.camera.CameraLauncher",
    };

    private static final String[] BROWSER = {
            "com.android.browser/com.android.browser.BrowserActivity",
    };

    private static final String[] CALCULATOR = {
            "com.android.calculator2/com.android.calculator2.Calculator",
            "com.android2.calculator3/com.android2.calculator3.Calculator",
            "com.transsion.calculator/com.transsion.calculator.Calculator",
    };

    private static final String[] CALENDAR = {
            "com.android.calendar/com.android.calendar.AllInOneActivity",
            "com.oneplus.calendar/com.android.calendar.AllInOneActivity",
            "com.android.calendar/com.android.calendar.homepage.AllInOneActivity",
    };

    private static final String[] CLOCK = {
            "com.android.deskclock/com.android.deskclock.DeskClockTabActivity",
            "com.android.deskclock/com.transsion.deskclock.DeskClock",
            "com.transsion.deskclock/com.transsion.deskclock.DeskClock",
    };

    private static final String[][] FAMILIES = {
            PHONE, CONTACTS, EMAIL, GALLERY, SMS, CAMERA, BROWSER, CALCULATOR, CALENDAR, CLOCK
    };

    static void extend(Map<String, Integer> icons, Map<String, int[]> calendars) {
        for (String[] family : FAMILIES) fillMissing(icons, family);
        // Only calendar siblings inherit a complete date series. The parser has already
        // checked all 31 pack-local IDs, and the read-only mapping owns the shared array.
        fillMissing(calendars, CALENDAR);
    }

    private static <T> void fillMissing(Map<String, T> mappings, String[] family) {
        T first = null;
        for (String component : family) {
            first = mappings.get(component);
            if (first != null) break;
        }
        if (first == null) return;
        for (String component : family) {
            mappings.putIfAbsent(component, first);
        }
    }
}

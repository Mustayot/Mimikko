package org.mimikko.launcher;

import java.util.Arrays;

/** awi.kg and aX: throttleFirst on one bound guide control, not the entire wizard. */
final class GuideClickGate {
    private static final long WINDOW_MS = 1000;
    private long acceptedAt = -WINDOW_MS;

    boolean accept(long uptime) {
        if (uptime - acceptedAt < WINDOW_MS) return false;
        acceptedAt = uptime;
        return true;
    }

    /** L3's one-neighbor pager keeps control timing, not detached listener ownership. */
    static final class Pager {
        private final Controls[] pages = new Controls[GuidePresenter.Page.values().length];
        private Binding active;

        Binding show(GuidePresenter.Page page) {
            int position = page.ordinal();
            for (int i = 0; i < pages.length; i++) {
                if (Math.abs(i - position) > 1) pages[i] = null;
            }
            if (pages[position] == null) pages[position] = new Controls();
            active = new Binding(pages[position]);
            return active;
        }

        void clear() {
            active = null;
            Arrays.fill(pages, null);
        }

        final class Binding {
            private final Controls controls;

            private Binding(Controls controls) {
                this.controls = controls;
            }

            boolean accept(boolean back, long uptime) {
                return active == this && (back ? controls.back : controls.next).accept(uptime);
            }
        }

        private static final class Controls {
            final GuideClickGate back = new GuideClickGate();
            final GuideClickGate next = new GuideClickGate();
        }
    }
}

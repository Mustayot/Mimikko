package com.android.launcher3;

/** The writable subset of M207. Compact private text only: no contacts, paths or device metadata. */
final class FeedbackDraft {
    static final int LIMIT = 500;
    static final int MODULE_COUNT = 18;
    static final int BUG = 0, SUGGESTION = 1, THOUGHT = 2;

    final int type, module;
    final String text;

    FeedbackDraft(int type, int module, String text) {
        this.type = type >= BUG && type <= THOUGHT ? type : BUG;
        this.module = module >= 0 && module < MODULE_COUNT ? module : -1;
        this.text = bounded(text, LIMIT);
    }

    static String bounded(CharSequence source, int limit) {
        if (source == null || limit <= 0) return "";
        int end = Math.min(source.length(), limit);
        // InputFilter uses UTF-16 lengths, just as M207 does. Keep pairs indivisible.
        if (end > 0 && Character.isHighSurrogate(source.charAt(end - 1))) end--;
        return source.subSequence(0, end).toString();
    }

    static int allowance(CharSequence source, int start, int end, int available) {
        int stop = (int) Math.min(end, (long) start + Math.max(0, available));
        if (stop > start && Character.isHighSurrogate(source.charAt(stop - 1))) stop--;
        return stop;
    }

    static FeedbackDraft from(Object encoded) {
        if (encoded instanceof String) {
            String[] fields = ((String) encoded).split("\\|", 3);
            try {
                if (fields.length == 3) {
                    return new FeedbackDraft(Integer.parseInt(fields[0]), Integer.parseInt(fields[1]), fields[2]);
                }
            } catch (NumberFormatException malformed) {
                // Stay at the original default without changing stored data on read.
            }
        }
        return new FeedbackDraft(BUG, -1, "");
    }

    String encode() {
        return type + "|" + module + "|" + text;
    }

    boolean moduleVisible() {
        return type != THOUGHT;
    }
}

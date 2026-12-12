package org.mimikko.fixture;

/** Compare against independent expectations, never display arbitrary incoming text. */
final class Passage {
    private static final String[] EXPECTED = {
            "The last boat has gone. For a little while the moon has the harbor to itself.",
            "The hill slipped into a cloud and came out wearing a pine needle.",
            "A bird folded its wings and tucked the last stripe of daylight underneath.",
            "末班船走了。月亮得以独占一小会儿海湾。",
            "山坡钻进一朵云里，出来时别着一枚松针。",
            "小鸟收起翅膀，把最后一缕天光藏进了羽毛里。"
    };

    static String match(String text, int extraCount, boolean hasClip, String plainClip) {
        if (extraCount != 1 || text == null || (hasClip && !text.equals(plainClip))) return null;
        for (String expected : EXPECTED) {
            if (expected.equals(text)) return expected;
        }
        return null;
    }
}

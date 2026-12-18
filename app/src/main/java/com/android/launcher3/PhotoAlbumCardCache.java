package com.android.launcher3;

import java.util.HashMap;
import java.util.Map;
import java.util.function.Predicate;

/** Runtime-only thumbnails/labels, checked at the UI ownership boundary, not at decode time. */
final class PhotoAlbumCardCache<K, V> {
    private final Map<K, V> values = new HashMap<>();

    boolean publish(K key, V card, Predicate<K> grant) {
        if (!grant.test(key)) {
            values.remove(key);
            return false;
        }
        values.put(key, card);
        return true;
    }

    V get(K key) { return values.get(key); }

    V remove(K key) { return values.remove(key); }

    void clear() { values.clear(); }
}

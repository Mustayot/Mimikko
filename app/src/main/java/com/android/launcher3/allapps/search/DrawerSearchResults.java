package com.android.launcher3.allapps.search;

import java.text.Collator;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.Locale;
import java.util.Map;
import java.util.function.Function;

/** P4: written and phonetic terms select rows, without changing their live drawer order. */
final class DrawerSearchResults {
    private DrawerSearchResults() {}

    static <T, K> ArrayList<K> collect(String query, Iterable<T> visible,
            Function<T, CharSequence> titleOf, Function<T, K> keyOf, DrawerSearchAliases aliases) {
        if (query.isEmpty()) return new ArrayList<>();
        String written = query.toLowerCase();
        String phonetic = DrawerSearchAliases.query(query);
        Collator collator = Collator.getInstance();
        collator.setStrength(Collator.PRIMARY);
        collator.setDecomposition(Collator.CANONICAL_DECOMPOSITION);
        String extended = written + '\uFFFF';
        Map<String, String> aliasesInThisQuery = new HashMap<>();
        LinkedHashSet<K> matches = new LinkedHashSet<>();
        for (T row : visible) {
            String title = titleOf.apply(row).toString();
            if (contains(collator, written, extended, title)
                    || (!phonetic.isEmpty() && DrawerSearchAliases.matches(phonetic,
                            aliasesInThisQuery.computeIfAbsent(title, name -> searchAlias(name, aliases))))) {
                matches.add(keyOf.apply(row));
            }
        }
        return new ArrayList<>(matches);
    }

    // Legacy AppInfo also keeps the original characters that have no Han reading. In particular
    // Latin initials and subsequences do not depend on ICU or the optional original Han table.
    private static String searchAlias(String title, DrawerSearchAliases aliases) {
        String phonetic = aliases.alias(title);
        return phonetic.isEmpty() ? title.replace(" ", "").toLowerCase(Locale.ROOT) : phonetic;
    }

    private static boolean contains(Collator collator, String query, String extended, String title) {
        for (int start = 0, last = title.length() - query.length(); start <= last; start++) {
            String slice = title.substring(start, start + query.length());
            int order = collator.compare(query, slice);
            if (order == 0 || (order < 0 && collator.compare(extended, slice) >= 0)) return true;
        }
        return false;
    }
}

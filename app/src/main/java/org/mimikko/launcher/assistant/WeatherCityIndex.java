package org.mimikko.launcher.assistant;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Pattern;

/** Exact M309 records, grouped by first pinyin letter like DBManager and CityListAdapter. */
final class WeatherCityIndex {
    private static final String INDEX_KEY = "index:";
    private static final Pattern PINYIN = Pattern.compile("[a-z]{3,14}");
    private static final WeatherCityIndex FALLBACK = new WeatherCityIndex(null);
    private final List<City> hot;
    private final List<City> all;
    private final Map<String, City> byKey;
    private final Map<Character, Integer> sections;

    static final class City {
        final String key;
        final String name;
        final String pinyin;

        private City(String key, String name, String pinyin) {
            this.key = key;
            this.name = name;
            this.pinyin = pinyin;
        }
    }

    private WeatherCityIndex(List<City> catalog) {
        Map<String, City> keys = new HashMap<>();
        Map<Character, Integer> starts = new LinkedHashMap<>();
        List<City> popular = new ArrayList<>();
        if (catalog != null) {
            // The original compares only the first pinyin character. Stable sort
            // keeps database ID order for all cities in each group.
            catalog.sort(Comparator.comparingInt(city -> city.pinyin.charAt(0)));
            for (int at = 0; at < catalog.size(); at++) {
                City city = catalog.get(at);
                keys.put(city.key, city);
                starts.putIfAbsent(Character.toUpperCase(city.pinyin.charAt(0)), at);
            }
        }
        for (WeatherCities source : WeatherCities.values()) {
            City city = keys.get(source.key);
            if (city == null) {
                city = new City(source.key, source.name, source.key);
                keys.put(city.key, city);
            }
            popular.add(city);
        }
        hot = Collections.unmodifiableList(popular);
        all = catalog == null ? Collections.emptyList() : Collections.unmodifiableList(catalog);
        byKey = Collections.unmodifiableMap(keys);
        sections = Collections.unmodifiableMap(starts);
    }

    static WeatherCityIndex fallback() { return FALLBACK; }

    /** No partial lists: all exact popular rows must also join the qualified catalog. */
    static WeatherCityIndex fromRows(List<String[]> rows, int expected) {
        if (rows.size() != expected || expected < WeatherCities.values().length) return FALLBACK;
        List<City> catalog = new ArrayList<>();
        Map<String, String> namesByPinyin = new HashMap<>();
        for (String[] row : rows) {
            if (row == null || row.length != 2 || row[0] == null || row[0].isEmpty()
                    || row[1] == null || !PINYIN.matcher(row[1]).matches()
                    || namesByPinyin.putIfAbsent(row[1], row[0]) != null) return FALLBACK;
            String key = WeatherCities.read(row[1]) == null ? INDEX_KEY + row[1] : row[1];
            catalog.add(new City(key, row[0], row[1]));
        }
        for (WeatherCities hot : WeatherCities.values()) {
            if (!hot.name.equals(namesByPinyin.get(hot.key))) return FALLBACK;
        }
        return new WeatherCityIndex(catalog);
    }

    boolean isComplete() { return !all.isEmpty(); }
    List<City> popular() { return hot; }
    List<City> all() { return all; }
    City find(String exactKey) { return byKey.get(exactKey); }
    List<Character> letters() { return new ArrayList<>(sections.keySet()); }
    int section(char letter) { return sections.getOrDefault(letter, -1); }

    boolean isUnavailableKey(String key) {
        if (isComplete() || key == null || !key.startsWith(INDEX_KEY)) return false;
        String suffix = key.substring(INDEX_KEY.length());
        return PINYIN.matcher(suffix).matches() && WeatherCities.read(suffix) == null;
    }

    List<City> search(String input) {
        String needle = input.trim().toLowerCase(Locale.ROOT);
        List<City> matches = new ArrayList<>();
        for (City city : isComplete() ? all : hot) {
            if (city.name.contains(needle) || city.pinyin.contains(needle)) matches.add(city);
        }
        return matches;
    }
}

package org.mimikko.launcher.assistant;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/** The nine shipped M309 HotCityGridAdapter rows, not the full legacy database. */
enum WeatherCities {
    BEIJING("北京", "Beijing"),
    SHANGHAI("上海", "Shanghai"),
    GUANGZHOU("广州", "Guangzhou"),
    SHENZHEN("深圳", "Shenzhen"),
    HANGZHOU("杭州", "Hangzhou"),
    NANJING("南京", "Nanjing"),
    TIANJIN("天津", "Tianjin"),
    WUHAN("武汉", "Wuhan"),
    CHONGQING("重庆", "Chongqing");

    final String key;
    final String name;
    final String romanized;

    WeatherCities(String name, String romanized) {
        this.name = name;
        this.romanized = romanized;
        key = romanized.toLowerCase(Locale.ROOT);
    }

    static WeatherCities read(String exactKey) {
        for (WeatherCities city : values()) {
            if (city.key.equals(exactKey)) return city;
        }
        return null;
    }

    static List<WeatherCities> search(String input) {
        String query = input == null ? "" : input.trim().toLowerCase(Locale.ROOT);
        List<WeatherCities> results = new ArrayList<>();
        for (WeatherCities city : values()) {
            if (city.name.contains(query) || city.key.contains(query)) results.add(city);
        }
        return results;
    }
}

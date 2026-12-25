package org.mimikko.launcher.assistant;

import java.io.DataInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.List;

/** Exact, bounded ID-ordered projection. An incomplete catalog is never selectable. */
final class WeatherCityProjection {
    private static final int SIZE = 5812;
    private static final String SHA = "664874c1e8884a0a3f7ddbe42993bc56eb983bdd9eaa9b4f5cbd7d4fbde2593e";

    private WeatherCityProjection() {}

    static WeatherCityIndex read(InputStream source) {
        byte[] bytes = new byte[SIZE];
        try {
            new DataInputStream(source).readFully(bytes);
            if (source.read() != -1) return WeatherCityIndex.fallback();
            byte[] digest = MessageDigest.getInstance("SHA-256").digest(bytes);
            for (int i = 0; i < digest.length; i++) {
                if ((digest[i] & 255) != Integer.parseInt(SHA.substring(i * 2, i * 2 + 2), 16)) {
                    return WeatherCityIndex.fallback();
                }
            }
            List<String[]> rows = new ArrayList<>();
            for (String line : new String(bytes, StandardCharsets.UTF_8).split("\n")) {
                rows.add(line.split("\t", -1));
            }
            return WeatherCityIndex.fromRows(rows, 374);
        } catch (IOException | NoSuchAlgorithmException badIndex) {
            return WeatherCityIndex.fallback();
        }
    }
}

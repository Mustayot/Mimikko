package org.mimikko.launcher.assistant;

import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteException;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.List;

/** Read only the qualified local Classic M309 asset, off the launcher UI thread. */
final class WeatherCityAsset {
    private static final String PATH = "m309_original/china_cities.db";
    private static final String SHA256 = "4300e196d13a6e13805ab11e67eb484e4d95362f2ab153491e0f57eda45c358d";
    private static final int SIZE = 13312;
    private static final int COUNT = 374;

    private WeatherCityAsset() {}

    /** Ordinary debug has a fixed projection; Classic can also resolve its original SQLite asset. */
    static WeatherCityIndex loadWeather(Context app) {
        try (InputStream stream = app.getAssets().open("weather-cities.tsv")) {
            return WeatherCityProjection.read(stream);
        } catch (IOException missing) {
            return load(app);
        }
    }

    static WeatherCityIndex load(Context app) {
        File copy = null;
        try (InputStream source = app.getAssets().open(PATH)) {
            copy = File.createTempFile("m309-cities-", ".db", app.getCacheDir());
            if (!copyQualified(source, copy)) return WeatherCityIndex.fallback();
            List<String[]> cities = new ArrayList<>();
            try (SQLiteDatabase db = SQLiteDatabase.openDatabase(copy.getPath(), null,
                    SQLiteDatabase.OPEN_READONLY | SQLiteDatabase.NO_LOCALIZED_COLLATORS);
                    Cursor cursor = db.rawQuery("SELECT name, pinyin FROM city ORDER BY id", null)) {
                while (cursor.moveToNext()) {
                    if (cities.size() == COUNT) return WeatherCityIndex.fallback();
                    cities.add(new String[] {cursor.getString(0), cursor.getString(1)});
                }
            }
            return WeatherCityIndex.fromRows(cities, COUNT);
        } catch (IOException | SQLiteException | NoSuchAlgorithmException exception) {
            return WeatherCityIndex.fallback();
        } finally {
            if (copy != null) copy.delete();
        }
    }

    private static boolean copyQualified(InputStream source, File file)
            throws IOException, NoSuchAlgorithmException {
        MessageDigest digest = MessageDigest.getInstance("SHA-256");
        int total = 0;
        byte[] buffer = new byte[2048];
        try (FileOutputStream output = new FileOutputStream(file)) {
            int read;
            while ((read = source.read(buffer)) != -1) {
                total += read;
                if (total > SIZE) return false;
                digest.update(buffer, 0, read);
                output.write(buffer, 0, read);
            }
        }
        byte[] hash = digest.digest();
        for (int i = 0; i < hash.length; i++) {
            int expected = Integer.parseInt(SHA256.substring(i * 2, i * 2 + 2), 16);
            if ((hash[i] & 255) != expected) return false;
        }
        return total == SIZE;
    }
}

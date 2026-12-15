package org.mimikko.launcher.companion;

import android.util.JsonReader;
import android.util.JsonToken;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;

/** One qualified local export. This is not an archive reader, asset finder or model downloader. */
final class ClassicPack {
    final ClassicVariant variant;
    final ClassicActions actions;
    final ClassicVoiceProfile profile;
    private final Map<String, File> files;

    // Off-thread only. Owner supplies a verified, immutable-on-disk snapshot of authorized files.
    ClassicPack(Map<String, File> approved, String skin, String color, String language, int level,
            String nickname, Random random) throws IOException {
        files = Collections.unmodifiableMap(new HashMap<>(approved));
        Map<String, Object> index = new HashMap<>();
        for (Map.Entry<String, File> item : files.entrySet()) {
            File file = item.getValue();
            if (file == null || !file.isFile() || !file.canRead()) {
                throw new IOException("Incomplete character export");
            }
            index.put(item.getKey(), file);
        }
        for (String key : new String[] {"meta.json", "action_categories.json", "actions.json",
                ClassicVariant.settingKey(skin, color)}) {
            try (JsonReader reader = new JsonReader(new InputStreamReader(
                    new FileInputStream(file(key)), StandardCharsets.UTF_8))) {
                index.put(key, decode(reader));
                if (reader.peek() != JsonToken.END_DOCUMENT) throw new IOException("Trailing input");
            }
        }
        variant = new ClassicVariant(index, skin, color);
        profile = new ClassicVoiceProfile(language, level, nickname);
        actions = variant.actions(profile.language, profile.level, profile.salutation, random);
    }

    File file(String key) {
        File file = files.get(key);
        if (file == null) throw new IllegalArgumentException("Unknown export key");
        return file;
    }

    private static Object decode(JsonReader reader) throws IOException {
        switch (reader.peek()) {
            case BEGIN_OBJECT:
                Map<String, Object> fields = new HashMap<>();
                reader.beginObject();
                while (reader.hasNext()) {
                    String name = reader.nextName();
                    if (fields.containsKey(name)) throw new IOException("Repeated field");
                    fields.put(name, decode(reader));
                }
                reader.endObject();
                return fields;
            case BEGIN_ARRAY:
                List<Object> elements = new ArrayList<>();
                reader.beginArray();
                while (reader.hasNext()) elements.add(decode(reader));
                reader.endArray();
                return elements;
            case STRING:
                return reader.nextString();
            case NUMBER:
                String value = reader.nextString();
                try {
                    return Long.valueOf(value);
                } catch (NumberFormatException fractional) {
                    // Extra fields such as view matrix coefficients are not action counts.
                    return new java.math.BigDecimal(value);
                }
            case BOOLEAN:
                return reader.nextBoolean();
            case NULL:
                reader.nextNull();
                return null;
            default:
                throw new IOException("Unexpected character metadata");
        }
    }
}

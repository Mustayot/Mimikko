package org.mimikko.launcher.assistant;

import android.content.Context;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.Random;

/** Optional local Classic raw/d.json. No copy is tracked in maintained source. */
final class ServiceGreetingSource {
    private static final String PATH = "p9_original/greeting.json";
    private static final int MAX_BYTES = 4096;
    private static final int[] SIZES = {7, 4, 5, 3, 6, 6, 6};
    private final String[][] lines;

    private ServiceGreetingSource(String[][] lines) {
        this.lines = lines;
    }

    static ServiceGreetingSource load(Context context) {
        if (!"zh".equals(context.getResources().getConfiguration().getLocales().get(0).getLanguage())) {
            return null;
        }
        try (InputStream input = context.getAssets().open(PATH);
                ByteArrayOutputStream utf8 = new ByteArrayOutputStream()) {
            byte[] buffer = new byte[1024];
            int count;
            while ((count = input.read(buffer)) != -1) {
                if (utf8.size() + count > MAX_BYTES) return null;
                utf8.write(buffer, 0, count);
            }
            return parse(new String(utf8.toByteArray(), StandardCharsets.UTF_8));
        } catch (IOException | JSONException invalid) {
            return null;
        }
    }

    private static ServiceGreetingSource parse(String text) throws JSONException {
        JSONArray groups = new JSONArray(text);
        if (groups.length() != ServiceGreetingPolicy.BUCKETS) return null;
        String[][] lines = new String[ServiceGreetingPolicy.BUCKETS][];
        for (int i = 0; i < lines.length; i++) {
            JSONObject group = groups.getJSONObject(i);
            int type = group.getInt("type");
            if (!ServiceGreetingPolicy.matchesBucket(type, group.getInt("startTime"),
                    group.getInt("endTime")) || lines[type] != null) return null;
            JSONArray content = group.getJSONArray("content");
            if (content.length() != SIZES[type]) return null;
            lines[type] = new String[content.length()];
            for (int j = 0; j < content.length(); j++) {
                Object item = content.get(j);
                if (!(item instanceof String) || ((String) item).trim().isEmpty()) return null;
                lines[type][j] = (String) item;
            }
        }
        return new ServiceGreetingSource(lines);
    }

    Choice pick(int type, int previous, Random random) {
        String[] group = lines[type];
        int index = ServiceGreetingPolicy.choose(group.length, previous,
                group.length == 1 ? 0 : random.nextInt(group.length - 1));
        return new Choice(index, group[index]);
    }

    static final class Choice {
        final int index;
        final String text;
        Choice(int index, String text) {
            this.index = index;
            this.text = text;
        }
    }
}

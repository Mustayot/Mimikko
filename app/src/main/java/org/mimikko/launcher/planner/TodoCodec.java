package org.mimikko.launcher.planner;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import org.json.JSONTokener;

/** Only the dedicated journal column contains a document. Never parse legacy text as JSON. */
final class TodoCodec {
    private static final String VERSION = "v1.0";
    private static final int MAX_ENCODED = 512 * 1024;

    static String encode(TodoDocument doc) {
        if (doc.blank() || doc.rows.size() > TodoDocument.MAX_ROWS) throw new IllegalArgumentException();
        try {
            JSONArray rows = new JSONArray();
            int length = 0;
            for (TodoDocument.Row row : doc.rows) {
                length += row.content.length();
                if (length > TodoDocument.MAX_CHARS || row.requiredRows < 1) throw new IllegalArgumentException();
                rows.put(new JSONObject().put("content", row.content).put("isCompleted", row.completed)
                        .put("requiredRows", row.requiredRows));
            }
            // The editor bridge serializes the first entry here, not the separate title field.
            String encoded = new JSONObject().put("title", doc.rows.get(0).content)
                    .put("entries", rows).put("format_version", VERSION)
                    .put("assumed_viewport_width", doc.viewport).toString();
            if (encoded == null || encoded.length() > MAX_ENCODED) throw new IllegalArgumentException();
            return encoded;
        } catch (JSONException invalid) {
            throw new IllegalArgumentException();
        }
    }

    static TodoDocument decode(String title, String encoded) {
        if (encoded.length() > MAX_ENCODED) throw new IllegalArgumentException();
        try {
            JSONTokener input = new JSONTokener(encoded);
            Object value = input.nextValue();
            if (!(value instanceof JSONObject) || input.nextClean() != 0) throw new IllegalArgumentException();
            JSONObject json = (JSONObject) value;
            if (json.has("format_version") && !VERSION.equals(json.get("format_version"))) {
                throw new IllegalArgumentException();
            }
            TodoDocument doc = new TodoDocument();
            doc.title = title;
            doc.viewport = json.has("assumed_viewport_width") ? number(json, "assumed_viewport_width") : 0;
            JSONArray rows = json.getJSONArray("entries");
            if (rows.length() == 0 || rows.length() > TodoDocument.MAX_ROWS) throw new IllegalArgumentException();
            int length = 0;
            for (int i = 0; i < rows.length(); i++) {
                JSONObject item = rows.getJSONObject(i);
                Object content = item.get("content");
                Object done = item.get("isCompleted");
                int height = number(item, "requiredRows");
                if (!(content instanceof String) || !(done instanceof Boolean) || height < 1) {
                    throw new IllegalArgumentException();
                }
                length += ((String) content).length();
                if (length > TodoDocument.MAX_CHARS) throw new IllegalArgumentException();
                doc.rows.add(new TodoDocument.Row((String) content, (Boolean) done, height));
            }
            return doc;
        } catch (JSONException invalid) {
            throw new IllegalArgumentException();
        }
    }

    private static int number(JSONObject json, String key) throws JSONException {
        Object value = json.get(key);
        if (!(value instanceof Integer) || (Integer) value < 0) throw new IllegalArgumentException();
        return (Integer) value;
    }

    private TodoCodec() {}
}

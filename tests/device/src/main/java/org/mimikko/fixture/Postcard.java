package org.mimikko.fixture;

import android.app.Activity;
import android.content.ClipData;
import android.content.ClipDescription;
import android.content.Intent;
import android.os.Bundle;
import android.view.WindowManager;
import android.widget.TextView;

public final class Postcard extends Activity {
    private static final int GRANTS = Intent.FLAG_GRANT_READ_URI_PERMISSION | Intent.FLAG_GRANT_WRITE_URI_PERMISSION
            | Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION | Intent.FLAG_GRANT_PREFIX_URI_PERMISSION;

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        if (!Target.armed(this)) {
            finish();
            return;
        }
        Target.arm(this, false);
        Intent received = getIntent();
        setIntent(new Intent());
        String known;
        try {
            known = inspect(received);
        } catch (RuntimeException unreadable) {
            known = null;
        }
        TextView result = new TextView(this);
        result.setText(known == null ? "Unexpected envelope or passage. Do not count this delivery."
                : "Compare with the selected passage:\n\n" + known
                        + ((received.getFlags() & GRANTS) == 0 ? "\n\nNo URI flags."
                        : "\n\nURI flag present. Investigate before counting."));
        Target.panel(this).addView(result);
    }

    static String inspect(Intent intent) {
        if (!Intent.ACTION_SEND.equals(intent.getAction()) || !"text/plain".equals(intent.getType())
                || intent.getData() != null || intent.getSelector() != null) return null;
        Bundle extras = intent.getExtras();
        if (extras == null || !extras.containsKey(Intent.EXTRA_TEXT)) return null;
        Object text = extras.get(Intent.EXTRA_TEXT);
        if (!(text instanceof String)) return null;
        ClipData clip = intent.getClipData();
        return Passage.match((String) text, extras.size(), clip != null, clip == null ? null : plainCopy(clip));
    }

    // Android can mirror EXTRA_TEXT in ClipData. Reject other payloads without opening or coercing them.
    private static String plainCopy(ClipData clip) {
        if (clip.getItemCount() != 1) return null;
        ClipDescription description = clip.getDescription();
        CharSequence label = description.getLabel();
        if (label != null && label.length() != 0 && !"text".equals(label)) return null;
        if (description.getExtras() != null || description.getMimeTypeCount() != 1
                || !"text/plain".equals(description.getMimeType(0))) return null;
        ClipData.Item item = clip.getItemAt(0);
        if (item.getUri() != null || item.getIntent() != null || item.getHtmlText() != null) return null;
        return item.getText() instanceof String ? (String) item.getText() : null;
    }
}

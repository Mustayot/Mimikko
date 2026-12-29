package org.mimikko.launcher.companion;

import android.app.Dialog;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.os.Build;
import android.os.SystemClock;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.android.launcher3.ClassicBoardWidget;
import com.android.launcher3.Launcher;

import java.time.Instant;
import java.time.LocalTime;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

/** Recovered L3 Board surface. Never a receiver, system provider, or audio owner. */
public final class ClassicSpeechBoard extends LinearLayout {
    private final ClassicBoardConversation conversation = new ClassicBoardConversation();
    private final Map<String, Integer> icons = new HashMap<>();
    private final Runnable expiry = this::render;
    private ClassicReadiness.Snapshot role;
    private Object mount;
    private Object attachment;
    private String roleName;
    private View header;
    private TextView name;
    private ClassicBoardRevealText text;
    private ImageView history;
    private ClassicBoardConversation.Line showing;
    private Dialog dialog;
    private Boolean day;
    private int lastHour = -1;

    public ClassicSpeechBoard(Context context, AttributeSet attrs) {
        super(context, attrs);
        setSaveFromParentEnabled(false);
        setImportantForAutofill(IMPORTANT_FOR_AUTOFILL_NO_EXCLUDE_DESCENDANTS);
        if (Build.VERSION.SDK_INT >= 29) {
            setImportantForContentCapture(IMPORTANT_FOR_CONTENT_CAPTURE_NO_EXCLUDE_DESCENDANTS);
        }
    }

    public static int resource(Context context, String type, String name) {
        return context.getResources().getIdentifier(name, type, context.getPackageName());
    }

    private int id(String name) { return resource(getContext(), "id", name); }
    private int drawable(String name) { return resource(getContext(), "drawable", name); }
    private CharSequence label(String name) { return getContext().getText(resource(getContext(), "string", name)); }

    @Override protected void onFinishInflate() {
        super.onFinishInflate();
        header = findViewById(id("classic_board_header"));
        name = findViewById(id("classic_board_role"));
        text = findViewById(id("classic_board_line"));
        history = findViewById(id("classic_board_history_open"));
        history.setContentDescription(label("classic_board_history_title"));
        history.setOnClickListener(view -> openHistory());
        setVisibility(INVISIBLE);
        TypedArray original = getResources().obtainTypedArray(resource(getContext(),
                "array", "classic_board_action_icons"));
        try {
            int icon = 0;
            TypedValue value = new TypedValue();
            for (int i = 0; i < original.length(); i++) {
                if (!original.getValue(i, value)) continue;
                if (value.resourceId != 0) icon = value.resourceId;
                else if (icon != 0 && value.string != null) {
                    icons.put(value.string.toString().trim(), icon);
                }
            }
        } finally {
            original.recycle();
        }
    }

    Object attachment() { return attachment; }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        attachment = new Object();
    }

    /** The outer Launcher checks exact saved row and attached current screen before binding. */
    void bindLineOwner(ClassicReadiness.Snapshot nextRole, Object nextMount) {
        if (role == nextRole && mount == nextMount) return;
        closeHistory();
        removeCallbacks(expiry);
        role = nextRole;
        mount = nextMount;
        ClassicWardrobe.Binding binding = role == null ? null : role.wardrobe();
        roleName = binding == null ? null : binding.active.name;
        conversation.bind(role, mount);
        lastHour = -1;
        showing = null;
        day = null;
        if (roleName == null || mount == null) {
            setVisibility(INVISIBLE);
            name.setText("");
            text.show("", null);
        } else {
            name.setText(roleName);
            setVisibility(VISIBLE);
            render();
        }
    }

    void speech(ClassicReadiness.Snapshot owner, Object attached, String icon, ClassicSession.Order order) {
        if (owner != ClassicReadiness.current() || roleName == null || !isShown()
                || !isAttachedToWindow() || !hasWindowFocus()) return;
        if (conversation.offer(owner, attached, order.spokenText, icon, order.duration,
                SystemClock.elapsedRealtime(), System.currentTimeMillis())) render();
    }

    void render() {
        removeCallbacks(expiry);
        if (roleName == null || mount == null || !isAttachedToWindow()
                || role != ClassicReadiness.current()) return;
        lastHour = LocalTime.now().getHour();
        int localHour = lastHour;
        boolean isDay = localHour >= 6 && localHour <= 22;
        boolean samePalette = day != null && day == isDay;
        if (!samePalette) {
            day = isDay;
            setBackgroundResource(drawable(isDay ? "classic_board_day" : "classic_board_night"));
            header.setBackgroundResource(drawable(isDay ? "classic_board_header_day" : "classic_board_header_night"));
            int accent = isDay ? 0xfff7657c : Color.WHITE;
            text.setTextColor(isDay ? 0xff666666 : Color.WHITE);
            name.setTextColor(accent);
            history.setColorFilter(accent);
        }
        long now = SystemClock.elapsedRealtime();
        ClassicBoardConversation.Line line = conversation.current(role, mount, now);
        if (line != showing || !samePalette) {
            showing = line;
            Integer icon = line == null ? null : icons.get(line.icon);
            text.show(line == null ? label(isDay ? "classic_board_working" : "classic_board_resting") : line.text,
                    icon == null ? null : getContext().getDrawable(icon).mutate());
        }
        if (line != null && hasWindowFocus()) postDelayed(expiry, line.deadline - now);
    }

    void refreshClock() {
        if (lastHour != LocalTime.now().getHour()) render();
    }

    @Override public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (focused) render();
        else removeCallbacks(expiry);
    }

    private void openHistory() {
        if (!isAttachedToWindow() || !isShown() || !hasWindowFocus() || role == null
                || role != ClassicReadiness.current() || mount == null || dialog != null
                || !ClassicBoardWidget.visible(Launcher.getLauncher(getContext())).contains(this)) return;
        Context context = getContext();
        View body = LayoutInflater.from(context).inflate(resource(context, "layout", "classic_board_history"), null);
        RecyclerView list = body.findViewById(id("classic_board_history_list"));
        boolean isDay = day != null && day;
        body.setBackgroundResource(drawable(isDay ? "classic_board_day" : "classic_board_night"));
        body.findViewById(id("classic_board_history_header")).setBackgroundResource(drawable(
                isDay ? "classic_board_header_day" : "classic_board_header_night"));
        TextView title = body.findViewById(id("classic_board_history_label"));
        title.setTextColor(isDay ? 0xfff7657c : Color.WHITE);
        ImageView close = body.findViewById(id("classic_board_history_close"));
        close.setContentDescription(context.getText(android.R.string.cancel));
        close.setColorFilter(title.getCurrentTextColor());

        Dialog displayed = new Dialog(context);
        displayed.requestWindowFeature(Window.FEATURE_NO_TITLE);
        displayed.setContentView(body);
        Window window = displayed.getWindow();
        window.addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        window.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        close.setOnClickListener(v -> closeHistory());
        list.setLayoutManager(new LinearLayoutManager(context));
        list.setAdapter(new RecyclerView.Adapter<HistoryRow>() {
            @Override public int getItemCount() { return rows().size(); }
            @Override public HistoryRow onCreateViewHolder(ViewGroup parent, int type) {
                return new HistoryRow(LayoutInflater.from(context).inflate(resource(context,
                        "layout", "classic_board_history_line"), parent, false));
            }
            @Override public void onBindViewHolder(HistoryRow row, int position) {
                java.util.List<ClassicBoardConversation.Line> current = rows();
                ClassicBoardConversation.Line entry = position < current.size() ? current.get(position) : null;
                row.name.setText(entry == null ? null : roleName);
                row.text.setText(entry == null ? null : entry.text);
                row.time.setText(entry == null ? null : DateTimeFormatter.ofPattern("HH:mm").format(
                        Instant.ofEpochMilli(entry.wallTime).atZone(ZoneId.systemDefault())));
                int color = isDay ? 0xff666666 : Color.WHITE;
                row.name.setTextColor(color);
                row.time.setTextColor(color);
                row.text.setTextColor(color);
            }
            @Override public void onViewRecycled(HistoryRow row) {
                row.name.setText("");
                row.text.setText("");
                row.time.setText("");
            }
            private java.util.List<ClassicBoardConversation.Line> rows() {
                if (dialog != displayed || ClassicSpeechBoard.this.role != ClassicReadiness.current()) {
                    return Collections.emptyList();
                }
                return conversation.recent(role, mount);
            }
        });
        displayed.setOnDismissListener(d -> {
            list.setAdapter(null);
            if (dialog == displayed) dialog = null;
        });
        dialog = displayed;
        try {
            displayed.show();
            android.graphics.Rect rect = new android.graphics.Rect();
            getWindowVisibleDisplayFrame(rect);
            window.setLayout(rect.width() * 7 / 8, rect.height() * 7 / 8);
        } catch (WindowManager.BadTokenException unavailable) {
            closeHistory();
        }
    }

    private final class HistoryRow extends RecyclerView.ViewHolder {
        final TextView name, text, time;
        HistoryRow(View view) {
            super(view);
            name = view.findViewById(id("classic_board_record_role"));
            text = view.findViewById(id("classic_board_record_text"));
            time = view.findViewById(id("classic_board_record_time"));
        }
    }

    private void closeHistory() {
        Dialog previous = dialog;
        dialog = null;
        if (previous != null) previous.dismiss();
    }

    @Override protected void onDetachedFromWindow() {
        attachment = null;
        bindLineOwner(null, null);
        super.onDetachedFromWindow();
    }
}

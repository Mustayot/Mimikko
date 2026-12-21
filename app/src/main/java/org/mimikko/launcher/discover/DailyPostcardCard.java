package org.mimikko.launcher.discover;

import android.app.Activity;
import android.content.Context;
import android.content.res.Resources;
import android.util.AttributeSet;
import android.widget.TextView;

import com.android.launcher3.R;

import java.time.Clock;
import java.time.LocalDate;
import java.time.ZoneId;

/** The two faces of an attached P9.1-0 row, using the existing offline edition. */
public final class DailyPostcardCard extends TextView {
    private static final ZoneId DAILY_ZONE = ZoneId.of("Asia/Shanghai");
    private final Clock clock;
    private LocalDate revealedDay;
    private Catalog.Page revealed;

    public DailyPostcardCard(Context context, AttributeSet attrs) {
        this(context, attrs, Clock.system(DAILY_ZONE));
    }

    DailyPostcardCard(Context context, AttributeSet attrs, Clock clock) {
        super(context, attrs);
        this.clock = clock;
    }

    public void reset() {
        revealedDay = null;
        revealed = null;
        setText(R.string.service_daily_cover);
    }

    public boolean activate(Activity owner) {
        LocalDate today = LocalDate.now(clock);
        if (today.equals(revealedDay) && revealed != null) {
            return DailyPostcardActivity.open(owner, revealed);
        }
        reset();
        try {
            Catalog.Page page = new Edition(owner).load().daily(today);
            if (!page.available) return false;
            revealed = page;
            revealedDay = today;
            setText(owner.getString(R.string.service_daily_revealed, page.text));
            return true;
        } catch (Resources.NotFoundException | IllegalArgumentException unreadable) {
            return false;
        }
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        refreshDay();
    }

    @Override public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (focused) refreshDay();
    }

    private void refreshDay() {
        if (revealedDay != null && !revealedDay.equals(LocalDate.now(clock))) reset();
    }
}

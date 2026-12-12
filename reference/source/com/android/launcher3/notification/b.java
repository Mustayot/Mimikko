package com.android.launcher3.notification;

import android.app.ActivityOptions;
import android.app.Notification;
import android.app.PendingIntent;
import android.content.Context;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.Icon;
import android.service.notification.StatusBarNotification;
import android.support.v4.app.NotificationCompat;
import android.view.View;
import com.android.launcher3.AbstractFloatingView;
import com.android.launcher3.Launcher;
import com.android.launcher3.ad;
import com.android.launcher3.bf;
import com.android.launcher3.graphics.IconPalette;
import com.android.launcher3.util.u;

/* compiled from: NotificationInfo.java */
/* loaded from: classes.dex */
public class b implements View.OnClickListener {
    public final u afP;
    public final String afQ;
    public final PendingIntent afR;
    public final boolean afS;
    public final boolean afT;
    private int afU;
    private boolean afV;
    private int mBadgeIcon;
    private Drawable mIconDrawable;
    public final CharSequence text;
    public final CharSequence title;

    public b(Context context, StatusBarNotification statusBarNotification) {
        this.afP = u.d(statusBarNotification);
        this.afQ = statusBarNotification.getKey();
        Notification notification = statusBarNotification.getNotification();
        this.title = notification.extras.getCharSequence(NotificationCompat.EXTRA_TITLE);
        this.text = notification.extras.getCharSequence(NotificationCompat.EXTRA_TEXT);
        if (bf.Jq) {
            this.mBadgeIcon = notification.getBadgeIconType();
        }
        Icon largeIcon = this.mBadgeIcon == 1 ? null : notification.getLargeIcon();
        if (largeIcon == null) {
            Icon smallIcon = notification.getSmallIcon();
            if (smallIcon != null) {
                this.mIconDrawable = smallIcon.loadDrawable(context);
            }
            this.afU = statusBarNotification.getNotification().color;
            this.afV = false;
        } else {
            this.mIconDrawable = largeIcon.loadDrawable(context);
            this.afV = true;
        }
        if (this.mIconDrawable == null) {
            this.mIconDrawable = new BitmapDrawable(context.getResources(), ad.T(context).kw().b(statusBarNotification.getUser()));
            this.mBadgeIcon = 0;
        }
        this.afR = notification.contentIntent;
        this.afS = (notification.flags & 16) != 0;
        this.afT = (notification.flags & 2) == 0;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (this.afR == null) {
            return;
        }
        Launcher S = Launcher.S(view.getContext());
        try {
            this.afR.send(null, 0, null, null, null, null, ActivityOptions.makeClipRevealAnimation(view, 0, 0, view.getWidth(), view.getHeight()).toBundle());
            S.gV().a(view, this.afR);
        } catch (PendingIntent.CanceledException e) {
            e.printStackTrace();
        }
        if (this.afS) {
            S.jf().cancelNotification(this.afQ);
        }
        AbstractFloatingView.b(S, 2);
    }

    public Drawable g(Context context, int i) {
        if (this.afV) {
            return this.mIconDrawable;
        }
        this.afU = IconPalette.resolveContrastColor(context, this.afU, i);
        Drawable mutate = this.mIconDrawable.mutate();
        mutate.setTintList(null);
        mutate.setTint(this.afU);
        return mutate;
    }

    public boolean oJ() {
        return this.afV;
    }

    public boolean rP() {
        if (this.afV && this.mBadgeIcon == 2) {
            return true;
        }
        return !this.afV && this.mBadgeIcon == 1;
    }
}

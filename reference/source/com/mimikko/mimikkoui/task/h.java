package com.mimikko.mimikkoui.task;

import android.R;
import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Point;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.support.annotation.ColorInt;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.StringRes;
import android.util.Pair;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import com.mimikko.mimikkoui.task.d;
import def.bgl;
import def.bgq;
import def.bhh;
import def.bhp;
import def.bhr;
import def.bhv;

/* compiled from: TaskUtils.java */
/* loaded from: classes2.dex */
public class h {
    public static final String PREFIX = "guide_task_shown_";
    private static final String TAG = "TaskUtils";
    public static Boolean cOA;

    private static boolean fv(@NonNull Context context) {
        return bhh.aa(context, "");
    }

    public static boolean asM() {
        if (cOA == null) {
            cOA = Boolean.valueOf(fv(g.mAppContext));
        }
        return cOA.booleanValue();
    }

    public static void asN() {
        if (!asM()) {
            throw new IllegalArgumentException("You must call this method on the main Process");
        }
    }

    private static SharedPreferences asO() {
        return g.mAppContext.getSharedPreferences("mimikko_sp", 0);
    }

    public static boolean nw(int i) {
        return asO().getBoolean(PREFIX + i, false);
    }

    public static void nx(int i) {
        asO().edit().putBoolean(PREFIX + i, true).apply();
    }

    public static int Z(@NonNull Activity activity) {
        return activity.getWindow().getDecorView().findViewById(R.id.content).getHeight();
    }

    public static Point c(@NonNull Context context, @StringRes int i, int i2, int i3) {
        TextView textView = (TextView) LayoutInflater.from(context).inflate(d.k.item_layout_guide_tip_text, (ViewGroup) null);
        textView.setText(i);
        textView.measure(View.MeasureSpec.makeMeasureSpec(i2, Integer.MIN_VALUE), View.MeasureSpec.makeMeasureSpec(i3, Integer.MIN_VALUE));
        return new Point(textView.getMeasuredWidth(), textView.getMeasuredHeight());
    }

    public static Bitmap a(@NonNull View view, @Nullable Rect rect, @ColorInt int i) {
        if (rect == null) {
            rect = new Rect(0, 0, view.getWidth(), view.getHeight());
        }
        int dimensionPixelOffset = view.getResources().getDimensionPixelOffset(d.g.guide_bg_corner_radius);
        Bitmap createBitmap = Bitmap.createBitmap(rect.width(), rect.height(), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap);
        Paint paint = new Paint();
        paint.setAntiAlias(true);
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(i);
        float f = dimensionPixelOffset;
        canvas.drawRoundRect(new RectF(0.0f, 0.0f, createBitmap.getWidth(), createBitmap.getHeight()), f, f, paint);
        canvas.translate(-rect.left, -rect.top);
        view.draw(canvas);
        canvas.setBitmap(null);
        return createBitmap;
    }

    @Nullable
    public static Drawable a(@NonNull Activity activity, @NonNull Rect rect) {
        return a(activity, rect, activity.getResources().getDimensionPixelOffset(d.g.guide_bg_corner_radius));
    }

    @Nullable
    public static Drawable a(@NonNull Activity activity, @NonNull Rect rect, float[] fArr) {
        return a(activity, rect, fArr, activity.getResources().getDimensionPixelOffset(d.g.guide_bg_corner_radius));
    }

    @Nullable
    public static Drawable a(@NonNull Activity activity, @NonNull Rect rect, int i) {
        return a(activity, rect, null, i);
    }

    @Nullable
    public static Drawable a(@NonNull Activity activity, @NonNull Rect rect, float[] fArr, int i) {
        ViewGroup viewGroup;
        if (rect.width() <= 0 || rect.height() <= 0) {
            return null;
        }
        bhr.ix("drawHotDrawable");
        View findViewById = activity.findViewById(d.i.guide_mask_view);
        if (findViewById != null) {
            viewGroup = (ViewGroup) findViewById.getParent();
            if (viewGroup != null) {
                viewGroup.removeView(findViewById);
            }
        } else {
            viewGroup = null;
        }
        Bitmap createBitmap = Bitmap.createBitmap(rect.width(), rect.height(), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap);
        canvas.save();
        canvas.translate(-rect.left, -rect.top);
        try {
            activity.getWindow().getDecorView().draw(canvas);
            canvas.restore();
            if (findViewById != null && viewGroup != null) {
                viewGroup.addView(findViewById);
            }
            Bitmap createBitmap2 = Bitmap.createBitmap(rect.width(), rect.height(), Bitmap.Config.ARGB_8888);
            canvas.setBitmap(createBitmap2);
            Paint paint = new Paint();
            paint.setAntiAlias(true);
            paint.setStyle(Paint.Style.FILL);
            paint.setColor(-1);
            RectF rectF = new RectF(0.0f, 0.0f, rect.width(), rect.height());
            if (fArr != null) {
                if (fArr.length != 4) {
                    throw new IllegalArgumentException("radiusArr length must be 4");
                }
                float[] fArr2 = {fArr[0], fArr[0], fArr[1], fArr[1], fArr[2], fArr[2], fArr[3], fArr[3]};
                Path path = new Path();
                path.addRoundRect(rectF, fArr2, Path.Direction.CW);
                canvas.drawPath(path, paint);
            } else {
                float f = i;
                canvas.drawRoundRect(rectF, f, f, paint);
            }
            paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_IN));
            canvas.drawBitmap(createBitmap, (Rect) null, new Rect(0, 0, rect.width(), rect.height()), paint);
            bgq.F(createBitmap);
            bhr.end("drawHotDrawable");
            return new BitmapDrawable(activity.getResources(), createBitmap2);
        } catch (Exception e) {
            bgl.e(TAG, "drawHotDrawable: ", e);
            bgq.F(createBitmap);
            return null;
        }
    }

    public static Pair<Drawable, Rect> a(@NonNull Dialog dialog) {
        View decorView = dialog.getWindow().getDecorView();
        Rect rect = new Rect();
        int[] iArr = new int[2];
        decorView.getGlobalVisibleRect(rect);
        decorView.getLocationOnScreen(iArr);
        rect.offset(iArr[0], iArr[1]);
        return new Pair<>(bhv.cb(decorView), rect);
    }

    public static boolean a(@NonNull final Activity activity, @NonNull final TaskType taskType) {
        boolean e = b.asG().e(taskType);
        if (e && b.asG().d(taskType)) {
            bhp.d(new Runnable() { // from class: com.mimikko.mimikkoui.task.-$$Lambda$h$-m9URGu82CT58MLNPtFsrCFFqHI
                @Override // java.lang.Runnable
                public final void run() {
                    h.b(activity, taskType);
                }
            }, 1000L);
        }
        return e;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void b(Activity activity, TaskType taskType) {
        if (activity == null || activity.isDestroyed()) {
            return;
        }
        b.asG().a(activity, taskType);
    }
}

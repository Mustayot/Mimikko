package com.android.launcher3.graphics;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Process;
import android.os.UserHandle;
import android.support.annotation.UiThread;
import android.util.ArrayMap;
import android.util.Log;
import com.android.launcher3.aa;
import com.android.launcher3.allapps.a;
import com.android.launcher3.ba;
import com.android.launcher3.bf;
import com.android.launcher3.n;

/* loaded from: classes.dex */
public class DrawableFactory {
    private static final Object LOCK = new Object();
    private static final String TAG = "DrawableFactory";
    private static DrawableFactory sInstance;
    private Path mPreloadProgressPath;
    protected final UserHandle mMyUser = Process.myUserHandle();
    protected final ArrayMap<UserHandle, Bitmap> mUserBadges = new ArrayMap<>();

    public static DrawableFactory get(Context context) {
        DrawableFactory drawableFactory;
        synchronized (LOCK) {
            if (sInstance == null) {
                sInstance = (DrawableFactory) bf.a(DrawableFactory.class, context.getApplicationContext(), ba.q.drawable_factory_class);
            }
            drawableFactory = sInstance;
        }
        return drawableFactory;
    }

    public n newIcon(Bitmap bitmap, aa aaVar) {
        return new n(bitmap);
    }

    public PreloadIconDrawable newPendingIcon(Bitmap bitmap, Context context) {
        if (this.mPreloadProgressPath == null) {
            this.mPreloadProgressPath = getPreloadProgressPath(context);
        }
        return new PreloadIconDrawable(bitmap, this.mPreloadProgressPath, context);
    }

    protected Path getPreloadProgressPath(Context context) {
        if (bf.Jq) {
            try {
                Drawable drawable = context.getDrawable(ba.h.adaptive_icon_drawable_wrapper);
                drawable.setBounds(0, 0, 100, 100);
                return (Path) drawable.getClass().getMethod("getIconMask", new Class[0]).invoke(drawable, new Object[0]);
            } catch (Exception e) {
                Log.e(TAG, "Error loading mask icon", e);
            }
        }
        Path path = new Path();
        path.moveTo(50.0f, 0.0f);
        path.addArc(0.0f, 0.0f, 100.0f, 100.0f, -90.0f, 360.0f);
        return path;
    }

    public a getAllAppsBackground(Context context) {
        return new a(context);
    }

    @UiThread
    public Drawable getBadgeForUser(UserHandle userHandle, Context context) {
        if (this.mMyUser.equals(userHandle)) {
            return null;
        }
        Bitmap userBadge = getUserBadge(userHandle, context);
        n nVar = new n(userBadge);
        nVar.setFilterBitmap(true);
        nVar.setBounds(0, 0, userBadge.getWidth(), userBadge.getHeight());
        return nVar;
    }

    protected synchronized Bitmap getUserBadge(UserHandle userHandle, Context context) {
        Bitmap bitmap = this.mUserBadges.get(userHandle);
        if (bitmap != null) {
            return bitmap;
        }
        Resources resources = context.getApplicationContext().getResources();
        int dimensionPixelSize = resources.getDimensionPixelSize(ba.g.profile_badge_size);
        Bitmap createBitmap = Bitmap.createBitmap(dimensionPixelSize, dimensionPixelSize, Bitmap.Config.ARGB_8888);
        Drawable userBadgedDrawableForDensity = context.getPackageManager().getUserBadgedDrawableForDensity(new BitmapDrawable(resources, createBitmap), userHandle, new Rect(0, 0, dimensionPixelSize, dimensionPixelSize), 0);
        if (userBadgedDrawableForDensity instanceof BitmapDrawable) {
            createBitmap = ((BitmapDrawable) userBadgedDrawableForDensity).getBitmap();
        } else {
            createBitmap.eraseColor(0);
            Canvas canvas = new Canvas(createBitmap);
            userBadgedDrawableForDensity.setBounds(0, 0, dimensionPixelSize, dimensionPixelSize);
            userBadgedDrawableForDensity.draw(canvas);
            canvas.setBitmap(null);
        }
        this.mUserBadges.put(userHandle, createBitmap);
        return createBitmap;
    }
}

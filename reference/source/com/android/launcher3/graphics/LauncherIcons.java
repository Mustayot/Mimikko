package com.android.launcher3.graphics;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.PaintFlagsDrawFilter;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.AdaptiveIconDrawable;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.PaintDrawable;
import android.os.Process;
import android.os.UserHandle;
import android.support.annotation.Nullable;
import android.support.annotation.RequiresApi;
import com.android.launcher3.ab;
import com.android.launcher3.ad;
import com.android.launcher3.ba;
import com.android.launcher3.bf;
import com.android.launcher3.model.l;
import com.android.launcher3.n;
import com.android.launcher3.shortcuts.a;
import com.android.launcher3.shortcuts.e;
import com.android.launcher3.t;
import com.android.launcher3.util.w;

/* loaded from: classes.dex */
public class LauncherIcons {
    private static final Rect sOldBounds = new Rect();
    private static final Canvas sCanvas = new Canvas();

    static {
        sCanvas.setDrawFilter(new PaintFlagsDrawFilter(4, 2));
    }

    public static Bitmap createIconBitmap(Intent.ShortcutIconResource shortcutIconResource, Context context) {
        try {
            Resources resourcesForApplication = context.getPackageManager().getResourcesForApplication(shortcutIconResource.packageName);
            if (resourcesForApplication != null) {
                return createIconBitmap(ad.T(context).kw().c(resourcesForApplication.getDrawableForDensity(resourcesForApplication.getIdentifier(shortcutIconResource.resourceName, null, null), ad.U(context).yR)), context);
            }
        } catch (Exception unused) {
        }
        return null;
    }

    public static Bitmap createIconBitmap(Bitmap bitmap, Context context) {
        int i = ad.U(context).yQ;
        Bitmap d = ad.T(context).kw().d(bitmap);
        return (i == d.getWidth() && i == d.getHeight()) ? d : createIconBitmap(new BitmapDrawable(context.getResources(), d), context);
    }

    public static Bitmap createBadgedIconBitmap(Drawable drawable, UserHandle userHandle, Context context, int i) {
        Bitmap createIconBitmap = createIconBitmap(drawable, context, 1.0f);
        if (bf.Jq && (drawable instanceof AdaptiveIconDrawable)) {
            createIconBitmap = ShadowGenerator.getInstance(context).recreateIcon(createIconBitmap);
        }
        return badgeIconForUser(createIconBitmap, userHandle, context);
    }

    public static Bitmap badgeIconForUser(Bitmap bitmap, UserHandle userHandle, Context context) {
        if (userHandle == null || Process.myUserHandle().equals(userHandle)) {
            return bitmap;
        }
        Drawable userBadgedIcon = context.getPackageManager().getUserBadgedIcon(new FixedSizeBitmapDrawable(bitmap), userHandle);
        if (userBadgedIcon instanceof BitmapDrawable) {
            return ((BitmapDrawable) userBadgedIcon).getBitmap();
        }
        return createIconBitmap(userBadgedIcon, context);
    }

    public static Bitmap createScaledBitmapWithoutShadow(Drawable drawable, Context context, int i) {
        return createIconBitmap(drawable, context, Math.min(1.0f, ShadowGenerator.getScaleForBounds(new RectF())));
    }

    public static Bitmap addShadowToIcon(Bitmap bitmap, Context context) {
        return ShadowGenerator.getInstance(context).recreateIcon(bitmap);
    }

    public static Bitmap badgeWithBitmap(Bitmap bitmap, Bitmap bitmap2, Context context) {
        return badgeWithDrawable(bitmap, new n(bitmap2), context);
    }

    public static Bitmap badgeWithDrawable(Bitmap bitmap, Drawable drawable, Context context) {
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(ba.g.profile_badge_size);
        synchronized (sCanvas) {
            sCanvas.setBitmap(bitmap);
            int width = bitmap.getWidth();
            int i = width - dimensionPixelSize;
            drawable.setBounds(i, i, width, width);
            drawable.draw(sCanvas);
            sCanvas.setBitmap(null);
        }
        return bitmap;
    }

    public static Bitmap createIconBitmap(Drawable drawable, Context context) {
        Bitmap createIconBitmap = createIconBitmap(drawable, context, (bf.Jq && (drawable instanceof AdaptiveIconDrawable)) ? ShadowGenerator.getScaleForBounds(new RectF(0.0f, 0.0f, 0.0f, 0.0f)) : 1.0f);
        return (bf.Jq && (drawable instanceof AdaptiveIconDrawable)) ? ShadowGenerator.getInstance(context).recreateIcon(createIconBitmap) : createIconBitmap;
    }

    public static Bitmap createIconBitmap(Drawable drawable, Context context, float f) {
        BitmapDrawable bitmapDrawable;
        Bitmap bitmap;
        int i;
        int i2;
        Bitmap createBitmap;
        int i3;
        int i4;
        synchronized (sCanvas) {
            int i5 = ad.U(context).yQ;
            if (drawable instanceof PaintDrawable) {
                PaintDrawable paintDrawable = (PaintDrawable) drawable;
                paintDrawable.setIntrinsicWidth(i5);
                paintDrawable.setIntrinsicHeight(i5);
            } else if ((drawable instanceof BitmapDrawable) && (bitmap = (bitmapDrawable = (BitmapDrawable) drawable).getBitmap()) != null && bitmap.getDensity() == 0) {
                bitmapDrawable.setTargetDensity(context.getResources().getDisplayMetrics());
            }
            int intrinsicWidth = drawable.getIntrinsicWidth();
            int intrinsicHeight = drawable.getIntrinsicHeight();
            if (intrinsicWidth > 0 && intrinsicHeight > 0) {
                float f2 = intrinsicWidth / intrinsicHeight;
                if (intrinsicWidth > intrinsicHeight) {
                    i2 = (int) (i5 / f2);
                    i = i5;
                } else if (intrinsicHeight > intrinsicWidth) {
                    i = (int) (i5 * f2);
                    i2 = i5;
                }
                createBitmap = Bitmap.createBitmap(i5, i5, Bitmap.Config.ARGB_8888);
                Canvas canvas = sCanvas;
                canvas.setBitmap(createBitmap);
                i3 = (i5 - i) / 2;
                i4 = (i5 - i2) / 2;
                sOldBounds.set(drawable.getBounds());
                if (!bf.Jq && (drawable instanceof AdaptiveIconDrawable)) {
                    int max = Math.max((int) (i5 * 0.010416667f), Math.min(i3, i4));
                    int max2 = Math.max(i, i2);
                    drawable.setBounds(max, max, max2, max2);
                } else {
                    drawable.setBounds(i3, i4, i + i3, i2 + i4);
                }
                canvas.save();
                canvas.scale(f, f, i5 / 2, i5 / 2);
                drawable.draw(canvas);
                canvas.restore();
                drawable.setBounds(sOldBounds);
                canvas.setBitmap(null);
            }
            i = i5;
            i2 = i;
            createBitmap = Bitmap.createBitmap(i5, i5, Bitmap.Config.ARGB_8888);
            Canvas canvas2 = sCanvas;
            canvas2.setBitmap(createBitmap);
            i3 = (i5 - i) / 2;
            i4 = (i5 - i2) / 2;
            sOldBounds.set(drawable.getBounds());
            if (!bf.Jq) {
            }
            drawable.setBounds(i3, i4, i + i3, i2 + i4);
            canvas2.save();
            canvas2.scale(f, f, i5 / 2, i5 / 2);
            drawable.draw(canvas2);
            canvas2.restore();
            drawable.setBounds(sOldBounds);
            canvas2.setBitmap(null);
        }
        return createBitmap;
    }

    @RequiresApi(api = 26)
    static Drawable wrapToAdaptiveIconDrawable(Context context, Drawable drawable, float f) {
        if (!bf.Jq) {
            return drawable;
        }
        try {
            if (drawable instanceof AdaptiveIconDrawable) {
                return drawable;
            }
            AdaptiveIconDrawable adaptiveIconDrawable = (AdaptiveIconDrawable) context.getDrawable(ba.h.adaptive_icon_drawable_wrapper).mutate();
            FixedScaleDrawable fixedScaleDrawable = (FixedScaleDrawable) adaptiveIconDrawable.getForeground();
            fixedScaleDrawable.setDrawable(drawable);
            fixedScaleDrawable.setScale(f);
            return adaptiveIconDrawable;
        } catch (Exception unused) {
            return drawable;
        }
    }

    public static Bitmap createShortcutIcon(e eVar, Context context) {
        return createShortcutIcon(eVar, context, true);
    }

    public static Bitmap createShortcutIcon(e eVar, Context context, boolean z) {
        return createShortcutIcon(eVar, context, z, null);
    }

    public static Bitmap createShortcutIcon(e eVar, Context context, final Bitmap bitmap) {
        return createShortcutIcon(eVar, context, true, new w<Bitmap>() { // from class: com.android.launcher3.graphics.LauncherIcons.1
            /* JADX WARN: Can't rename method to resolve collision */
            @Override // com.android.launcher3.util.w
            public Bitmap get() {
                return bitmap;
            }
        });
    }

    public static Bitmap createShortcutIcon(e eVar, Context context, boolean z, @Nullable w<Bitmap> wVar) {
        Bitmap bitmap;
        ad T = ad.T(context);
        Drawable a = a.aM(context).a(eVar, T.kA().yR);
        t kw = T.kw();
        if (a != null) {
            bitmap = createScaledBitmapWithoutShadow(kw.c(a), context, 0);
        } else {
            bitmap = wVar != null ? wVar.get() : null;
            if (bitmap == null) {
                bitmap = kw.b(Process.myUserHandle());
            }
        }
        return !z ? bitmap : badgeWithBitmap(addShadowToIcon(bitmap, context), getShortcutInfoBadge(eVar, kw), context);
    }

    public static Bitmap getShortcutInfoBadge(e eVar, t tVar) {
        ComponentName activity = eVar.getActivity();
        if (activity != null) {
            com.android.launcher3.e eVar2 = new com.android.launcher3.e();
            eVar2.yl = eVar.getUserHandle();
            eVar2.componentName = activity;
            eVar2.intent = new Intent("android.intent.action.MAIN").addCategory("android.intent.category.LAUNCHER").setComponent(activity);
            tVar.a((ab) eVar2, false);
            return eVar2.zi;
        }
        l lVar = new l(eVar.getPackage());
        tVar.a(lVar, false);
        return lVar.zi;
    }

    private static class FixedSizeBitmapDrawable extends BitmapDrawable {
        public FixedSizeBitmapDrawable(Bitmap bitmap) {
            super((Resources) null, bitmap);
        }

        @Override // android.graphics.drawable.BitmapDrawable, android.graphics.drawable.Drawable
        public int getIntrinsicHeight() {
            return getBitmap().getWidth();
        }

        @Override // android.graphics.drawable.BitmapDrawable, android.graphics.drawable.Drawable
        public int getIntrinsicWidth() {
            return getBitmap().getWidth();
        }
    }
}

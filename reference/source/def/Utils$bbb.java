/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bbb
 * 原始类名 : Utils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bbb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.NinePatchDrawable;
import android.net.Uri;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.view.View;
import android.widget.ImageView;
import def.R;
import java.io.InputStreamReader;
import java.util.List;

/* compiled from: Utils.java */
/* loaded from: classes3.dex */
public class Utils {
    private static final String TAG = "Utils";

    public static boolean nonNull(Object obj) {
        return obj != null;
    }

    public static String hj(@NonNull String str) {
        return str.replace("\\", "\\\\").replace("\u0000", "\\0").replace("'", "\\'").replace("\"", "\\\"").replace("\n", "\\n").replace("\r", "\\r").replace("\t", "\\t").trim();
    }

    public static boolean z(Uri uri) {
        return uri != null && ("color".equals(uri.getScheme()) || "drawable".equals(uri.getScheme()));
    }

    public static Drawable a(Context context, Uri uri, int i, int i2) {
        int identifier;
        if (uri == null) {
            return null;
        }
        String scheme = uri.getScheme();
        if ("color".equals(scheme)) {
            return r(Color.parseColor(bkm.dbu + uri.getFragment()), i, i2);
        }
        if (!"drawable".equals(scheme) || (identifier = context.getResources().getIdentifier(uri.getLastPathSegment(), "drawable", context.getPackageName())) == 0) {
            return null;
        }
        Drawable drawable = bgo.getDrawable(context, identifier);
        bgl.d(TAG, "drawable name is " + drawable.getClass().getSimpleName());
        return drawable instanceof NinePatchDrawable ? drawable : a(bgo.getDrawable(context, identifier), i, i2);
    }

    public static void a(Context context, Uri uri, ImageView imageView) {
        a(context, uri, imageView, -1);
    }

    public static void a(Context context, Uri uri, final ImageView imageView, final int i) {
        if (uri == null || context == null || imageView == null) {
            return;
        }
        final int dimensionPixelSize = i > 0 ? context.getResources().getDimensionPixelSize(bbe.g.note_bg_radius) : 0;
        if (z(uri)) {
            imageView.setImageDrawable(a(context, uri, dimensionPixelSize, i));
        } else {
            com.bumptech.glide.d.bd(context).f(uri).b((com.bumptech.glide.k<Drawable>) new SimpleTarget<Drawable>() { // from class: def.bbb.1
                @Override // def.qw
                public /* bridge */ /* synthetic */ void a(@NonNull Object obj, @Nullable re reVar) {
                    a((Drawable) obj, (re<? super Drawable>) reVar);
                }

                public void a(@NonNull Drawable drawable, @Nullable re<? super Drawable> reVar) {
                    imageView.setImageDrawable(bbb.a(drawable, dimensionPixelSize, i));
                }
            });
        }
    }

    public static void a(Context context, Uri uri, View view) {
        a(context, uri, view, -1);
    }

    public static void a(Context context, Uri uri, final View view, final int i) {
        if (uri == null || context == null || view == null) {
            return;
        }
        final int dimensionPixelSize = context.getResources().getDimensionPixelSize(bbe.g.note_bg_radius);
        if (z(uri)) {
            view.setBackground(a(context, uri, dimensionPixelSize, i));
        } else {
            com.bumptech.glide.d.bd(context).f(uri).b((com.bumptech.glide.k<Drawable>) new SimpleTarget<Drawable>() { // from class: def.bbb.2
                @Override // def.qw
                public /* bridge */ /* synthetic */ void a(@NonNull Object obj, @Nullable re reVar) {
                    a((Drawable) obj, (re<? super Drawable>) reVar);
                }

                public void a(@NonNull Drawable drawable, @Nullable re<? super Drawable> reVar) {
                    view.setBackground(bbb.a(drawable, dimensionPixelSize, i));
                }
            });
        }
    }

    @NonNull
    private static Drawable r(int i, int i2, int i3) {
        return new com.mimikko.mimikkoui.note.widgets.a(x(new ColorDrawable(i)), i2, i3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    @NonNull
    public static Drawable a(Drawable drawable, int i, int i2) {
        return new com.mimikko.mimikkoui.note.widgets.a(x(drawable), i, i2);
    }

    @NonNull
    private static Bitmap x(Drawable drawable) {
        Bitmap createBitmap;
        if (drawable instanceof BitmapDrawable) {
            BitmapDrawable bitmapDrawable = (BitmapDrawable) drawable;
            if (bitmapDrawable.getBitmap() != null) {
                return bitmapDrawable.getBitmap();
            }
        }
        if (drawable.getIntrinsicWidth() <= 0 || drawable.getIntrinsicHeight() <= 0) {
            createBitmap = Bitmap.createBitmap(2, 2, drawable.getOpacity() != -1 ? Bitmap.Config.ARGB_8888 : Bitmap.Config.RGB_565);
        } else {
            createBitmap = Bitmap.createBitmap(drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight(), drawable.getOpacity() != -1 ? Bitmap.Config.ARGB_8888 : Bitmap.Config.RGB_565);
        }
        Canvas canvas = new Canvas(createBitmap);
        drawable.setBounds(0, 0, canvas.getWidth(), canvas.getHeight());
        drawable.draw(canvas);
        canvas.setBitmap(null);
        return createBitmap;
    }

    public static int hk(String str) {
        try {
            return Integer.parseInt(str);
        } catch (NumberFormatException e) {
            e.printStackTrace();
            return 0;
        }
    }

    public static List<bau> eY(Context context) {
        return (List) new com.google.gson.e().a(new InputStreamReader(context.getResources().openRawResource(bbe.n.preset_parent_notes)), new TypeToken<List<bau>>() { // from class: def.bbb.3
        }.fb());
    }

    public static bau e(Context context, long j) {
        for (bau bauVar : eY(context)) {
            if (bauVar.id == j) {
                return bauVar;
            }
        }
        return null;
    }
}

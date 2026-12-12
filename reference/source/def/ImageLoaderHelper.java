/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bid
 * 原始类名 : ImageLoaderHelper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bid.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.widget.ImageView;
import com.bumptech.glide.load.DecodeFormat;
import def.R;
import java.util.concurrent.ExecutionException;

/* compiled from: ImageLoaderHelper.java */
/* loaded from: classes3.dex */
public class ImageLoaderHelper implements IImageLoader {
    private static int TIME_OUT = 4000;
    private static bid cWF;
    private final String TAG = getClass().getSimpleName();
    private com.bumptech.glide.request.g cWG = new com.bumptech.glide.request.g().cX(TIME_OUT).b(DecodeFormat.PREFER_RGB_565).Av().cS(bic.h.blank_loading).cU(bic.h.blank_nothing);
    private com.bumptech.glide.request.g cWH = new com.bumptech.glide.request.g().cX(TIME_OUT).b(DecodeFormat.PREFER_ARGB_8888).Av().AD().cU(bic.h.blank_nothing);
    private com.bumptech.glide.request.g cWI = new com.bumptech.glide.request.g().b(com.bumptech.glide.load.engine.h.azJ).bn(true);

    private bid() {
    }

    public static bid auF() {
        if (cWF == null) {
            synchronized (bid.class) {
                if (cWF == null) {
                    cWF = new ImageLoaderHelper();
                }
            }
        }
        return cWF;
    }

    @Override // def.bie
    public void a(Context context, String str, ImageView imageView) {
        com.bumptech.glide.d.bd(context).aO(str).b(this.cWG).a(imageView);
    }

    @Override // def.bie
    public void b(Context context, String str, ImageView imageView) {
        com.bumptech.glide.d.bd(context).aO(str).b(new com.bumptech.glide.request.g().cX(TIME_OUT)).a(imageView);
    }

    @Override // def.bie
    public void c(Context context, String str, ImageView imageView) {
        com.bumptech.glide.d.bd(context).aO(str).b(this.cWH).a(imageView);
    }

    @Override // def.bie
    public void a(Context context, String str, ImageView imageView, int i, int i2) {
        com.bumptech.glide.d.bd(context).aO(str).b(new com.bumptech.glide.request.g().cX(TIME_OUT).b(DecodeFormat.PREFER_RGB_565).Av().AD().cS(bic.h.blank_loading).cU(bic.h.blank_nothing).au(i, i2)).a(imageView);
    }

    @Override // def.bie
    public void b(Context context, String str, ImageView imageView, int i, int i2) {
        com.bumptech.glide.d.bd(context).aO(str).b(new com.bumptech.glide.request.g().cX(TIME_OUT).b(DecodeFormat.PREFER_RGB_565).AD().au(i, i2)).a(imageView);
    }

    @Override // def.bie
    public void d(Context context, String str, ImageView imageView) {
        com.bumptech.glide.d.bd(context).aO(str).b(new com.bumptech.glide.request.g().cX(TIME_OUT).a(new GrayscaleTransformation())).a(imageView);
    }

    @Override // def.bie
    public void a(Context context, String str, ImageView imageView, int i) {
        com.bumptech.glide.d.bd(context).aO(str).b(new com.bumptech.glide.request.g().cX(TIME_OUT).b(DecodeFormat.PREFER_RGB_565).Av().AD().cS(bic.h.blank_loading).cU(bic.h.blank_nothing).b(new com.bumptech.glide.load.resource.bitmap.v(i))).a(imageView);
    }

    @Override // def.bie
    public void c(Context context, String str, ImageView imageView, int i, int i2) {
        com.bumptech.glide.d.bd(context).aO(str).b(new com.bumptech.glide.request.g().cX(TIME_OUT).b(DecodeFormat.PREFER_RGB_565).AD().AB().cS(i).cU(i2)).a(imageView);
    }

    @Override // def.bie
    public Drawable ae(Context context, String str) {
        com.bumptech.glide.request.g AB = new com.bumptech.glide.request.g().cX(TIME_OUT).b(DecodeFormat.PREFER_RGB_565).AD().AB();
        try {
            return com.bumptech.glide.d.bd(context).wf().aO(str).b(AB).b(AB).vV().get();
        } catch (InterruptedException e) {
            e.printStackTrace();
            return null;
        } catch (ExecutionException e2) {
            e2.printStackTrace();
            return null;
        }
    }

    @Override // def.bie
    public void gw(Context context) {
        com.bumptech.glide.d.aZ(context).vL();
    }

    @Override // def.bie
    public void gx(Context context) {
        com.bumptech.glide.d.bd(context).wb();
    }

    @Override // def.bie
    public Bitmap af(Context context, String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        try {
            return com.bumptech.glide.d.bd(context).wd().aO(str).b(this.cWI).vV().get();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    @Override // def.bie
    public void gy(Context context) {
        com.bumptech.glide.d.bd(context).vY();
    }
}

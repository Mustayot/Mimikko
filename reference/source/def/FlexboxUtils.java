/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bmj
 * 原始类名 : FlexboxUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bmj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.support.v4.view.ViewCompat;
import android.view.View;
import android.widget.TextView;
import com.google.android.flexbox.FlexboxLayout;
import def.R;
import java.util.List;

/* compiled from: FlexboxUtils.java */
/* loaded from: classes3.dex */
public class FlexboxUtils {
    public static void a(Context context, List<String> list, FlexboxLayout flexboxLayout, int i) {
        int size = list.size();
        for (int i2 = 0; i2 < size; i2++) {
            flexboxLayout.addView(l(context, list.get(i2), i));
        }
    }

    public static View l(final Context context, final String str, int i) {
        TextView textView = (TextView) View.inflate(context, bmh.l.item_wallpaper_flow, null).findViewById(bmh.i.flowitem);
        textView.setGravity(17);
        textView.setText(str);
        textView.setTextSize(12.0f);
        textView.setOnClickListener(new View.OnClickListener() { // from class: def.-$$Lambda$bmj$Ojnnm_FGLADOU6j24j0vUumAXo4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                bmj.a(str, context, view);
            }
        });
        textView.setTextColor(i);
        Drawable background = textView.getBackground();
        if (background instanceof GradientDrawable) {
            background.setColorFilter(i, PorterDuff.Mode.SRC_ATOP);
        }
        int V = V(context, 4);
        int V2 = V(context, 8);
        ViewCompat.setPaddingRelative(textView, V2, V, V2, V);
        FlexboxLayout.LayoutParams layoutParams = new FlexboxLayout.LayoutParams(-2, -2);
        int V3 = V(context, 6);
        layoutParams.setMargins(V3, V(context, 16), V3, 0);
        textView.setLayoutParams(layoutParams);
        return textView;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(String str, Context context, View view) {
        atr.XL().eA("/wallpaper/searchresult").Q("keyword", str).cn(context);
        bmo.au(context, str);
    }

    private static int V(Context context, int i) {
        return i < 0 ? i : Math.round(i * context.getResources().getDisplayMetrics().density);
    }
}

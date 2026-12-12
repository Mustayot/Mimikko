/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bho
 * 原始类名 : TextExtUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bho.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.ColorInt;
import android.support.annotation.NonNull;
import android.text.SpannableStringBuilder;
import android.text.style.ForegroundColorSpan;

/* compiled from: TextExtUtils.java */
/* loaded from: classes3.dex */
public class TextExtUtils {
    private static final String TAG = "TextExtUtils";
    public static final char cTF = '#';
    public static final char cTG = '&';

    /* compiled from: TextExtUtils.java */
    public interface R {
        Object createSpan(CharSequence charSequence);
    }

    public static SpannableStringBuilder B(@NonNull String str, @ColorInt final int i) {
        return a(str, new R() { // from class: def.-$$Lambda$bho$1v8blq95gqM_s3v69gKSdrI5C-g
            @Override // def.bho.a
            public final Object createSpan(CharSequence charSequence) {
                Object b;
                b = bho.b(i, charSequence);
                return b;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ Object b(@ColorInt int i, CharSequence charSequence) {
        return new ForegroundColorSpan(i);
    }

    public static SpannableStringBuilder a(@NonNull String str, @NonNull a aVar) {
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        char[] charArray = str.toCharArray();
        int length = charArray.length;
        int i = 0;
        StringBuilder sb = null;
        char c = 0;
        while (i < length) {
            char c2 = charArray[i];
            if (c2 != '#' || c == '&') {
                if (sb != null) {
                    sb.append(c2);
                } else {
                    spannableStringBuilder.append(c2);
                }
            } else if (sb == null) {
                sb = new StringBuilder();
            } else {
                int length2 = spannableStringBuilder.length();
                spannableStringBuilder.append((CharSequence) sb);
                spannableStringBuilder.setSpan(aVar.createSpan(sb.toString()), length2, spannableStringBuilder.length(), 17);
                sb = null;
            }
            i++;
            c = c2;
        }
        if (sb != null) {
            bgl.d(TAG, "parseHotText: lost sb = " + ((Object) sb));
            spannableStringBuilder.append((CharSequence) sb);
        }
        return spannableStringBuilder;
    }
}

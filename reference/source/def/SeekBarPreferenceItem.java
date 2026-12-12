/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.biv
 * 原始类名 : SeekBarPreferenceItem
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/biv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.support.annotation.NonNull;
import android.text.TextUtils;
import android.widget.SeekBar;
import android.widget.TextView;
import def.R;

/* compiled from: SeekBarPreferenceItem.java */
/* loaded from: classes3.dex */
public class SeekBarPreferenceItem extends PreferenceItem {
    private int cXo;
    private int cXp;
    private a cXq;
    private int mProgress;

    /* compiled from: SeekBarPreferenceItem.java */
    public interface R {
        void a(@NonNull biv bivVar);
    }

    public biv(int i, int i2, int i3, a aVar) {
        this.mProgress = i;
        this.cXp = i3;
        this.cXo = i2;
        this.cXq = aVar;
    }

    @Override // def.bit
    public void a(final biu biuVar) {
        super.a(biuVar);
        SeekBar seekBar = (SeekBar) biuVar.getView(bic.i.seek_bar);
        if (this.cXf != 0) {
            b(seekBar, this.cXf);
        }
        r(biuVar.cXm);
        seekBar.setMax(this.cXp - this.cXo);
        seekBar.setProgress(this.mProgress - this.cXo);
        seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: def.biv.1
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar2) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar2) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar2, int i, boolean z) {
                biv.this.mProgress = i + biv.this.cXo;
                if (biv.this.cXq != null) {
                    biv.this.cXq.a(biv.this);
                }
                biv.this.r(biuVar.cXm);
            }
        });
    }

    public int getProgress() {
        return this.mProgress;
    }

    public void r(TextView textView) {
        textView.setText(TextUtils.isEmpty(this.summary) ? String.valueOf(this.mProgress) : this.summary);
    }

    private void b(SeekBar seekBar, int i) {
        seekBar.getProgressDrawable().setColorFilter(new PorterDuffColorFilter(i, PorterDuff.Mode.SRC_IN));
        seekBar.getThumb().setColorFilter(new PorterDuffColorFilter(i, PorterDuff.Mode.SRC_IN));
    }
}

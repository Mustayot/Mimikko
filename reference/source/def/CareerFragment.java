/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.awk
 * 原始类名 : CareerFragment
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/awk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.IdRes;
import android.util.SparseArray;
import android.view.View;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import com.mimikko.common.config.enums.Career;
import com.mimikko.mimikkoui.feature_launcher_init.activity.GuideActivity;
import def.R;
import DoubleSupplier.reactivex.functions.Consumer;

/* compiled from: CareerFragment.java */
/* loaded from: classes3.dex */
public class CareerFragment extends BaseFragment {
    awr bYt;
    RadioGroup bYz;
    private final int bYw = 2;
    private SparseArray<Career> bYA = new SparseArray<>();

    @Override // def.awi
    protected int adg() {
        return awf.l.fragment_new_career;
    }

    @Override // def.awi
    protected void aV(View view) {
        super.aV(view);
        this.bYt = ((GuideActivity) getActivity()).adc();
        this.bYz = (RadioGroup) view.findViewById(awf.i.rg_group_career);
    }

    @Override // def.awi
    protected void aW(View view) {
        super.aW(view);
        adj();
        ZR();
    }

    private void ZR() {
        this.bYz.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() { // from class: def.-$$Lambda$awk$pIqu9AXSeNs6xUwaAVzcN7KbIVM
            @Override // android.widget.RadioGroup.OnCheckedChangeListener
            public final void onCheckedChanged(RadioGroup radioGroup, int i) {
                awk.this.a(radioGroup, i);
            }
        });
        kg(awf.i.btn_career_back).subscribe(new Consumer() { // from class: def.-$$Lambda$awk$dZqvXxRPE0y9IJnGwLydi-p1NPc
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                awk.this.as(obj);
            }
        });
        kg(awf.i.btn_career_next).subscribe(new Consumer() { // from class: def.-$$Lambda$awk$F06RypwXu0WH83obdzF5V_XaBFM
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                awk.this.au(obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(RadioGroup radioGroup, int i) {
        kh(i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void as(Object obj) throws Exception {
        this.bYt.setCurrentItem(1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void au(Object obj) throws Exception {
        this.bYt.setCurrentItem(3);
    }

    @Override // android.support.v4.app.Fragment
    public void setUserVisibleHint(boolean z) {
        super.setUserVisibleHint(z);
        if (z) {
            this.bYt.ki(2);
        }
    }

    private void adj() {
        for (int i = 0; i < this.bYz.getChildCount(); i++) {
            this.bYA.put(((RadioButton) this.bYz.getChildAt(i)).getId(), Career.values()[i]);
        }
    }

    private void kh(@IdRes int i) {
        for (int i2 = 0; i2 < this.bYz.getChildCount(); i2++) {
            RadioButton radioButton = (RadioButton) this.bYz.getChildAt(i2);
            if (radioButton.getId() == i) {
                this.bYt.a(this.bYA.get(radioButton.getId()));
                return;
            }
        }
    }
}

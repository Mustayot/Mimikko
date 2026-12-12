/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.awo
 * 原始类名 : LauncherNameFragment
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/awo.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.text.TextUtils;
import android.view.View;
import android.widget.EditText;
import com.mimikko.mimikkoui.feature_launcher_init.activity.GuideActivity;
import def.R;
import DoubleSupplier.reactivex.functions.Consumer;

/* compiled from: LauncherNameFragment.java */
/* loaded from: classes3.dex */
public class LauncherNameFragment extends BaseFragment {
    EditText bYF;
    awr bYt;
    private final int bYw = 4;

    @Override // def.awi
    protected int adg() {
        return awf.l.fragment_new_launcher_name;
    }

    @Override // def.awi
    protected void aV(View view) {
        super.aV(view);
        this.bYt = ((GuideActivity) getActivity()).adc();
        this.bYF = (EditText) view.findViewById(awf.i.et_launcher_name);
    }

    @Override // def.awi
    protected void aW(View view) {
        super.aW(view);
        kg(awf.i.btn_name_back).subscribe(new Consumer() { // from class: def.-$$Lambda$awo$sBCbMhA6eIO7OWk8hi3O30NanMQ
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                awo.this.aw(obj);
            }
        });
        kg(awf.i.btn_name_next).subscribe(new Consumer() { // from class: def.-$$Lambda$awo$wd5f7RruNkJNHor1-GAyOKNIXBQ
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                awo.this.av(obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aw(Object obj) throws Exception {
        this.bYt.setCurrentItem(3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void av(Object obj) throws Exception {
        String trim = this.bYF.getText().toString().trim();
        if (TextUtils.isEmpty(trim)) {
            this.bYt.adt().fB(getString(awf.m.msg_luancher_name));
        } else {
            this.bYt.fC(trim);
            this.bYt.setCurrentItem(5);
        }
    }

    @Override // android.support.v4.app.Fragment
    public void setUserVisibleHint(boolean z) {
        super.setUserVisibleHint(z);
        if (z) {
            this.bYt.ki(4);
            this.bYF.setText(this.bYt.adw());
            this.bYF.setSelection(this.bYF.getText().toString().trim().length());
        }
    }
}

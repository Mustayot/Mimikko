/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.axc
 * 原始类名 : SimpleDialog
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/axc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Dialog;
import android.content.Context;
import android.support.annotation.NonNull;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Button;
import com.mimikko.mimikkoui.feature_launcher_settings.b;

/* compiled from: SimpleDialog.java */
/* loaded from: classes3.dex */
public class SimpleDialog extends Dialog implements View.OnClickListener {
    public static final String ccl = "btn_dialog_confirm";
    public static final String ccm = "btn_dialog_cancel";
    public static final String ccn = "btn_dialog_other";
    private View cco;
    private View ccp;
    private int ccq;
    private float ccr;
    private b ccs;
    private Button cct;
    private Button ccu;
    private boolean ccv;
    private float ccw;
    private Context context;

    /* compiled from: SimpleDialog.java */
    public interface ArchTaskExecutor {
        void onItemClick(View view, Dialog dialog);
    }

    public axc(@NonNull Context context) {
        this(context, b.n.DialogSimple);
    }

    public axc(@NonNull Context context, int i) {
        this(context, i, null);
    }

    public axc(@NonNull Context context, int i, a aVar) {
        super(context, i);
        this.ccw = 0.0f;
        setContentView(aVar.cco);
        a(aVar);
        aeZ();
        afa();
    }

    private void a(a aVar) {
        this.context = aVar.context;
        this.cco = aVar.cco;
        this.ccq = aVar.ccq;
        this.ccr = aVar.ccr;
        this.ccs = aVar.ccs;
        this.ccv = aVar.ccv;
        this.ccw = aVar.ccw;
    }

    private void aeZ() {
        setCanceledOnTouchOutside(this.ccv);
        this.cct = (Button) this.cco.findViewWithTag(ccl);
        this.ccu = (Button) this.cco.findViewWithTag(ccm);
        this.ccp = this.cco.findViewWithTag(ccn);
        if (this.cct != null) {
            this.cct.setOnClickListener(this);
        }
        if (this.ccu != null) {
            this.ccu.setOnClickListener(this);
        }
        if (this.ccp != null) {
            this.ccp.setOnClickListener(this);
        }
    }

    private void afa() {
        int gl = (int) (bhk.gl(this.context) * this.ccr);
        Window window = getWindow();
        WindowManager.LayoutParams attributes = window.getAttributes();
        attributes.gravity = this.ccq;
        attributes.width = gl;
        attributes.height = this.ccw != 0.0f ? (int) (gl * this.ccw) : -2;
        window.setAttributes(attributes);
    }

    public axc a(b bVar) {
        this.ccs = bVar;
        return this;
    }

    public axc b(b bVar) {
        this.ccs = bVar;
        return this;
    }

    public axc c(b bVar) {
        this.ccs = bVar;
        return this;
    }

    @Override // android.app.Dialog
    public void show() {
        if (isShowing()) {
            return;
        }
        super.show();
    }

    @Override // android.app.Dialog, android.content.DialogInterface
    public void dismiss() {
        if (isShowing()) {
            super.dismiss();
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        String str = (String) view.getTag();
        if (this.ccs != null) {
            this.ccs.onItemClick(view, this);
        }
        if (str.equals(ccm)) {
            dismiss();
        }
    }

    /* compiled from: SimpleDialog.java */
    public static class R {
        private LayoutInflater bUh;
        private View cco;
        private b ccs;
        private Context context;
        private int ccq = 17;
        private float ccr = 0.8f;
        private boolean ccv = true;
        private float ccw = 0.0f;

        public a(Context context) {
            this.context = context;
            this.bUh = LayoutInflater.from(context);
        }

        public a bd(View view) {
            this.cco = view;
            return this;
        }

        public a kv(int i) {
            this.cco = this.bUh.inflate(i, (ViewGroup) null, false);
            return this;
        }

        public a kw(int i) {
            this.ccq = i;
            return this;
        }

        public a aX(float f) {
            this.ccw = f;
            return this;
        }

        public a aY(float f) {
            this.ccr = f;
            return this;
        }

        public a d(b bVar) {
            this.ccs = bVar;
            return this;
        }

        public a e(b bVar) {
            this.ccs = bVar;
            return this;
        }

        public a f(b bVar) {
            this.ccs = bVar;
            return this;
        }

        public a df(boolean z) {
            this.ccv = z;
            return this;
        }

        public axc afb() {
            return new SimpleDialog(this.context, b.n.DialogSimple, this);
        }
    }
}

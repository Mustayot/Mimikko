/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ayl
 * 原始类名 : LeftDrawerManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ayl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.graphics.Rect;
import android.os.Build;
import android.support.annotation.NonNull;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import com.mimikko.mimikkoui.launcher3.views.DrawerLayout;
import com.mimikko.mimikkoui.launcher_info_assistent.providers.ILeftDrawerService;

/* compiled from: LeftDrawerManager.java */
/* loaded from: classes3.dex */
public class LeftDrawerManager extends BaseGestureManager {
    private static final String TAG = "LeftDrawerManager";
    private static final boolean cop;
    private final ILeftDrawerService coq;
    private com.mimikko.mimikkoui.launcher_info_assistent.providers.d cor;
    private DrawerLayout cos;
    private int mLastX;
    private int mLastY;
    private int mTouchSlop;

    @Override // def.ayn
    public boolean akq() {
        return false;
    }

    static {
        cop = Build.VERSION.SDK_INT >= 21;
    }

    private ayl(@NonNull Context context) {
        this.coq = cop ? (ILeftDrawerService) bhj.ac(ILeftDrawerService.class) : null;
        if (bgp.cST) {
            bjm.d(TAG, "LeftDrawerManager...=" + this.coq);
        }
        this.mTouchSlop = ViewConfiguration.get(context.getApplicationContext()).getScaledTouchSlop();
    }

    public static ayl ei(@NonNull Context context) {
        return new LeftDrawerManager(context);
    }

    @Override // def.ayn
    public View i(@NonNull ViewGroup viewGroup) {
        if (this.coq == null) {
            return null;
        }
        this.cos = (DrawerLayout) viewGroup;
        if (this.cor != null) {
            this.cos.removeView(this.cor.getView());
        }
        this.cor = this.coq != null ? this.coq.a(this.cos.getContext(), this.cos) : null;
        if (this.cor != null) {
            return this.cor.getView();
        }
        return null;
    }

    @Override // def.ayn
    public View akp() {
        if (this.cor != null) {
            return this.cor.getView();
        }
        return null;
    }

    @Override // def.ayn
    public boolean z(MotionEvent motionEvent) {
        int action = motionEvent.getAction();
        if (action == 0) {
            this.mLastX = (int) motionEvent.getX();
            this.mLastY = (int) motionEvent.getY();
            return false;
        }
        if (action != 2) {
            return false;
        }
        float abs = Math.abs(((int) motionEvent.getX()) - this.mLastX);
        float abs2 = Math.abs(motionEvent.getY() - this.mLastY);
        return abs2 > ((float) this.mTouchSlop) && abs2 > abs;
    }

    @Override // def.ayn
    public boolean isShowing() {
        if (this.cog.size() <= 0) {
            return false;
        }
        return this.cos.isDrawerOpen(ayj.ls(this.cog.get(0).intValue()));
    }

    @Override // def.ayk, def.ayn
    public void onResume() {
        if (this.cor != null) {
            this.cor.onResume();
        }
    }

    @Override // def.ayk, def.ayn
    public void show(int i) {
        super.show(i);
    }

    @Override // def.ayk, def.ayn
    public void aZ(float f) {
        if (this.cor != null) {
            this.cor.aZ(f);
        }
    }

    @Override // def.ayn
    public void agG() {
        if (!isShowing() || this.cor == null) {
            return;
        }
        this.cor.agG();
    }

    @Override // def.ayn
    public void ly(int i) {
        if (this.cog.size() <= 0) {
            return;
        }
        this.cos.closeDrawer(ayj.ls(this.cog.get(0).intValue()));
    }

    @Override // def.ayn
    public void n(int i, boolean z) {
        if (this.cog.size() <= 0) {
            return;
        }
        this.cos.closeDrawer(ayj.ls(this.cog.get(0).intValue()), z);
    }

    @Override // def.ayn
    public void onHidden() {
        if (this.cor != null) {
            this.cor.onHide();
        }
    }

    @Override // def.ayk, def.ayn
    public boolean kR() {
        if (this.cor != null) {
            return this.cor.kR();
        }
        return super.kR();
    }

    @Override // def.ayk, def.ayn
    public void i(Rect rect) {
        View view = this.cor != null ? this.cor.getView() : null;
        if (view == null) {
            return;
        }
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
        marginLayoutParams.topMargin = rect.top;
        marginLayoutParams.bottomMargin = rect.bottom;
    }
}

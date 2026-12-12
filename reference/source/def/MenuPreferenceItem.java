/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.biq
 * 原始类名 : MenuPreferenceItem
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/biq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.MenuRes;
import android.support.annotation.NonNull;
import android.util.SparseArray;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.widget.PopupMenu;
import android.widget.TextView;
import def.R;
import java.lang.ref.WeakReference;

/* compiled from: MenuPreferenceItem.java */
/* loaded from: classes3.dex */
public class MenuPreferenceItem extends PreferenceItem implements PopupMenu.OnMenuItemClickListener {
    private static final String TAG = "MenuPreferenceItem";

    @MenuRes
    public int cWL;
    protected SparseArray<String> cWM;
    protected a cWN;
    protected PopupMenu cWO;
    private WeakReference<View> cWP;
    protected int value;

    /* compiled from: MenuPreferenceItem.java */
    public interface R {
        boolean a(biq biqVar, int i);
    }

    public biq() {
        this.cWW = bic.l.preference_item_menu;
        this.cXk = bic.i.widget_menu;
    }

    public void l(@NonNull String[] strArr) {
        this.cWM = new SparseArray<>(strArr.length);
        for (int i = 0; i < strArr.length; i++) {
            this.cWM.put(i, strArr[i]);
        }
    }

    public void c(@NonNull SparseArray<String> sparseArray) {
        this.cWM = sparseArray;
    }

    public void a(a aVar) {
        this.cWN = aVar;
    }

    public void setValue(int i) {
        this.value = i;
    }

    public int getValue() {
        return this.value;
    }

    @Override // def.bit
    public void a(biu biuVar) {
        super.a(biuVar);
        TextView textView = (TextView) biuVar.getView(this.cXk);
        if (this.cWP == null || this.cWP.get() != textView) {
            this.cWP = new WeakReference<>(textView);
        }
        if (this.cWM == null || this.cWM.indexOfKey(this.value) < 0) {
            return;
        }
        textView.setText(this.cWM.get(this.value));
    }

    @Override // def.bit
    public boolean auI() {
        if (this.cWP == null || this.cWP.get() == null || this.cWM == null) {
            return false;
        }
        View view = this.cWP.get();
        this.cWO = new PopupMenu(view.getContext(), view);
        Menu menu = this.cWO.getMenu();
        for (int i = 0; i < this.cWM.size(); i++) {
            menu.add(0, this.cWM.keyAt(i), i, this.cWM.valueAt(i));
        }
        this.cWO.setOnMenuItemClickListener(this);
        this.cWO.show();
        return true;
    }

    @Override // android.widget.PopupMenu.OnMenuItemClickListener
    public boolean onMenuItemClick(MenuItem menuItem) {
        int order = menuItem.getOrder();
        if (order < 0 || order >= this.cWM.size()) {
            return true;
        }
        int keyAt = this.cWM.keyAt(order);
        if (this.cWN == null || !this.cWN.a(this, keyAt)) {
            return true;
        }
        this.value = keyAt;
        return true;
    }
}

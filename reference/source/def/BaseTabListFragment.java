/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bfx
 * 原始类名 : BaseTabListFragment
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/bfx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.Bundle;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.app.Fragment;
import android.support.v4.app.FragmentManager;
import android.support.v4.app.FragmentPagerAdapter;
import android.support.v4.view.PagerAdapter;
import android.support.v4.view.ViewPager;
import android.view.View;
import def.BaseTabListFragment.b;
import java.util.List;

/* compiled from: BaseTabListFragment.java */
/* loaded from: classes.dex */
public abstract class BaseTabListFragment<T extends ArchTaskExecutor> extends BasePageFragment {
    protected ViewPager bYc;
    protected List<T> cRZ;

    /* compiled from: BaseTabListFragment.java */
    /* loaded from: classes3.dex */
    public static class ArchTaskExecutor {
        public String title;
    }

    protected abstract Fragment a(T t);

    @Override // def.bfw
    public void ahz() {
    }

    public abstract int amT();

    public abstract List<T> amU();

    @Override // def.bfw
    protected void a(@NonNull View view, @Nullable Bundle bundle) {
        super.a(view, bundle);
        this.bYc = (ViewPager) view.findViewById(amT());
        PagerAdapter atJ = atJ();
        this.cRZ = amU();
        this.bYc.setAdapter(atJ);
    }

    protected PagerAdapter atJ() {
        return new R(getChildFragmentManager());
    }

    @Override // def.bfw
    public boolean atH() {
        return eH(false);
    }

    /* compiled from: BaseTabListFragment.java */
    /* loaded from: classes3.dex */
    public class R extends FragmentPagerAdapter {
        public a(FragmentManager fragmentManager) {
            super(fragmentManager);
        }

        @Override // android.support.v4.app.FragmentPagerAdapter
        public Fragment getItem(int i) {
            return bfx.this.a(bfx.this.cRZ.get(i));
        }

        @Override // android.support.v4.view.PagerAdapter
        @Nullable
        public CharSequence getPageTitle(int i) {
            if (bfx.this.cRZ != null) {
                return bfx.this.cRZ.get(i).title;
            }
            return null;
        }

        @Override // android.support.v4.view.PagerAdapter
        public int getCount() {
            if (bfx.this.cRZ != null) {
                return bfx.this.cRZ.size();
            }
            return 0;
        }
    }
}

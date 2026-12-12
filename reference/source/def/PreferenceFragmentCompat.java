/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bis
 * 原始类名 : PreferenceFragmentCompat
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bis.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.support.annotation.LayoutRes;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.app.Fragment;
import android.support.v4.content.ContextCompat;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.support.v7.widget.SimpleItemAnimator;
import android.text.TextUtils;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import def.R;
import def.PreferenceAdapter;
import java.util.ArrayList;
import java.util.List;

/* compiled from: PreferenceFragmentCompat.java */
/* loaded from: classes3.dex */
public abstract class PreferenceFragmentCompat extends Fragment implements PreferenceAdapter.b {
    private static final String TAG = "PreferenceFragment";
    private View cWU;
    private List<bit> cWX;
    public RecyclerView cWY;
    private bir cWZ;
    private boolean cXa = true;
    private boolean cXb = true;
    private int cvG;
    protected Context mContext;
    private View mHeaderView;

    public boolean a(@NonNull View view, @NonNull bit bitVar, int i) {
        return false;
    }

    protected abstract void abU();

    protected void afc() {
    }

    @Override // android.support.v4.app.Fragment
    public void onAttach(Context context) {
        super.onAttach(context);
        this.mContext = context;
    }

    public Context auM() {
        return this.mContext;
    }

    @LayoutRes
    protected int getLayoutId() {
        return bic.l.preference_list_fragment;
    }

    @Override // android.support.v4.app.Fragment
    @Nullable
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        return layoutInflater.inflate(getLayoutId(), viewGroup, false);
    }

    @Override // android.support.v4.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        super.onViewCreated(view, bundle);
        this.cWY = (RecyclerView) view.findViewById(bic.i.list);
        this.cWY.setLayoutManager(new LinearLayoutManager(view.getContext()));
        h(this.cWY);
        if (this.cWY.getItemAnimator() instanceof SimpleItemAnimator) {
            ((SimpleItemAnimator) this.cWY.getItemAnimator()).setSupportsChangeAnimations(false);
        }
        this.cWZ = auP();
        this.cWZ.a(this);
        this.cWY.setAdapter(this.cWZ);
        afM();
        if (this.mHeaderView != null) {
            this.cWZ.ce(this.mHeaderView);
            this.mHeaderView = null;
        }
        if (this.cWU != null) {
            this.cWZ.cf(this.cWU);
            this.cWU = null;
        }
    }

    protected void h(ViewGroup viewGroup) {
        afc();
    }

    protected final void b(@NonNull bit bitVar) {
        if (this.cWX != null) {
            this.cWX.add(bitVar);
        }
    }

    void auN() {
        if (this.cWX == null) {
            return;
        }
        for (bit bitVar : this.cWX) {
            bitVar.eN(this.cXb);
            bitVar.setTintColor(bja.auY().getSkinThemeColor());
        }
    }

    private void auO() {
        abU();
        auN();
    }

    protected bir auP() {
        if (this.cWX == null) {
            this.cWX = new ArrayList();
        }
        auO();
        return new PreferenceAdapter(getActivity(), this.cWX);
    }

    public void auQ() {
        if (this.cWX != null) {
            this.cWX.clear();
        }
    }

    protected void notifyDataSetChanged() {
        if (this.cWZ != null) {
            this.cWZ.notifyDataSetChanged();
        }
    }

    protected void notifyItemChanged(int i) {
        if (this.cWZ != null) {
            if (this.cWZ.auL()) {
                i++;
            }
            this.cWZ.notifyItemChanged(i);
        }
    }

    protected void s(@Nullable CharSequence charSequence) {
        if (this.cWX != null) {
            for (int i = 0; i < this.cWX.size(); i++) {
                if (TextUtils.equals(charSequence, this.cWX.get(i).title)) {
                    notifyItemChanged(i);
                    return;
                }
            }
        }
    }

    protected void a(@NonNull bit... bitVarArr) {
        for (bit bitVar : bitVarArr) {
            c(bitVar);
        }
    }

    protected void c(@Nullable bit bitVar) {
        int indexOf;
        if (this.cWX == null || (indexOf = this.cWX.indexOf(bitVar)) < 0) {
            return;
        }
        notifyItemChanged(indexOf);
    }

    @Override // def.bir.b
    public void onItemClick(View view, int i) {
        bit og = this.cWZ.og(i);
        if (og == null) {
            Log.e(TAG, "onItemClick error position=" + i);
            return;
        }
        if (!og.isEnable() || og.auI() || a(view, og, i) || og.intent == null || !TextUtils.isEmpty(og.cXe)) {
            return;
        }
        a(og.intent, null);
    }

    private void a(Intent intent, Bundle bundle) {
        try {
            if (bundle != null) {
                startActivity(intent, bundle);
            } else {
                startActivity(intent);
            }
        } catch (Exception unused) {
            Log.e(TAG, "startActivitySafe error intent=" + intent);
        }
    }

    public void setThemeColor(int i) {
        if (this.cvG != i) {
            this.cvG = i;
            auN();
        }
    }

    public void eN(boolean z) {
        if (this.cXb != z) {
            this.cXb = z;
            auN();
        }
    }

    public void eO(boolean z) {
        this.cXa = z;
    }

    private void afM() {
        this.cWY.addItemDecoration(new HeaderSpaceDecoration(getResources().getDimensionPixelOffset(bic.g.preference_header_item_space)));
        if (this.cXa) {
            bin binVar = new DividerDecoration();
            binVar.setDivider(ContextCompat.getDrawable(getActivity(), bic.h.preference_divider));
            this.cWY.addItemDecoration(binVar);
        }
    }

    protected final void ce(View view) {
        if (this.cWZ != null) {
            this.cWZ.ce(view);
        } else {
            this.mHeaderView = view;
        }
    }

    public final void cf(View view) {
        if (this.cWZ != null) {
            this.cWZ.cf(view);
        } else {
            this.cWU = view;
        }
    }

    @NonNull
    protected final List<bit> auR() {
        if (this.cWX != null) {
            return new ArrayList(this.cWX);
        }
        return new ArrayList();
    }
}

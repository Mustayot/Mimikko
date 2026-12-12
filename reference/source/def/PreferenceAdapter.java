/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bir
 * 原始类名 : PreferenceAdapter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bir.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v7.widget.RecyclerView;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import def.R;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: PreferenceAdapter.java */
/* loaded from: classes3.dex */
public class PreferenceAdapter extends RecyclerView.Adapter<biu> {
    private static final int cWQ = -2;
    public static final int cWR = -3;
    private View cWU;
    private b cWV;
    private List<bit> chC;
    private View mHeaderView;
    private LayoutInflater mLayoutInflater;
    private a cWT = new R();
    private List<a> cWS = new ArrayList();

    /* compiled from: PreferenceAdapter.java */
    public interface ArchTaskExecutor {
        void onItemClick(View view, int i);
    }

    public bir(Context context, @NonNull List<bit> list) {
        this.mLayoutInflater = LayoutInflater.from(context);
        this.chC = list;
        auJ();
    }

    public void a(b bVar) {
        this.cWV = bVar;
    }

    private a a(bit bitVar, a aVar) {
        if (aVar == null) {
            aVar = new R();
        }
        aVar.resId = bitVar.cXj;
        aVar.cWW = bitVar.cWW;
        aVar.ze = bitVar.ze;
        return aVar;
    }

    private void a(bit bitVar) {
        if (this.cWS.contains(a(bitVar, this.cWT))) {
            return;
        }
        this.cWS.add(new R(this.cWT));
    }

    private void auJ() {
        this.cWS.clear();
        Iterator<bit> it = this.chC.iterator();
        while (it.hasNext()) {
            a(it.next());
        }
    }

    public void auK() {
        auJ();
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public int getItemCount() {
        int i = this.mHeaderView != null ? 1 : 0;
        if (this.cWU != null) {
            i++;
        }
        return this.chC.size() + i;
    }

    public bit og(int i) {
        if (this.mHeaderView != null) {
            i--;
        }
        if (i < 0 || i >= this.chC.size()) {
            return null;
        }
        return this.chC.get(i);
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public int getItemViewType(int i) {
        if (this.mHeaderView != null && i == 0) {
            return -2;
        }
        if (this.cWU != null && i == getItemCount() - 1) {
            return -3;
        }
        this.cWT = a(og(i), this.cWT);
        int indexOf = this.cWS.indexOf(this.cWT);
        if (indexOf != -1) {
            return indexOf;
        }
        int size = this.cWS.size();
        this.cWS.add(new R(this.cWT));
        return size;
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: n, reason: merged with bridge method [inline-methods] */
    public biu onCreateViewHolder(ViewGroup viewGroup, int i) {
        if (i == -2) {
            return new PreferenceViewHolder(this.mHeaderView, -2);
        }
        if (i == -3) {
            return new PreferenceViewHolder(this.cWU, -3);
        }
        a aVar = this.cWS.get(i);
        View inflate = aVar.resId != 0 ? this.mLayoutInflater.inflate(aVar.resId, viewGroup, false) : new View(viewGroup.getContext());
        ViewGroup viewGroup2 = (ViewGroup) inflate.findViewById(bic.i.widget_frame);
        if (viewGroup2 != null) {
            if (aVar.cWW == 0) {
                if (viewGroup2.getChildCount() == 0) {
                    viewGroup2.setVisibility(8);
                }
            } else {
                this.mLayoutInflater.inflate(aVar.cWW, viewGroup2);
            }
        }
        final biu biuVar = new PreferenceViewHolder(inflate);
        inflate.setOnClickListener(new View.OnClickListener() { // from class: def.-$$Lambda$bir$T7KB5ZfpF0ZaiYthJrrucPjUGzA
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                bir.this.a(biuVar, view);
            }
        });
        biuVar.lG(aVar.ze);
        return biuVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(biu biuVar, View view) {
        if (this.cWV != null) {
            this.cWV.onItemClick(biuVar.itemView, biuVar.getLayoutPosition());
        }
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void onBindViewHolder(biu biuVar, int i) {
        bit og = og(i);
        if (og != null) {
            og.a(biuVar);
        }
    }

    public void ce(@Nullable View view) {
        this.mHeaderView = view;
    }

    public void cf(@NonNull View view) {
        this.cWU = view;
    }

    public boolean auL() {
        return this.mHeaderView != null;
    }

    /* compiled from: PreferenceAdapter.java */
    public static class R {
        private int cWW;
        private String name;
        private int resId;
        private int ze;

        public a() {
        }

        public a(a aVar) {
            this.resId = aVar.resId;
            this.cWW = aVar.cWW;
            this.ze = aVar.ze;
            this.name = aVar.name;
        }

        public boolean equals(Object obj) {
            if (!(obj instanceof R)) {
                return false;
            }
            a aVar = (a) obj;
            return this.resId == aVar.resId && this.cWW == aVar.cWW && TextUtils.equals(this.name, aVar.name);
        }

        public int hashCode() {
            return ((((527 + this.resId) * 31) + this.cWW) * 31) + this.name.hashCode();
        }
    }
}

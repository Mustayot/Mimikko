/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.wx
 * 原始类名 : SwipeItemMangerImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/wx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.v7.widget.RecyclerView;
import android.view.View;
import android.widget.BaseAdapter;
import com.daimajia.swipe.SwipeLayout;
import com.daimajia.swipe.util.Attributes;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;

/* compiled from: SwipeItemMangerImpl.java */
/* loaded from: classes.dex */
public abstract class SwipeItemMangerImpl implements SwipeItemMangerInterface {
    protected BaseAdapter aPH;
    protected RecyclerView.Adapter aPI;
    private Attributes.Mode aPD = Attributes.Mode.Single;
    public final int INVALID_POSITION = -1;
    protected int aPE = -1;
    protected Set<Integer> aPF = new HashSet();
    protected Set<SwipeLayout> aPG = new HashSet();

    public abstract void f(View view, int i);

    public abstract void g(View view, int i);

    public abstract void h(View view, int i);

    public wx(BaseAdapter baseAdapter) {
        if (baseAdapter == null) {
            throw new IllegalArgumentException("Adapter can not be null");
        }
        if (!(baseAdapter instanceof SwipeItemMangerInterface)) {
            throw new IllegalArgumentException("adapter should implement the SwipeAdapterInterface");
        }
        this.aPH = baseAdapter;
    }

    public wx(RecyclerView.Adapter adapter) {
        if (adapter == null) {
            throw new IllegalArgumentException("Adapter can not be null");
        }
        if (!(adapter instanceof SwipeItemMangerInterface)) {
            throw new IllegalArgumentException("adapter should implement the SwipeAdapterInterface");
        }
        this.aPI = adapter;
    }

    @Override // def.xa
    public Attributes.Mode Gf() {
        return this.aPD;
    }

    @Override // def.xa
    public void a(Attributes.Mode mode) {
        this.aPD = mode;
        this.aPF.clear();
        this.aPG.clear();
        this.aPE = -1;
    }

    public int ex(int i) {
        if (this.aPH != null) {
            return ((wz) this.aPH).ew(i);
        }
        if (this.aPI != null) {
            return ((wz) this.aPI).ew(i);
        }
        return -1;
    }

    @Override // def.xa
    public void et(int i) {
        if (this.aPD == Attributes.Mode.Multiple) {
            if (!this.aPF.contains(Integer.valueOf(i))) {
                this.aPF.add(Integer.valueOf(i));
            }
        } else {
            this.aPE = i;
        }
        if (this.aPH != null) {
            this.aPH.notifyDataSetChanged();
        } else if (this.aPI != null) {
            this.aPI.notifyDataSetChanged();
        }
    }

    @Override // def.xa
    public void eu(int i) {
        if (this.aPD == Attributes.Mode.Multiple) {
            this.aPF.remove(Integer.valueOf(i));
        } else if (this.aPE == i) {
            this.aPE = -1;
        }
        if (this.aPH != null) {
            this.aPH.notifyDataSetChanged();
        } else if (this.aPI != null) {
            this.aPI.notifyDataSetChanged();
        }
    }

    @Override // def.xa
    public void n(SwipeLayout swipeLayout) {
        for (SwipeLayout swipeLayout2 : this.aPG) {
            if (swipeLayout2 != swipeLayout) {
                swipeLayout2.close();
            }
        }
    }

    @Override // def.xa
    public void Gc() {
        if (this.aPD == Attributes.Mode.Multiple) {
            this.aPF.clear();
        } else {
            this.aPE = -1;
        }
        Iterator<SwipeLayout> it = this.aPG.iterator();
        while (it.hasNext()) {
            it.next().close();
        }
    }

    @Override // def.xa
    public void o(SwipeLayout swipeLayout) {
        this.aPG.remove(swipeLayout);
    }

    @Override // def.xa
    public List<Integer> Gd() {
        return this.aPD == Attributes.Mode.Multiple ? new ArrayList(this.aPF) : Arrays.asList(Integer.valueOf(this.aPE));
    }

    @Override // def.xa
    public List<SwipeLayout> Ge() {
        return new ArrayList(this.aPG);
    }

    @Override // def.xa
    public boolean ev(int i) {
        if (this.aPD == Attributes.Mode.Multiple) {
            return this.aPF.contains(Integer.valueOf(i));
        }
        return this.aPE == i;
    }

    /* compiled from: SwipeItemMangerImpl.java */
    class DefaultTaskExecutor {
        a aPK;
        b aPL;
        int position;

        c(int i, b bVar, a aVar) {
            this.aPL = bVar;
            this.aPK = aVar;
            this.position = i;
        }
    }

    /* compiled from: SwipeItemMangerImpl.java */
    class R implements SwipeLayout.b {
        private int position;

        a(int i) {
            this.position = i;
        }

        public void setPosition(int i) {
            this.position = i;
        }

        @Override // com.daimajia.swipe.SwipeLayout.b
        public void m(SwipeLayout swipeLayout) {
            if (wx.this.ev(this.position)) {
                swipeLayout.j(false, false);
            } else {
                swipeLayout.k(false, false);
            }
        }
    }

    /* compiled from: SwipeItemMangerImpl.java */
    class ArchTaskExecutor extends com.daimajia.swipe.c {
        private int position;

        b(int i) {
            this.position = i;
        }

        @Override // com.daimajia.swipe.c, com.daimajia.swipe.SwipeLayout.f
        public void d(SwipeLayout swipeLayout) {
            if (wx.this.aPD == Attributes.Mode.Multiple) {
                wx.this.aPF.remove(Integer.valueOf(this.position));
            } else {
                wx.this.aPE = -1;
            }
        }

        @Override // com.daimajia.swipe.c, com.daimajia.swipe.SwipeLayout.f
        public void a(SwipeLayout swipeLayout) {
            if (wx.this.aPD == Attributes.Mode.Single) {
                wx.this.n(swipeLayout);
            }
        }

        @Override // com.daimajia.swipe.c, com.daimajia.swipe.SwipeLayout.f
        public void b(SwipeLayout swipeLayout) {
            if (wx.this.aPD == Attributes.Mode.Multiple) {
                wx.this.aPF.add(Integer.valueOf(this.position));
                return;
            }
            wx.this.n(swipeLayout);
            wx.this.aPE = this.position;
        }

        public void setPosition(int i) {
            this.position = i;
        }
    }
}

package com.mimikko.mimikkoui.ui_toolkit_library.adapter;

import android.app.Activity;
import android.content.Context;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v7.widget.GridLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.ViewGroup;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.chad.library.adapter.base.BaseViewHolder;
import java.util.Collection;
import java.util.List;

/* loaded from: classes2.dex */
public abstract class BaseRecyclerAdapter<T> extends BaseQuickAdapter<T, BaseViewHolder> implements j {
    private static final int STATE_DEFAULT = 0;
    public static final boolean cVM = false;
    private static final int cVN = -1;
    private static final int cVO = -2;
    private static final int cVP = -3;
    private static final int cVQ = -4;
    private static final int cVR = 1;
    private static final int cVS = 2;
    private static final int cVT = 3;
    private a cVU;
    private b cVV;
    private a cVW;
    private j cVX;
    RecyclerView.OnScrollListener mOnScrollListener;
    private int mState;

    public BaseRecyclerAdapter(int i, @Nullable List<T> list) {
        super(i, list);
        this.mState = 0;
        this.mOnScrollListener = new RecyclerView.OnScrollListener() { // from class: com.mimikko.mimikkoui.ui_toolkit_library.adapter.BaseRecyclerAdapter.2
            @Override // android.support.v7.widget.RecyclerView.OnScrollListener
            public void onScrollStateChanged(RecyclerView recyclerView, int i2) {
                if (BaseRecyclerAdapter.this.mContext != null) {
                    if ((BaseRecyclerAdapter.this.mContext instanceof Activity) && ((Activity) BaseRecyclerAdapter.this.mContext).isDestroyed()) {
                        return;
                    }
                    try {
                        if (i2 == 0) {
                            com.mimikko.mimikkoui.ui_toolkit_library.image.b.auE().gx(BaseRecyclerAdapter.this.mContext);
                        } else {
                            com.mimikko.mimikkoui.ui_toolkit_library.image.b.auE().gy(BaseRecyclerAdapter.this.mContext);
                        }
                    } catch (Exception unused) {
                        Log.e(BaseRecyclerAdapter.TAG, "onScrollStateChanged exception");
                    }
                }
            }
        };
        init();
    }

    public BaseRecyclerAdapter(@Nullable List<T> list) {
        super(list);
        this.mState = 0;
        this.mOnScrollListener = new RecyclerView.OnScrollListener() { // from class: com.mimikko.mimikkoui.ui_toolkit_library.adapter.BaseRecyclerAdapter.2
            @Override // android.support.v7.widget.RecyclerView.OnScrollListener
            public void onScrollStateChanged(RecyclerView recyclerView, int i2) {
                if (BaseRecyclerAdapter.this.mContext != null) {
                    if ((BaseRecyclerAdapter.this.mContext instanceof Activity) && ((Activity) BaseRecyclerAdapter.this.mContext).isDestroyed()) {
                        return;
                    }
                    try {
                        if (i2 == 0) {
                            com.mimikko.mimikkoui.ui_toolkit_library.image.b.auE().gx(BaseRecyclerAdapter.this.mContext);
                        } else {
                            com.mimikko.mimikkoui.ui_toolkit_library.image.b.auE().gy(BaseRecyclerAdapter.this.mContext);
                        }
                    } catch (Exception unused) {
                        Log.e(BaseRecyclerAdapter.TAG, "onScrollStateChanged exception");
                    }
                }
            }
        };
        init();
    }

    public BaseRecyclerAdapter(int i) {
        super(i);
        this.mState = 0;
        this.mOnScrollListener = new RecyclerView.OnScrollListener() { // from class: com.mimikko.mimikkoui.ui_toolkit_library.adapter.BaseRecyclerAdapter.2
            @Override // android.support.v7.widget.RecyclerView.OnScrollListener
            public void onScrollStateChanged(RecyclerView recyclerView, int i2) {
                if (BaseRecyclerAdapter.this.mContext != null) {
                    if ((BaseRecyclerAdapter.this.mContext instanceof Activity) && ((Activity) BaseRecyclerAdapter.this.mContext).isDestroyed()) {
                        return;
                    }
                    try {
                        if (i2 == 0) {
                            com.mimikko.mimikkoui.ui_toolkit_library.image.b.auE().gx(BaseRecyclerAdapter.this.mContext);
                        } else {
                            com.mimikko.mimikkoui.ui_toolkit_library.image.b.auE().gy(BaseRecyclerAdapter.this.mContext);
                        }
                    } catch (Exception unused) {
                        Log.e(BaseRecyclerAdapter.TAG, "onScrollStateChanged exception");
                    }
                }
            }
        };
        init();
    }

    private void init() {
        a(new h());
        b(new d());
        a((a) new e());
        setLoadMoreView(new c());
    }

    public void clearAll() {
        this.mData.clear();
        setNewData(this.mData);
        notifyDataSetChanged();
    }

    public void addAll(@NonNull Collection<? extends T> collection) {
        addData((Collection) collection);
    }

    public int aut() {
        return this.mData.size();
    }

    @Override // com.chad.library.adapter.base.BaseQuickAdapter, android.support.v7.widget.RecyclerView.Adapter
    public int getItemCount() {
        if (this.mData.size() == 0 && aux()) {
            return 1;
        }
        if (aux()) {
            Log.d(BaseQuickAdapter.TAG, "You can not call method showLoading() or showLoadFailed() with a empty data list.");
        }
        this.mState = 0;
        return super.getItemCount();
    }

    @Override // com.chad.library.adapter.base.BaseQuickAdapter, android.support.v7.widget.RecyclerView.Adapter
    public int getItemViewType(int i) {
        if (this.mState == 1) {
            return -2;
        }
        if (this.mState == 2) {
            return -3;
        }
        if (this.mState == 3) {
            return -4;
        }
        return super.getItemViewType(i);
    }

    @Override // com.chad.library.adapter.base.BaseQuickAdapter, android.support.v7.widget.RecyclerView.Adapter
    public BaseViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        LayoutInflater from = LayoutInflater.from(viewGroup.getContext());
        switch (i) {
            case -4:
                return this.cVW.a(from, viewGroup);
            case -3:
                return this.cVU.a(from, viewGroup);
            case -2:
                return this.cVV.a(from, viewGroup);
            default:
                return super.onCreateViewHolder(viewGroup, i);
        }
    }

    @Override // com.chad.library.adapter.base.BaseQuickAdapter, android.support.v7.widget.RecyclerView.Adapter
    public void onBindViewHolder(BaseViewHolder baseViewHolder, int i) {
        switch (getItemViewType(i)) {
            case -4:
                this.cVW.a((a) baseViewHolder);
                break;
            case -3:
                this.cVU.a((a) baseViewHolder);
                break;
            case -2:
                this.cVV.a(baseViewHolder);
                break;
            default:
                super.onBindViewHolder((BaseRecyclerAdapter<T>) baseViewHolder, i);
                break;
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.j
    public void onRefreshed() {
        if (this.cVX != null) {
            this.cVX.onRefreshed();
        }
    }

    public void a(j jVar) {
        this.cVX = jVar;
    }

    public void a(b bVar) {
        this.cVV = bVar;
    }

    public void a(a aVar) {
        this.cVU = aVar;
        if (this.cVU != null) {
            this.cVU.a(this);
        }
    }

    public void b(a aVar) {
        this.cVW = aVar;
        if (this.cVW != null) {
            this.cVW.a(this);
        }
    }

    public final void auu() {
        if (this.cVU != null) {
            this.mState = 2;
            notifyDataSetChanged();
        }
    }

    public final void showLoading() {
        if (this.cVV != null) {
            this.mState = 1;
            notifyDataSetChanged();
        }
    }

    public final void auv() {
        if (this.cVW != null) {
            this.mState = 3;
            notifyDataSetChanged();
        }
    }

    public final void auw() {
        this.mState = 0;
        notifyDataSetChanged();
    }

    public final boolean aux() {
        return auy() || auz() || auA();
    }

    public final boolean auy() {
        return this.mState == 1;
    }

    public final boolean auz() {
        return this.mState == 2;
    }

    public final boolean auA() {
        return this.mState == 3;
    }

    @Override // com.chad.library.adapter.base.BaseQuickAdapter, android.support.v7.widget.RecyclerView.Adapter
    public void onAttachedToRecyclerView(RecyclerView recyclerView) {
        super.onAttachedToRecyclerView(recyclerView);
        if (recyclerView.getLayoutManager() instanceof GridLayoutManager) {
            final GridLayoutManager gridLayoutManager = (GridLayoutManager) recyclerView.getLayoutManager();
            final GridLayoutManager.SpanSizeLookup spanSizeLookup = gridLayoutManager.getSpanSizeLookup();
            gridLayoutManager.setSpanSizeLookup(new GridLayoutManager.SpanSizeLookup() { // from class: com.mimikko.mimikkoui.ui_toolkit_library.adapter.BaseRecyclerAdapter.1
                @Override // android.support.v7.widget.GridLayoutManager.SpanSizeLookup
                public int getSpanSize(int i) {
                    int itemViewType = BaseRecyclerAdapter.this.getItemViewType(i);
                    if (itemViewType == -4 || itemViewType == -2 || itemViewType == -3) {
                        return gridLayoutManager.getSpanCount();
                    }
                    return spanSizeLookup.getSpanSize(i);
                }
            });
        }
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public void onDetachedFromRecyclerView(@NonNull RecyclerView recyclerView) {
        super.onDetachedFromRecyclerView(recyclerView);
    }

    public void co(Context context) {
        if (this.cVV != null) {
            this.cVV.co(context);
        }
        if (this.cVU != null) {
            this.cVU.co(context);
        }
        if (this.cVW != null) {
            this.cVW.co(context);
        }
    }
}

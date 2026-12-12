package com.mimikko.user.adapter.title;

import android.content.Context;
import android.support.annotation.Nullable;
import com.chad.library.adapter.base.BaseViewHolder;
import com.chad.library.adapter.base.MultipleItemRvAdapter;
import java.util.List;

/* loaded from: classes2.dex */
public class UserTitleMultipleAdapter extends MultipleItemRvAdapter<TitleMultipleEntity, BaseViewHolder> {
    public static final int dlO = 100;
    public static final int dlP = 200;
    private int[] dlF;
    private Context mContext;

    public UserTitleMultipleAdapter(Context context, @Nullable List<TitleMultipleEntity> list, int[] iArr) {
        super(list);
        this.dlF = iArr;
        this.mContext = context;
        finishInitialize();
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.chad.library.adapter.base.MultipleItemRvAdapter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public int getViewType(TitleMultipleEntity titleMultipleEntity) {
        return titleMultipleEntity.type == 1 ? 100 : 200;
    }

    @Override // com.chad.library.adapter.base.MultipleItemRvAdapter
    public void registerItemProvider() {
        this.mProviderDelegate.registerProvider(new b(this.mContext));
        this.mProviderDelegate.registerProvider(new a(this.mContext, this.dlF));
    }
}

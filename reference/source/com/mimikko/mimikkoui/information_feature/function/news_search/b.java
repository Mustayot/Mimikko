package com.mimikko.mimikkoui.information_feature.function.news_search;

import com.mimikko.common.network.c;
import com.mimikko.mimikkoui.information_feature.beans.NewsModel;
import com.mimikko.mimikkoui.information_feature.function.news_search.a;
import def.axy;
import def.big;
import def.bjm;
import java.util.List;

/* compiled from: NewsSearchPresenter.java */
/* loaded from: classes2.dex */
public class b extends big<a.b> implements a.InterfaceC0058a {
    private static final String TAG = "NewsSearchPresenter";
    private static final int cjf = 0;
    private static final int cjg = 10;
    private axy cjh;
    private String cji;

    public b(a.b bVar) {
        super(bVar);
        this.cjh = (axy) com.mimikko.common.network.a.cl(((a.b) this.cWJ).getContext()).create(axy.class);
    }

    @Override // com.mimikko.mimikkoui.information_feature.function.news_search.a.InterfaceC0058a
    public void doSearch(String str) {
        bjm.d(TAG, "doSearch keyWord=" + str);
        this.cji = str;
        lb(0);
    }

    @Override // com.mimikko.mimikkoui.information_feature.function.news_search.a.InterfaceC0058a
    public void la(int i) {
        lb(i);
    }

    void lb(int i) {
        com.mimikko.common.network.a.a(this.cjh.c(this.cji, 0, i, 10), new c<NewsModel>(((a.b) this.cWJ).getContext()) { // from class: com.mimikko.mimikkoui.information_feature.function.news_search.b.1
            @Override // com.mimikko.common.network.c
            public void onStart() {
                bjm.d(b.TAG, "doSearch onStart ");
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(NewsModel newsModel) {
                bjm.d(b.TAG, "doSearch onSuccess data=" + newsModel);
                if (b.this.cWJ != null) {
                    List<NewsModel.NewsItemModel> rows = newsModel.getRows();
                    ((a.b) b.this.cWJ).ar(rows);
                    ((a.b) b.this.cWJ).dt(rows != null && rows.size() >= 10);
                }
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                bjm.d(b.TAG, "doSearch onEnd success=" + z);
                if (z || b.this.cWJ == null) {
                    return;
                }
                ((a.b) b.this.cWJ).ahK();
            }
        });
    }
}

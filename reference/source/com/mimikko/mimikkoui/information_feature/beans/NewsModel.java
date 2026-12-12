package com.mimikko.mimikkoui.information_feature.beans;

import com.alipay.sdk.widget.j;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import def.cka;
import def.ckb;
import def.zt;
import java.util.List;
import kotlin.s;

/* compiled from: NewsModel.kt */
@s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\t\u0018\u00002\u00020\u0001:\u0001\u0013B\u0005¢\u0006\u0002\u0010\u0002R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0005\u0010\u0006\"\u0004\b\u0007\u0010\bR\"\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u000b\u0018\u00010\nX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\f\u0010\r\"\u0004\b\u000e\u0010\u000fR\u001a\u0010\u0010\u001a\u00020\u0004X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0011\u0010\u0006\"\u0004\b\u0012\u0010\b¨\u0006\u0014"}, aMD = {"Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;", "", "()V", "page", "", "getPage", "()I", "setPage", "(I)V", "rows", "", "Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;", "getRows", "()Ljava/util/List;", "setRows", "(Ljava/util/List;)V", FileDownloadModel.bAf, "getTotal", "setTotal", "NewsItemModel", "information_feature_release"}, k = 1)
/* loaded from: classes2.dex */
public final class NewsModel {
    private int page;

    @ckb
    private List<NewsItemModel> rows;
    private int total;

    public final int getPage() {
        return this.page;
    }

    public final void setPage(int i) {
        this.page = i;
    }

    public final int getTotal() {
        return this.total;
    }

    public final void setTotal(int i) {
        this.total = i;
    }

    @ckb
    public final List<NewsItemModel> getRows() {
        return this.rows;
    }

    public final void setRows(@ckb List<NewsItemModel> list) {
        this.rows = list;
    }

    /* compiled from: NewsModel.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0018\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\b\u0010\u001b\u001a\u00020\u0004H\u0016R \u0010\u0003\u001a\u0004\u0018\u00010\u00048\u0006@\u0006X\u0087\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0005\u0010\u0006\"\u0004\b\u0007\u0010\bR \u0010\t\u001a\u0004\u0018\u00010\u00048\u0006@\u0006X\u0087\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\n\u0010\u0006\"\u0004\b\u000b\u0010\bR \u0010\f\u001a\u0004\u0018\u00010\u00048\u0006@\u0006X\u0087\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\r\u0010\u0006\"\u0004\b\u000e\u0010\bR \u0010\u000f\u001a\u0004\u0018\u00010\u00048\u0006@\u0006X\u0087\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0010\u0010\u0006\"\u0004\b\u0011\u0010\bR \u0010\u0012\u001a\u0004\u0018\u00010\u00048\u0006@\u0006X\u0087\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0013\u0010\u0006\"\u0004\b\u0014\u0010\bR \u0010\u0015\u001a\u0004\u0018\u00010\u00048\u0006@\u0006X\u0087\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0016\u0010\u0006\"\u0004\b\u0017\u0010\bR \u0010\u0018\u001a\u0004\u0018\u00010\u00048\u0006@\u0006X\u0087\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0019\u0010\u0006\"\u0004\b\u001a\u0010\b¨\u0006\u001c"}, aMD = {"Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;", "", "()V", "coverUrl", "", "getCoverUrl", "()Ljava/lang/String;", "setCoverUrl", "(Ljava/lang/String;)V", "description", "getDescription", "setDescription", "newsId", "getNewsId", "setNewsId", "newsTypeId", "getNewsTypeId", "setNewsTypeId", "publisDate", "getPublisDate", "setPublisDate", "summary", "getSummary", "setSummary", "title", "getTitle", j.d, "toString", "information_feature_release"}, k = 1)
    public static final class NewsItemModel {

        @ckb
        @zt("Url")
        private String coverUrl;

        @ckb
        @zt("Description")
        private String description;

        @ckb
        @zt("NewsId")
        private String newsId;

        @ckb
        @zt("NewsTypeId")
        private String newsTypeId;

        @ckb
        @zt("PublishDate")
        private String publisDate;

        @ckb
        @zt("Summary")
        private String summary;

        @ckb
        @zt("Title")
        private String title;

        @ckb
        public final String getNewsId() {
            return this.newsId;
        }

        public final void setNewsId(@ckb String str) {
            this.newsId = str;
        }

        @ckb
        public final String getNewsTypeId() {
            return this.newsTypeId;
        }

        public final void setNewsTypeId(@ckb String str) {
            this.newsTypeId = str;
        }

        @ckb
        public final String getTitle() {
            return this.title;
        }

        public final void setTitle(@ckb String str) {
            this.title = str;
        }

        @ckb
        public final String getDescription() {
            return this.description;
        }

        public final void setDescription(@ckb String str) {
            this.description = str;
        }

        @ckb
        public final String getPublisDate() {
            return this.publisDate;
        }

        public final void setPublisDate(@ckb String str) {
            this.publisDate = str;
        }

        @ckb
        public final String getCoverUrl() {
            return this.coverUrl;
        }

        public final void setCoverUrl(@ckb String str) {
            this.coverUrl = str;
        }

        @ckb
        public final String getSummary() {
            return this.summary;
        }

        public final void setSummary(@ckb String str) {
            this.summary = str;
        }

        @cka
        public String toString() {
            return "NewsItemModel(newsId=" + this.newsId + ", newsTypeId=" + this.newsTypeId + ", title=" + this.title + ", description=" + this.description + ", publisDate=" + this.publisDate + ", coverUrl=" + this.coverUrl + ", summary=" + this.summary + ')';
        }
    }
}

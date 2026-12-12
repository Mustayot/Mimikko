.class public interface abstract Ldef/bal;
.super Ljava/lang/Object;
.source "BanService.java"


# virtual methods
.method public abstract aQ(Ljava/util/List;)Lio/reactivex/Observable;
    .param p1    # Ljava/util/List;
        .annotation runtime Lretrofit2/http/Body;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcom/mimikko/common/bean/d<",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/common/bean/a;",
            ">;>;>;"
        }
    .end annotation

    .annotation runtime Lretrofit2/http/Headers;
        value = {
            "Cache-Control: public, max-age=1800"
        }
    .end annotation

    .annotation runtime Lretrofit2/http/POST;
        value = "client/ban/GetBangumiListByIds"
    .end annotation
.end method

.method public abstract acX()Lio/reactivex/Observable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Lcom/mimikko/common/bean/d<",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/common/bean/a;",
            ">;>;>;"
        }
    .end annotation

    .annotation runtime Lretrofit2/http/GET;
        value = "client/ban/getManyToday"
    .end annotation

    .annotation runtime Lretrofit2/http/Headers;
        value = {
            "Cache-Control: public, max-age=1800",
            "token: none"
        }
    .end annotation
.end method

.method public abstract bz(II)Lio/reactivex/Observable;
    .param p1    # I
        .annotation runtime Lretrofit2/http/Query;
            value = "startIndex"
        .end annotation
    .end param
    .param p2    # I
        .annotation runtime Lretrofit2/http/Query;
            value = "count"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Lio/reactivex/Observable<",
            "Lcom/mimikko/common/bean/d<",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/common/bean/b;",
            ">;>;>;"
        }
    .end annotation

    .annotation runtime Lretrofit2/http/GET;
        value = "client/ban/GetBangumiHotKeywords"
    .end annotation

    .annotation runtime Lretrofit2/http/Headers;
        value = {
            "Cache-Control: public, max-age=1800",
            "token: none"
        }
    .end annotation
.end method

.method public abstract f(Ljava/lang/String;II)Lio/reactivex/Observable;
    .param p1    # Ljava/lang/String;
        .annotation runtime Lretrofit2/http/Query;
            value = "key"
        .end annotation
    .end param
    .param p2    # I
        .annotation runtime Lretrofit2/http/Query;
            value = "startIndex"
        .end annotation
    .end param
    .param p3    # I
        .annotation runtime Lretrofit2/http/Query;
            value = "count"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "II)",
            "Lio/reactivex/Observable<",
            "Lcom/mimikko/common/bean/d<",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/common/bean/a;",
            ">;>;>;"
        }
    .end annotation

    .annotation runtime Lretrofit2/http/GET;
        value = "client/ban/GetBangumisByFuzzyKey"
    .end annotation

    .annotation runtime Lretrofit2/http/Headers;
        value = {
            "Cache-Control: public, max-age=1800",
            "token: none"
        }
    .end annotation
.end method

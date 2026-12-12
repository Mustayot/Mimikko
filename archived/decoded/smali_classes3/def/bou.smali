.class public abstract Ldef/bou;
.super Landroid/support/v4/content/AsyncTaskLoader;
.source "QueryLoader.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Landroid/support/v4/content/AsyncTaskLoader<",
        "Lio/requery/query/aj<",
        "TE;>;>;"
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private final dDe:Lio/requery/g;

.field private dDf:Lio/requery/query/aj;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/query/aj<",
            "TE;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lio/requery/g;Landroid/content/Context;)V
    .locals 0

    .line 36
    invoke-direct {p0, p2}, Landroid/support/v4/content/AsyncTaskLoader;-><init>(Landroid/content/Context;)V

    .line 37
    iput-object p1, p0, Ldef/bou;->dDe:Lio/requery/g;

    return-void
.end method


# virtual methods
.method public abstract a(Lio/requery/g;)Lio/requery/query/aj;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/g;",
            ")",
            "Lio/requery/query/aj<",
            "TE;>;"
        }
    .end annotation
.end method

.method public a(Lio/requery/query/aj;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/aj<",
            "TE;>;)V"
        }
    .end annotation

    .line 68
    invoke-virtual {p0}, Ldef/bou;->isReset()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 69
    iget-object p1, p0, Ldef/bou;->dDf:Lio/requery/query/aj;

    if-eqz p1, :cond_0

    .line 70
    iget-object p1, p0, Ldef/bou;->dDf:Lio/requery/query/aj;

    invoke-interface {p1}, Lio/requery/query/aj;->close()V

    :cond_0
    return-void

    .line 74
    :cond_1
    iget-object v0, p0, Ldef/bou;->dDf:Lio/requery/query/aj;

    .line 75
    iput-object p1, p0, Ldef/bou;->dDf:Lio/requery/query/aj;

    .line 76
    invoke-virtual {p0}, Ldef/bou;->isStarted()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 77
    iget-object v1, p0, Ldef/bou;->dDf:Lio/requery/query/aj;

    invoke-super {p0, v1}, Landroid/support/v4/content/AsyncTaskLoader;->deliverResult(Ljava/lang/Object;)V

    :cond_2
    if-eqz v0, :cond_3

    if-eq v0, p1, :cond_3

    .line 80
    invoke-interface {v0}, Lio/requery/query/aj;->close()V

    :cond_3
    return-void
.end method

.method public aGd()Lio/requery/query/aj;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/aj<",
            "TE;>;"
        }
    .end annotation

    .line 61
    iget-object v0, p0, Ldef/bou;->dDe:Lio/requery/g;

    invoke-virtual {p0, v0}, Ldef/bou;->a(Lio/requery/g;)Lio/requery/query/aj;

    move-result-object v0

    return-object v0
.end method

.method public synthetic deliverResult(Ljava/lang/Object;)V
    .locals 0

    .line 29
    check-cast p1, Lio/requery/query/aj;

    invoke-virtual {p0, p1}, Ldef/bou;->a(Lio/requery/query/aj;)V

    return-void
.end method

.method public synthetic loadInBackground()Ljava/lang/Object;
    .locals 1

    .line 29
    invoke-virtual {p0}, Ldef/bou;->aGd()Lio/requery/query/aj;

    move-result-object v0

    return-object v0
.end method

.method protected onReset()V
    .locals 1

    .line 51
    invoke-super {p0}, Landroid/support/v4/content/AsyncTaskLoader;->onReset()V

    .line 52
    invoke-virtual {p0}, Ldef/bou;->onStopLoading()V

    .line 53
    iget-object v0, p0, Ldef/bou;->dDf:Lio/requery/query/aj;

    if-eqz v0, :cond_0

    .line 54
    iget-object v0, p0, Ldef/bou;->dDf:Lio/requery/query/aj;

    invoke-interface {v0}, Lio/requery/query/aj;->close()V

    const/4 v0, 0x0

    .line 55
    iput-object v0, p0, Ldef/bou;->dDf:Lio/requery/query/aj;

    :cond_0
    return-void
.end method

.method protected onStartLoading()V
    .locals 1

    .line 42
    iget-object v0, p0, Ldef/bou;->dDf:Lio/requery/query/aj;

    if-eqz v0, :cond_0

    .line 43
    iget-object v0, p0, Ldef/bou;->dDf:Lio/requery/query/aj;

    invoke-virtual {p0, v0}, Ldef/bou;->a(Lio/requery/query/aj;)V

    goto :goto_0

    .line 45
    :cond_0
    invoke-virtual {p0}, Ldef/bou;->forceLoad()V

    :goto_0
    return-void
.end method

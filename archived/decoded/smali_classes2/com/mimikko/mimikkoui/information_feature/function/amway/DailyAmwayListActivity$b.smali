.class public final Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$b;
.super Lcom/mimikko/common/network/c;
.source "DailyAmwayListActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->aca()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/mimikkoui/information_feature/function/amway/a;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xd
    }
    aMB = {
        0x1,
        0x0,
        0x3
    }
    aMC = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\u0010\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0016J\u0012\u0010\u0007\u001a\u00020\u00042\u0008\u0010\u0008\u001a\u0004\u0018\u00010\u0002H\u0016\u00a8\u0006\t"
    }
    aMD = {
        "com/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$onInitData$1",
        "Lcom/mimikko/common/network/BaseObserver;",
        "Lcom/mimikko/mimikkoui/information_feature/function/amway/SimpleDailyAmwayModel;",
        "onEnd",
        "",
        "success",
        "",
        "onSuccess",
        "data",
        "information_feature_release"
    }
    k = 0x1
.end annotation


# instance fields
.field final synthetic cig:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    .line 71
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$b;->cig:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/information_feature/function/amway/a;)V
    .locals 3
    .param p1    # Lcom/mimikko/mimikkoui/information_feature/function/amway/a;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 74
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$b;->cig:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->a(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 75
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$b;->cig:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->b(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;)Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;->clearAll()V

    :cond_0
    if-nez p1, :cond_1

    .line 78
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$b;->cig:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->b(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;)Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;->loadMoreComplete()V

    .line 79
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$b;->cig:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->b(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;)Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;->auu()V

    return-void

    .line 82
    :cond_1
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/a;->getRows()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_2

    .line 83
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$b;->cig:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->b(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;)Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;->loadMoreEnd(Z)V

    return-void

    :cond_2
    const-string v0, "DailyAmwayListActivity"

    .line 86
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "on success data size is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/a;->getRows()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$b;->cig:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->b(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;)Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/a;->getRows()Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;->addAll(Ljava/util/Collection;)V

    .line 88
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$b;->cig:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->b(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;)Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;->aut()I

    move-result p1

    if-nez p1, :cond_3

    .line 89
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$b;->cig:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->b(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;)Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;->auv()V

    :cond_3
    return-void
.end method

.method public cE(Z)V
    .locals 2

    .line 94
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$b;->cig:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->c(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;)Landroid/support/v4/widget/SwipeRefreshLayout;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 95
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$b;->cig:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->c(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;)Landroid/support/v4/widget/SwipeRefreshLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 97
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$b;->cig:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->b(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;)Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;->loadMoreComplete()V

    if-nez p1, :cond_1

    .line 99
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$b;->cig:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->b(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;)Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;->auu()V

    goto :goto_0

    .line 101
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$b;->cig:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$b;->cig:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->b(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;)Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;->aut()I

    move-result v0

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->a(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;I)V

    :goto_0
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 71
    check-cast p1, Lcom/mimikko/mimikkoui/information_feature/function/amway/a;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$b;->a(Lcom/mimikko/mimikkoui/information_feature/function/amway/a;)V

    return-void
.end method

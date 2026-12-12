.class public final Lcom/mimikko/mimikkoui/information_feature/function/news/a$e;
.super Lcom/mimikko/common/network/c;
.source "AllNewsTypesFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/information_feature/function/news/a;->ahB()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/mimikkoui/information_feature/beans/TabModel;",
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
        "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0002H\u0016\u00a8\u0006\u0006"
    }
    aMD = {
        "com/mimikko/mimikkoui/information_feature/function/news/AllNewsTypesFragment$updateLocalNewTabInfo$allNewsObserver$1",
        "Lcom/mimikko/common/network/BaseObserver;",
        "Lcom/mimikko/mimikkoui/information_feature/beans/TabModel;",
        "onSuccess",
        "",
        "data",
        "information_feature_release"
    }
    k = 0x1
.end annotation


# instance fields
.field final synthetic ciI:Lcom/mimikko/mimikkoui/information_feature/function/news/a;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/information_feature/function/news/a;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    .line 104
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a$e;->ciI:Lcom/mimikko/mimikkoui/information_feature/function/news/a;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/information_feature/beans/TabModel;)V
    .locals 4
    .param p1    # Lcom/mimikko/mimikkoui/information_feature/beans/TabModel;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    if-eqz p1, :cond_5

    .line 106
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel;->getRows()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 110
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel;->getRows()Ljava/util/List;

    move-result-object p1

    const-string v0, "data.rows"

    invoke-static {p1, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Iterable;

    .line 172
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p1, v1}, Lkotlin/collections/t;->a(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v0, Ljava/util/Collection;

    .line 173
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 174
    check-cast v1, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;

    .line 111
    new-instance v2, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;

    invoke-direct {v2}, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;-><init>()V

    const-string v3, "it"

    .line 112
    invoke-static {v1, v3}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;->getCreationDate()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;->setCreationDate(Ljava/lang/String;)V

    .line 113
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;->getNewsTypeId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;->setNewsTypeId(Ljava/lang/String;)V

    .line 114
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;->getNewsTypeName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;->setNewsTypeName(Ljava/lang/String;)V

    .line 115
    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 175
    :cond_1
    check-cast v0, Ljava/util/List;

    .line 117
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a$e;->ciI:Lcom/mimikko/mimikkoui/information_feature/function/news/a;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->a(Lcom/mimikko/mimikkoui/information_feature/function/news/a;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1, v0}, Ldef/bzs;->n(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    if-eqz p1, :cond_2

    const-string p1, "AllNewsTypesFragment"

    .line 118
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateLocalNewTabInfo new tabs has changed: old="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a$e;->ciI:Lcom/mimikko/mimikkoui/information_feature/function/news/a;

    invoke-static {v2}, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->a(Lcom/mimikko/mimikkoui/information_feature/function/news/a;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", new="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a$e;->ciI:Lcom/mimikko/mimikkoui/information_feature/function/news/a;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->a(Lcom/mimikko/mimikkoui/information_feature/function/news/a;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 120
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a$e;->ciI:Lcom/mimikko/mimikkoui/information_feature/function/news/a;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->a(Lcom/mimikko/mimikkoui/information_feature/function/news/a;)Ljava/util/List;

    move-result-object p1

    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {p1, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 122
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a$e;->ciI:Lcom/mimikko/mimikkoui/information_feature/function/news/a;

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->b(Lcom/mimikko/mimikkoui/information_feature/function/news/a;Ljava/util/List;)V

    .line 125
    :cond_2
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a$e;->ciI:Lcom/mimikko/mimikkoui/information_feature/function/news/a;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->b(Lcom/mimikko/mimikkoui/information_feature/function/news/a;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 126
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a$e;->ciI:Lcom/mimikko/mimikkoui/information_feature/function/news/a;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->c(Lcom/mimikko/mimikkoui/information_feature/function/news/a;)Landroid/support/v4/view/ViewPager;

    move-result-object p1

    new-instance v0, Lcom/mimikko/mimikkoui/information_feature/function/news/a$b;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a$e;->ciI:Lcom/mimikko/mimikkoui/information_feature/function/news/a;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v1

    if-nez v1, :cond_3

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_3
    const-string v2, "fragmentManager!!"

    invoke-static {v1, v2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a$e;->ciI:Lcom/mimikko/mimikkoui/information_feature/function/news/a;

    invoke-static {v2}, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->a(Lcom/mimikko/mimikkoui/information_feature/function/news/a;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/mimikko/mimikkoui/information_feature/function/news/a$b;-><init>(Landroid/support/v4/app/FragmentManager;Ljava/util/List;)V

    check-cast v0, Landroid/support/v4/view/PagerAdapter;

    invoke-virtual {p1, v0}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    :cond_4
    return-void

    :cond_5
    :goto_1
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 104
    check-cast p1, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/a$e;->a(Lcom/mimikko/mimikkoui/information_feature/beans/TabModel;)V

    return-void
.end method

.class Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$1;
.super Ljava/lang/Object;
.source "MimikkoAppListAdapter.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cma:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$1;->cma:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(ZLjava/lang/Object;)V
    .locals 3

    const v0, 0x30013

    if-eqz p1, :cond_2

    .line 88
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$1;->cma:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->c(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 90
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$1;->cma:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->d(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;)I

    move-result p1

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$1;->cma:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->e(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr p1, v1

    add-int/lit8 p1, p1, -0x1

    .line 91
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v1

    if-gez p1, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    move v2, p1

    .line 92
    :goto_0
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 91
    invoke-virtual {v1, v0, v2}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    if-gez p1, :cond_1

    return-void

    .line 98
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$1;->cma:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->e(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;)Ljava/util/List;

    move-result-object p1

    check-cast p2, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 100
    :cond_2
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$1;->cma:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->e(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 102
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$1;->cma:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->c(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 103
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$1;->cma:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    .line 105
    invoke-static {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->d(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;)I

    move-result p2

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$1;->cma:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->e(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr p2, v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 103
    invoke-virtual {p1, v0, p2}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    :cond_3
    :goto_1
    return-void
.end method

.method public ajq()Z
    .locals 2

    .line 112
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$1;->cma:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->d(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;)I

    move-result v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$1;->cma:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->e(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v0, v1

    const/4 v1, 0x1

    if-lt v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

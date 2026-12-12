.class public abstract Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;
.super Landroid/support/v4/view/PagerAdapter;
.source "BaseBottomPanelAdapter.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<MODE",
        "L:Ljava/lang/Object;",
        ">",
        "Landroid/support/v4/view/PagerAdapter;",
        "Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d$a;"
    }
.end annotation


# instance fields
.field protected clR:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;

.field protected context:Landroid/content/Context;

.field protected crf:I

.field protected crg:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TMODE",
            "L;",
            ">;"
        }
    .end annotation
.end field

.field protected crh:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected cri:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel$a;

.field protected numColumns:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel$a;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel$a;",
            "Ljava/util/List<",
            "TMODE",
            "L;",
            ">;)V"
        }
    .end annotation

    .line 34
    invoke-direct {p0}, Landroid/support/v4/view/PagerAdapter;-><init>()V

    .line 24
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;->crh:Ljava/util/List;

    .line 35
    iput-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;->crg:Ljava/util/List;

    .line 36
    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;->cri:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel$a;

    .line 37
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;->context:Landroid/content/Context;

    .line 38
    new-instance p1, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;

    invoke-direct {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;->clR:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;

    .line 39
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;->clR:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;

    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->a(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d$a;)V

    return-void
.end method


# virtual methods
.method protected abstract a(Landroid/util/Pair;II)Landroid/view/ViewGroup;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/Pair<",
            "Landroid/view/ViewGroup;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;>;II)",
            "Landroid/view/ViewGroup;"
        }
    .end annotation
.end method

.method protected aL(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TMODE",
            "L;",
            ">;)V"
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;->crh:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 70
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;->crf:I

    div-int/2addr v0, v1

    .line 71
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;->crf:I

    rem-int/2addr v1, v2

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    :goto_0
    add-int/2addr v0, v1

    :goto_1
    if-ge v2, v0, :cond_1

    add-int/lit8 v1, v2, 0x1

    .line 75
    iget v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;->crf:I

    mul-int v3, v3, v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 76
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;->crh:Ljava/util/List;

    iget v5, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;->crf:I

    mul-int v5, v5, v2

    sub-int/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v2, v1

    goto :goto_1

    :cond_1
    return-void
.end method

.method public abstract ajl()Landroid/view/View;
.end method

.method public abstract ajm()Landroid/view/ViewGroup;
.end method

.method public alG()Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;
    .locals 1

    .line 125
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;->clR:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;

    return-object v0
.end method

.method protected abstract b(Landroid/view/View;Ljava/lang/Object;)Landroid/view/View;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "TMODE",
            "L;",
            ")",
            "Landroid/view/View;"
        }
    .end annotation
.end method

.method public bx(II)V
    .locals 0

    .line 119
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;->numColumns:I

    .line 120
    iput p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;->crf:I

    .line 121
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;->crg:Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;->aL(Ljava/util/List;)V

    return-void
.end method

.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 63
    check-cast p3, Landroid/view/ViewGroup;

    invoke-virtual {p1, p3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 64
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;->clR:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;

    invoke-virtual {p1, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->p(Landroid/view/ViewGroup;)V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;->crh:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 1
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 56
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;->lI(I)Landroid/view/ViewGroup;

    move-result-object p2

    .line 57
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object p2
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method protected lI(I)Landroid/view/ViewGroup;
    .locals 5

    .line 85
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;->crh:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 86
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;->clR:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->lM(I)Landroid/util/Pair;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, p1, :cond_0

    .line 89
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;->crh:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    add-int/2addr v0, v3

    .line 92
    invoke-virtual {p0, v1, v3, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;->a(Landroid/util/Pair;II)Landroid/view/ViewGroup;

    move-result-object p1

    return-object p1
.end method

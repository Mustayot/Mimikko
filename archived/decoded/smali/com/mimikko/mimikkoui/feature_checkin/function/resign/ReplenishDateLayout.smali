.class public Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;
.super Landroid/widget/FrameLayout;
.source "ReplenishDateLayout.java"


# static fields
.field private static final bWq:I = 0x7


# instance fields
.field private bWr:Landroid/widget/TextView;

.field private bWs:Landroid/widget/TextView;

.field private bWt:Landroid/support/v7/widget/RecyclerView;

.field private bWu:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateAdapter;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 33
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 37
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 41
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 43
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->Qz()V

    .line 45
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->acd()V

    return-void
.end method

.method private Qz()V
    .locals 2

    .line 50
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Ldef/auu$l;->layout_replenish_date:I

    invoke-virtual {v0, v1, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 51
    sget v0, Ldef/auu$i;->tv_replenish_count:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->bWr:Landroid/widget/TextView;

    .line 52
    sget v0, Ldef/auu$i;->tv_current_date:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->bWs:Landroid/widget/TextView;

    .line 53
    sget v0, Ldef/auu$i;->rlv_repleenish:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->bWt:Landroid/support/v7/widget/RecyclerView;

    return-void
.end method

.method private acd()V
    .locals 4

    .line 58
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->bWt:Landroid/support/v7/widget/RecyclerView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setHasFixedSize(Z)V

    .line 59
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->bWt:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setNestedScrollingEnabled(Z)V

    .line 60
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->bWt:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Landroid/support/v7/widget/GridLayoutManager;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x7

    invoke-direct {v1, v2, v3}, Landroid/support/v7/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 61
    new-instance v0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateAdapter;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateAdapter;-><init>(Ljava/util/List;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->bWu:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateAdapter;

    .line 62
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->bWt:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->bWu:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    return-void
.end method


# virtual methods
.method public getAdapter()Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateAdapter;
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->bWu:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateAdapter;

    return-object v0
.end method

.method public setData(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;",
            ">;)V"
        }
    .end annotation

    .line 77
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->bWu:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateAdapter;

    if-eqz v0, :cond_0

    .line 78
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->bWu:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateAdapter;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateAdapter;->setNewData(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method public setDateTitle(Ljava/lang/String;)V
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->bWs:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 84
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->bWs:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public setReplenishCardCount(I)V
    .locals 2

    .line 67
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->bWr:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 68
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->bWr:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ""

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public setReplenishTextColor(I)V
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishDateLayout;->bWr:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

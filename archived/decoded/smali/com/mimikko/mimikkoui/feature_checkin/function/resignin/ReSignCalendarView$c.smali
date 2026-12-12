.class Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;
.super Landroid/support/v4/view/PagerAdapter;
.source "ReSignCalendarView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "c"
.end annotation


# instance fields
.field final synthetic bXo:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;

.field private bXp:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/support/v7/widget/RecyclerView;",
            ">;"
        }
    .end annotation
.end field

.field private bXq:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$b;",
            ">;"
        }
    .end annotation
.end field

.field private bXr:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;)V
    .locals 0

    .line 303
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;->bXo:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;

    invoke-direct {p0}, Landroid/support/v4/view/PagerAdapter;-><init>()V

    .line 299
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;->bXp:Ljava/util/List;

    .line 300
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;->bXq:Ljava/util/List;

    .line 301
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;->bXr:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public a(ILjava/util/List;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;",
            ">;I)V"
        }
    .end annotation

    .line 329
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;->bXq:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$b;

    .line 330
    invoke-virtual {p1, p3}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$b;->jZ(I)V

    .line 331
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$b;->clearAll()V

    .line 332
    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$b;->addAll(Ljava/util/Collection;)V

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

    .line 363
    check-cast p3, Landroid/view/View;

    invoke-virtual {p1, p3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 350
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;->bXp:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getPageTitle(I)Ljava/lang/CharSequence;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    if-ltz p1, :cond_1

    .line 342
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;->bXr:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 345
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;->bXr:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 1
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 356
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;->bXp:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    .line 357
    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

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

.method public ka(I)V
    .locals 5

    .line 308
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;->bXp:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, p1, :cond_0

    return-void

    .line 311
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;->bXp:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 312
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;->bXq:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 313
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;->bXr:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_1

    .line 315
    new-instance v1, Landroid/support/v7/widget/RecyclerView;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;->bXo:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/support/v7/widget/RecyclerView;-><init>(Landroid/content/Context;)V

    .line 316
    new-instance v2, Landroid/support/v7/widget/GridLayoutManager;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;->bXo:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->getContext()Landroid/content/Context;

    move-result-object v3

    const/4 v4, 0x7

    invoke-direct {v2, v3, v4}, Landroid/support/v7/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v1, v2}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    const/4 v2, 0x2

    .line 317
    invoke-virtual {v1, v2}, Landroid/support/v7/widget/RecyclerView;->setOverScrollMode(I)V

    .line 318
    new-instance v2, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$b;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;->bXo:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;

    invoke-direct {v2, v3}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$b;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;)V

    .line 319
    iget-object v3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;->bXo:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;

    invoke-virtual {v2, v3}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$b;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    .line 320
    invoke-virtual {v1, v2}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 321
    iget-object v3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;->bXp:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 322
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;->bXq:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 323
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;->bXr:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 325
    :cond_1
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;->notifyDataSetChanged()V

    return-void
.end method

.method public u(ILjava/lang/String;)V
    .locals 1

    .line 336
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;->bXr:Ljava/util/List;

    invoke-interface {v0, p1, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

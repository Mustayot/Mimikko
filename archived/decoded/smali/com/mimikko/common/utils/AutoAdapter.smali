.class public Lcom/mimikko/common/utils/AutoAdapter;
.super Lcom/chad/library/adapter/base/BaseQuickAdapter;
.source "AutoAdapter.java"

# interfaces
.implements Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemChildClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/common/utils/AutoAdapter$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/chad/library/adapter/base/BaseQuickAdapter<",
        "TT;",
        "Lcom/chad/library/adapter/base/BaseViewHolder;",
        ">;",
        "Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemChildClickListener;"
    }
.end annotation


# instance fields
.field private bLP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ldef/ij<",
            "Ljava/util/Map$Entry<",
            "TT;",
            "Landroid/view/View;",
            ">;>;>;"
        }
    .end annotation
.end field

.field private bLQ:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ldef/ij<",
            "Ljava/util/Map$Entry<",
            "TT;",
            "Landroid/view/View;",
            ">;>;>;"
        }
    .end annotation
.end field

.field private bLR:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ldef/is<",
            "TT;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(ILjava/util/List;)V
    .locals 0
    .param p2    # Ljava/util/List;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    .line 31
    invoke-direct {p0, p1, p2}, Lcom/chad/library/adapter/base/BaseQuickAdapter;-><init>(ILjava/util/List;)V

    const/4 p1, 0x0

    .line 32
    invoke-virtual {p0, p1}, Lcom/mimikko/common/utils/AutoAdapter;->setEnableLoadMore(Z)V

    .line 33
    invoke-virtual {p0, p0}, Lcom/mimikko/common/utils/AutoAdapter;->setOnItemChildClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemChildClickListener;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/common/utils/AutoAdapter;Ljava/util/Map;)Ljava/util/Map;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/common/utils/AutoAdapter;->bLP:Ljava/util/Map;

    return-object p1
.end method

.method private static synthetic a(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;Ljava/util/Map$Entry;)V
    .locals 1

    .line 39
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldef/is;

    invoke-interface {p2, p1}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p0, v0, p1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    return-void
.end method

.method private static synthetic a(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/util/Map$Entry;)V
    .locals 0

    .line 45
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/chad/library/adapter/base/BaseViewHolder;->addOnClickListener(I)Lcom/chad/library/adapter/base/BaseViewHolder;

    return-void
.end method

.method private static synthetic a(Ljava/lang/Object;Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/util/Map$Entry;)V
    .locals 2

    .line 42
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/ij;

    new-instance v1, Ljava/util/AbstractMap$SimpleEntry;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    invoke-direct {v1, p0, p1}, Ljava/util/AbstractMap$SimpleEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ldef/ij;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method private static synthetic a(Landroid/view/View;Ljava/util/Map$Entry;)Z
    .locals 0

    .line 51
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result p0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic b(Lcom/mimikko/common/utils/AutoAdapter;Ljava/util/Map;)Ljava/util/Map;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/common/utils/AutoAdapter;->bLQ:Ljava/util/Map;

    return-object p1
.end method

.method static synthetic c(Lcom/mimikko/common/utils/AutoAdapter;Ljava/util/Map;)Ljava/util/Map;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/common/utils/AutoAdapter;->bLR:Ljava/util/Map;

    return-object p1
.end method

.method public static synthetic lambda$9lYfFrRLCXsyUAyUwr_m8WB4N6I(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;Ljava/util/Map$Entry;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/mimikko/common/utils/AutoAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;Ljava/util/Map$Entry;)V

    return-void
.end method

.method public static synthetic lambda$WNt7YySYZLDM_2uCF1FtLWymIb4(Landroid/view/View;Ljava/util/Map$Entry;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/common/utils/AutoAdapter;->a(Landroid/view/View;Ljava/util/Map$Entry;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$p-YbB-ONM-tjI96La_tQn-bjIvU(Ljava/lang/Object;Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/util/Map$Entry;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/mimikko/common/utils/AutoAdapter;->a(Ljava/lang/Object;Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/util/Map$Entry;)V

    return-void
.end method

.method public static synthetic lambda$pXkPtGWyVYfzR6UB6GDFcbhEOxE(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/util/Map$Entry;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/common/utils/AutoAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/util/Map$Entry;)V

    return-void
.end method


# virtual methods
.method protected convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chad/library/adapter/base/BaseViewHolder;",
            "TT;)V"
        }
    .end annotation

    .line 38
    iget-object v0, p0, Lcom/mimikko/common/utils/AutoAdapter;->bLR:Ljava/util/Map;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/common/utils/AutoAdapter;->bLR:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 39
    iget-object v0, p0, Lcom/mimikko/common/utils/AutoAdapter;->bLR:Ljava/util/Map;

    invoke-static {v0}, Ldef/ib;->i(Ljava/util/Map;)Ldef/ib;

    move-result-object v0

    new-instance v1, Lcom/mimikko/common/utils/-$$Lambda$AutoAdapter$9lYfFrRLCXsyUAyUwr_m8WB4N6I;

    invoke-direct {v1, p1, p2}, Lcom/mimikko/common/utils/-$$Lambda$AutoAdapter$9lYfFrRLCXsyUAyUwr_m8WB4N6I;-><init>(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ldef/ib;->f(Ldef/ij;)V

    .line 41
    :cond_0
    iget-object v0, p0, Lcom/mimikko/common/utils/AutoAdapter;->bLQ:Ljava/util/Map;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimikko/common/utils/AutoAdapter;->bLQ:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 42
    iget-object v0, p0, Lcom/mimikko/common/utils/AutoAdapter;->bLQ:Ljava/util/Map;

    invoke-static {v0}, Ldef/ib;->i(Ljava/util/Map;)Ldef/ib;

    move-result-object v0

    new-instance v1, Lcom/mimikko/common/utils/-$$Lambda$AutoAdapter$p-YbB-ONM-tjI96La_tQn-bjIvU;

    invoke-direct {v1, p2, p1}, Lcom/mimikko/common/utils/-$$Lambda$AutoAdapter$p-YbB-ONM-tjI96La_tQn-bjIvU;-><init>(Ljava/lang/Object;Lcom/chad/library/adapter/base/BaseViewHolder;)V

    invoke-virtual {v0, v1}, Ldef/ib;->f(Ldef/ij;)V

    .line 44
    :cond_1
    iget-object p2, p0, Lcom/mimikko/common/utils/AutoAdapter;->bLP:Ljava/util/Map;

    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/mimikko/common/utils/AutoAdapter;->bLP:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_2

    .line 45
    iget-object p2, p0, Lcom/mimikko/common/utils/AutoAdapter;->bLP:Ljava/util/Map;

    invoke-static {p2}, Ldef/ib;->i(Ljava/util/Map;)Ldef/ib;

    move-result-object p2

    new-instance v0, Lcom/mimikko/common/utils/-$$Lambda$AutoAdapter$pXkPtGWyVYfzR6UB6GDFcbhEOxE;

    invoke-direct {v0, p1}, Lcom/mimikko/common/utils/-$$Lambda$AutoAdapter$pXkPtGWyVYfzR6UB6GDFcbhEOxE;-><init>(Lcom/chad/library/adapter/base/BaseViewHolder;)V

    invoke-virtual {p2, v0}, Ldef/ib;->f(Ldef/ij;)V

    :cond_2
    return-void
.end method

.method public onItemChildClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 1

    .line 51
    iget-object p1, p0, Lcom/mimikko/common/utils/AutoAdapter;->bLP:Ljava/util/Map;

    invoke-static {p1}, Ldef/ib;->i(Ljava/util/Map;)Ldef/ib;

    move-result-object p1

    new-instance v0, Lcom/mimikko/common/utils/-$$Lambda$AutoAdapter$WNt7YySYZLDM_2uCF1FtLWymIb4;

    invoke-direct {v0, p2}, Lcom/mimikko/common/utils/-$$Lambda$AutoAdapter$WNt7YySYZLDM_2uCF1FtLWymIb4;-><init>(Landroid/view/View;)V

    invoke-virtual {p1, v0}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object p1

    invoke-virtual {p1}, Ldef/ib;->vf()Ldef/hv;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ldef/hv;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    if-eqz p1, :cond_0

    .line 53
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/ij;

    new-instance v0, Ljava/util/AbstractMap$SimpleEntry;

    invoke-virtual {p0, p3}, Lcom/mimikko/common/utils/AutoAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p3

    invoke-direct {v0, p3, p2}, Ljava/util/AbstractMap$SimpleEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p1, v0}, Ldef/ij;->accept(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

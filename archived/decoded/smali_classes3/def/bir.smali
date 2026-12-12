.class public Ldef/bir;
.super Landroid/support/v7/widget/RecyclerView$Adapter;
.source "PreferenceAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bir$a;,
        Ldef/bir$b;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/support/v7/widget/RecyclerView$Adapter<",
        "Ldef/biu;",
        ">;"
    }
.end annotation


# static fields
.field private static final cWQ:I = -0x2

.field public static final cWR:I = -0x3


# instance fields
.field private cWS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/bir$a;",
            ">;"
        }
    .end annotation
.end field

.field private cWT:Ldef/bir$a;

.field private cWU:Landroid/view/View;

.field private cWV:Ldef/bir$b;

.field private chC:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/bit;",
            ">;"
        }
    .end annotation
.end field

.field private mHeaderView:Landroid/view/View;

.field private mLayoutInflater:Landroid/view/LayoutInflater;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 1
    .param p2    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ldef/bit;",
            ">;)V"
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$Adapter;-><init>()V

    .line 28
    new-instance v0, Ldef/bir$a;

    invoke-direct {v0}, Ldef/bir$a;-><init>()V

    iput-object v0, p0, Ldef/bir;->cWT:Ldef/bir$a;

    .line 36
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Ldef/bir;->mLayoutInflater:Landroid/view/LayoutInflater;

    .line 37
    iput-object p2, p0, Ldef/bir;->chC:Ljava/util/List;

    .line 38
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ldef/bir;->cWS:Ljava/util/List;

    .line 39
    invoke-direct {p0}, Ldef/bir;->auJ()V

    return-void
.end method

.method private a(Ldef/bit;Ldef/bir$a;)Ldef/bir$a;
    .locals 1

    if-eqz p2, :cond_0

    goto :goto_0

    .line 47
    :cond_0
    new-instance p2, Ldef/bir$a;

    invoke-direct {p2}, Ldef/bir$a;-><init>()V

    .line 48
    :goto_0
    iget v0, p1, Ldef/bit;->cXj:I

    invoke-static {p2, v0}, Ldef/bir$a;->a(Ldef/bir$a;I)I

    .line 49
    iget v0, p1, Ldef/bit;->cWW:I

    invoke-static {p2, v0}, Ldef/bir$a;->b(Ldef/bir$a;I)I

    .line 50
    iget p1, p1, Ldef/bit;->ze:I

    invoke-static {p2, p1}, Ldef/bir$a;->c(Ldef/bir$a;I)I

    return-object p2
.end method

.method private a(Ldef/bit;)V
    .locals 2

    .line 55
    iget-object v0, p0, Ldef/bir;->cWT:Ldef/bir$a;

    invoke-direct {p0, p1, v0}, Ldef/bir;->a(Ldef/bit;Ldef/bir$a;)Ldef/bir$a;

    move-result-object p1

    .line 56
    iget-object v0, p0, Ldef/bir;->cWS:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 57
    iget-object p1, p0, Ldef/bir;->cWS:Ljava/util/List;

    new-instance v0, Ldef/bir$a;

    iget-object v1, p0, Ldef/bir;->cWT:Ldef/bir$a;

    invoke-direct {v0, v1}, Ldef/bir$a;-><init>(Ldef/bir$a;)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method private synthetic a(Ldef/biu;Landroid/view/View;)V
    .locals 1

    .line 134
    iget-object p2, p0, Ldef/bir;->cWV:Ldef/bir$b;

    if-eqz p2, :cond_0

    .line 135
    iget-object p2, p0, Ldef/bir;->cWV:Ldef/bir$b;

    iget-object v0, p1, Ldef/biu;->itemView:Landroid/view/View;

    invoke-virtual {p1}, Ldef/biu;->getLayoutPosition()I

    move-result p1

    invoke-interface {p2, v0, p1}, Ldef/bir$b;->onItemClick(Landroid/view/View;I)V

    :cond_0
    return-void
.end method

.method private auJ()V
    .locals 2

    .line 62
    iget-object v0, p0, Ldef/bir;->cWS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 63
    iget-object v0, p0, Ldef/bir;->chC:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/bit;

    .line 64
    invoke-direct {p0, v1}, Ldef/bir;->a(Ldef/bit;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static synthetic lambda$T7KB5ZfpF0ZaiYthJrrucPjUGzA(Ldef/bir;Ldef/biu;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ldef/bir;->a(Ldef/biu;Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public a(Ldef/bir$b;)V
    .locals 0

    .line 43
    iput-object p1, p0, Ldef/bir;->cWV:Ldef/bir$b;

    return-void
.end method

.method public a(Ldef/biu;I)V
    .locals 0

    .line 144
    invoke-virtual {p0, p2}, Ldef/bir;->og(I)Ldef/bit;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 146
    invoke-virtual {p2, p1}, Ldef/bit;->a(Ldef/biu;)V

    :cond_0
    return-void
.end method

.method public auK()V
    .locals 0

    .line 69
    invoke-direct {p0}, Ldef/bir;->auJ()V

    return-void
.end method

.method public auL()Z
    .locals 1

    .line 159
    iget-object v0, p0, Ldef/bir;->mHeaderView:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public ce(Landroid/view/View;)V
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 151
    iput-object p1, p0, Ldef/bir;->mHeaderView:Landroid/view/View;

    return-void
.end method

.method public cf(Landroid/view/View;)V
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 155
    iput-object p1, p0, Ldef/bir;->cWU:Landroid/view/View;

    return-void
.end method

.method public getItemCount()I
    .locals 2

    .line 75
    iget-object v0, p0, Ldef/bir;->mHeaderView:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 78
    :goto_0
    iget-object v1, p0, Ldef/bir;->cWU:Landroid/view/View;

    if-eqz v1, :cond_1

    add-int/lit8 v0, v0, 0x1

    .line 81
    :cond_1
    iget-object v1, p0, Ldef/bir;->chC:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public getItemViewType(I)I
    .locals 3

    .line 94
    iget-object v0, p0, Ldef/bir;->mHeaderView:Landroid/view/View;

    if-eqz v0, :cond_0

    if-nez p1, :cond_0

    const/4 p1, -0x2

    return p1

    .line 97
    :cond_0
    iget-object v0, p0, Ldef/bir;->cWU:Landroid/view/View;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ldef/bir;->getItemCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ne p1, v0, :cond_1

    const/4 p1, -0x3

    return p1

    .line 101
    :cond_1
    invoke-virtual {p0, p1}, Ldef/bir;->og(I)Ldef/bit;

    move-result-object p1

    .line 102
    iget-object v0, p0, Ldef/bir;->cWT:Ldef/bir$a;

    invoke-direct {p0, p1, v0}, Ldef/bir;->a(Ldef/bit;Ldef/bir$a;)Ldef/bir$a;

    move-result-object p1

    iput-object p1, p0, Ldef/bir;->cWT:Ldef/bir$a;

    .line 103
    iget-object p1, p0, Ldef/bir;->cWS:Ljava/util/List;

    iget-object v0, p0, Ldef/bir;->cWT:Ldef/bir$a;

    invoke-interface {p1, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_2

    return p1

    .line 107
    :cond_2
    iget-object p1, p0, Ldef/bir;->cWS:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    .line 108
    iget-object v0, p0, Ldef/bir;->cWS:Ljava/util/List;

    new-instance v1, Ldef/bir$a;

    iget-object v2, p0, Ldef/bir;->cWT:Ldef/bir$a;

    invoke-direct {v1, v2}, Ldef/bir$a;-><init>(Ldef/bir$a;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return p1
.end method

.method public n(Landroid/view/ViewGroup;I)Ldef/biu;
    .locals 3

    const/4 v0, -0x2

    if-ne p2, v0, :cond_0

    .line 116
    new-instance p1, Ldef/biu;

    iget-object p2, p0, Ldef/bir;->mHeaderView:Landroid/view/View;

    invoke-direct {p1, p2, v0}, Ldef/biu;-><init>(Landroid/view/View;I)V

    return-object p1

    :cond_0
    const/4 v0, -0x3

    if-ne p2, v0, :cond_1

    .line 118
    new-instance p1, Ldef/biu;

    iget-object p2, p0, Ldef/bir;->cWU:Landroid/view/View;

    invoke-direct {p1, p2, v0}, Ldef/biu;-><init>(Landroid/view/View;I)V

    return-object p1

    .line 121
    :cond_1
    iget-object v0, p0, Ldef/bir;->cWS:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldef/bir$a;

    .line 122
    invoke-static {p2}, Ldef/bir$a;->a(Ldef/bir$a;)I

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Ldef/bir;->mLayoutInflater:Landroid/view/LayoutInflater;

    .line 123
    invoke-static {p2}, Ldef/bir$a;->a(Ldef/bir$a;)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    goto :goto_0

    :cond_2
    new-instance v0, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    move-object p1, v0

    .line 124
    :goto_0
    sget v0, Ldef/bic$i;->widget_frame:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_4

    .line 126
    invoke-static {p2}, Ldef/bir$a;->b(Ldef/bir$a;)I

    move-result v1

    if-eqz v1, :cond_3

    .line 127
    iget-object v1, p0, Ldef/bir;->mLayoutInflater:Landroid/view/LayoutInflater;

    invoke-static {p2}, Ldef/bir$a;->b(Ldef/bir$a;)I

    move-result v2

    invoke-virtual {v1, v2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    goto :goto_1

    .line 128
    :cond_3
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-nez v1, :cond_4

    const/16 v1, 0x8

    .line 129
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 132
    :cond_4
    :goto_1
    new-instance v0, Ldef/biu;

    invoke-direct {v0, p1}, Ldef/biu;-><init>(Landroid/view/View;)V

    .line 133
    new-instance v1, Ldef/-$$Lambda$bir$T7KB5ZfpF0ZaiYthJrrucPjUGzA;

    invoke-direct {v1, p0, v0}, Ldef/-$$Lambda$bir$T7KB5ZfpF0ZaiYthJrrucPjUGzA;-><init>(Ldef/bir;Ldef/biu;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 138
    invoke-static {p2}, Ldef/bir$a;->c(Ldef/bir$a;)I

    move-result p1

    invoke-virtual {v0, p1}, Ldef/biu;->lG(I)V

    return-object v0
.end method

.method public og(I)Ldef/bit;
    .locals 1

    .line 86
    iget-object v0, p0, Ldef/bir;->mHeaderView:Landroid/view/View;

    if-eqz v0, :cond_0

    add-int/lit8 p1, p1, -0x1

    :cond_0
    if-ltz p1, :cond_1

    .line 89
    iget-object v0, p0, Ldef/bir;->chC:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_1

    iget-object v0, p0, Ldef/bir;->chC:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bit;

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public synthetic onBindViewHolder(Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 19
    check-cast p1, Ldef/biu;

    invoke-virtual {p0, p1, p2}, Ldef/bir;->a(Ldef/biu;I)V

    return-void
.end method

.method public synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroid/support/v7/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 19
    invoke-virtual {p0, p1, p2}, Ldef/bir;->n(Landroid/view/ViewGroup;I)Ldef/biu;

    move-result-object p1

    return-object p1
.end method

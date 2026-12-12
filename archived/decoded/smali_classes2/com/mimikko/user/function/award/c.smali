.class public Lcom/mimikko/user/function/award/c;
.super Landroid/support/v7/widget/RecyclerView$Adapter;
.source "RewardAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/user/function/award/c$a;,
        Lcom/mimikko/user/function/award/c$b;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/support/v7/widget/RecyclerView$Adapter<",
        "Lcom/mimikko/user/function/award/c$b;",
        ">;"
    }
.end annotation


# instance fields
.field private cCD:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/user/function/award/e;",
            ">;"
        }
    .end annotation
.end field

.field private dmj:I

.field private dmr:Lcom/mimikko/user/function/award/c$a;

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 30
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$Adapter;-><init>()V

    .line 26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/award/c;->cCD:Ljava/util/List;

    .line 31
    iput-object p1, p0, Lcom/mimikko/user/function/award/c;->mContext:Landroid/content/Context;

    return-void
.end method

.method private synthetic a(Lcom/mimikko/user/function/award/c$b;Landroid/view/View;)V
    .locals 0

    .line 41
    iget-object p2, p0, Lcom/mimikko/user/function/award/c;->dmr:Lcom/mimikko/user/function/award/c$a;

    if-eqz p2, :cond_0

    .line 42
    iget-object p2, p0, Lcom/mimikko/user/function/award/c;->dmr:Lcom/mimikko/user/function/award/c$a;

    invoke-virtual {p1}, Lcom/mimikko/user/function/award/c$b;->getLayoutPosition()I

    move-result p1

    invoke-interface {p2, p0, p1}, Lcom/mimikko/user/function/award/c$a;->onItemClick(Lcom/mimikko/user/function/award/c;I)V

    :cond_0
    return-void
.end method

.method public static synthetic lambda$76FZnTMYl2iK0xWUK4nlhoixqBY(Lcom/mimikko/user/function/award/c;Lcom/mimikko/user/function/award/c$b;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/award/c;->a(Lcom/mimikko/user/function/award/c$b;Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/user/function/award/c$a;)V
    .locals 0

    .line 87
    iput-object p1, p0, Lcom/mimikko/user/function/award/c;->dmr:Lcom/mimikko/user/function/award/c$a;

    return-void
.end method

.method public a(Lcom/mimikko/user/function/award/c$b;I)V
    .locals 8

    .line 50
    iget-object v0, p0, Lcom/mimikko/user/function/award/c;->cCD:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/user/function/award/e;

    .line 51
    iget-object v0, p1, Lcom/mimikko/user/function/award/c$b;->chw:Landroid/widget/TextView;

    iget-object v1, p2, Lcom/mimikko/user/function/award/e;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 52
    iget-boolean v0, p2, Lcom/mimikko/user/function/award/e;->exchanged:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/mimikko/user/function/award/c;->dmj:I

    iget v1, p2, Lcom/mimikko/user/function/award/e;->progress:I

    if-lt v0, v1, :cond_0

    .line 53
    iget-object p1, p1, Lcom/mimikko/user/function/award/c$b;->dms:Landroid/support/v7/widget/AppCompatImageView;

    sget p2, Lcom/mimikko/user/b$h;->ic_my_reward_success:I

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/AppCompatImageView;->setImageResource(I)V

    goto :goto_0

    .line 55
    :cond_0
    iget-object v0, p2, Lcom/mimikko/user/function/award/e;->cover:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 56
    iget-object v0, p0, Lcom/mimikko/user/function/award/c;->mContext:Landroid/content/Context;

    const/high16 v1, 0x41f00000    # 30.0f

    invoke-static {v0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v7

    .line 57
    invoke-static {}, Ldef/bid;->auF()Ldef/bid;

    move-result-object v2

    iget-object v3, p0, Lcom/mimikko/user/function/award/c;->mContext:Landroid/content/Context;

    iget-object v4, p2, Lcom/mimikko/user/function/award/e;->cover:Ljava/lang/String;

    iget-object v5, p1, Lcom/mimikko/user/function/award/c$b;->dms:Landroid/support/v7/widget/AppCompatImageView;

    move v6, v7

    .line 58
    invoke-virtual/range {v2 .. v7}, Ldef/bid;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;II)V

    :cond_1
    :goto_0
    return-void
.end method

.method public bA(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/user/function/award/e;",
            ">;)V"
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lcom/mimikko/user/function/award/c;->cCD:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 70
    iget-object v0, p0, Lcom/mimikko/user/function/award/c;->cCD:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 71
    invoke-virtual {p0}, Lcom/mimikko/user/function/award/c;->notifyDataSetChanged()V

    return-void
.end method

.method public getData()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/user/function/award/e;",
            ">;"
        }
    .end annotation

    .line 82
    iget-object v0, p0, Lcom/mimikko/user/function/award/c;->cCD:Ljava/util/List;

    return-object v0
.end method

.method public getItemCount()I
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/mimikko/user/function/award/c;->cCD:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/award/c;->cCD:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_0
    return v0
.end method

.method public oQ(I)V
    .locals 0

    .line 91
    iput p1, p0, Lcom/mimikko/user/function/award/c;->dmj:I

    return-void
.end method

.method public oT(I)Lcom/mimikko/user/function/award/e;
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/mimikko/user/function/award/c;->cCD:Ljava/util/List;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/mimikko/user/function/award/c;->cCD:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 76
    iget-object v0, p0, Lcom/mimikko/user/function/award/c;->cCD:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/award/e;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public synthetic onBindViewHolder(Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 23
    check-cast p1, Lcom/mimikko/user/function/award/c$b;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/function/award/c;->a(Lcom/mimikko/user/function/award/c$b;I)V

    return-void
.end method

.method public synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroid/support/v7/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 23
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/function/award/c;->p(Landroid/view/ViewGroup;I)Lcom/mimikko/user/function/award/c$b;

    move-result-object p1

    return-object p1
.end method

.method public p(Landroid/view/ViewGroup;I)Lcom/mimikko/user/function/award/c$b;
    .locals 3

    .line 36
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/mimikko/user/b$l;->item_my_reward:I

    const/4 v1, 0x0

    .line 37
    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 38
    new-instance v0, Lcom/mimikko/user/function/award/c$b;

    invoke-direct {v0, p0, p2}, Lcom/mimikko/user/function/award/c$b;-><init>(Lcom/mimikko/user/function/award/c;Landroid/view/View;)V

    .line 39
    iget-object v1, v0, Lcom/mimikko/user/function/award/c$b;->dms:Landroid/support/v7/widget/AppCompatImageView;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v2, Lcom/mimikko/user/b$h;->ic_my_reward_bg:I

    invoke-static {p1, v2}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/support/v7/widget/AppCompatImageView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 40
    new-instance p1, Lcom/mimikko/user/function/award/-$$Lambda$c$76FZnTMYl2iK0xWUK4nlhoixqBY;

    invoke-direct {p1, p0, v0}, Lcom/mimikko/user/function/award/-$$Lambda$c$76FZnTMYl2iK0xWUK4nlhoixqBY;-><init>(Lcom/mimikko/user/function/award/c;Lcom/mimikko/user/function/award/c$b;)V

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

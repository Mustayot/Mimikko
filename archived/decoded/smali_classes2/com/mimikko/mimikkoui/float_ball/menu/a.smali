.class public Lcom/mimikko/mimikkoui/float_ball/menu/a;
.super Landroid/support/v7/widget/RecyclerView$Adapter;
.source "FloatMenuAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/float_ball/menu/a$b;,
        Lcom/mimikko/mimikkoui/float_ball/menu/a$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/support/v7/widget/RecyclerView$Adapter<",
        "Lcom/mimikko/mimikkoui/float_ball/menu/a$a;",
        ">;"
    }
.end annotation


# instance fields
.field cht:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/float_ball/menu/b;",
            ">;"
        }
    .end annotation
.end field

.field chu:Lcom/mimikko/mimikkoui/float_ball/menu/a$b;

.field context:Landroid/content/Context;

.field enabled:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;Z)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/float_ball/menu/b;",
            ">;Z)V"
        }
    .end annotation

    .line 30
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$Adapter;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/a;->context:Landroid/content/Context;

    .line 32
    iput-object p2, p0, Lcom/mimikko/mimikkoui/float_ball/menu/a;->cht:Ljava/util/List;

    .line 33
    iput-boolean p3, p0, Lcom/mimikko/mimikkoui/float_ball/menu/a;->enabled:Z

    return-void
.end method

.method private synthetic a(Lcom/mimikko/mimikkoui/float_ball/menu/b;ILandroid/view/View;)V
    .locals 0

    .line 50
    iget-object p3, p0, Lcom/mimikko/mimikkoui/float_ball/menu/a;->chu:Lcom/mimikko/mimikkoui/float_ball/menu/a$b;

    if-eqz p3, :cond_0

    .line 51
    iget-object p3, p0, Lcom/mimikko/mimikkoui/float_ball/menu/a;->chu:Lcom/mimikko/mimikkoui/float_ball/menu/a$b;

    invoke-interface {p3, p1, p2}, Lcom/mimikko/mimikkoui/float_ball/menu/a$b;->onItemClick(Lcom/mimikko/mimikkoui/float_ball/menu/b;I)V

    :cond_0
    return-void
.end method

.method public static synthetic lambda$-gQzwFIWyRvIA-bOWbKyyBX6kQA(Lcom/mimikko/mimikkoui/float_ball/menu/a;Lcom/mimikko/mimikkoui/float_ball/menu/b;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/float_ball/menu/a;->a(Lcom/mimikko/mimikkoui/float_ball/menu/b;ILandroid/view/View;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/float_ball/menu/a$a;I)V
    .locals 4

    .line 45
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/a;->cht:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/float_ball/menu/b;

    .line 46
    iget-object v1, p1, Lcom/mimikko/mimikkoui/float_ball/menu/a$a;->chv:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/float_ball/menu/a;->context:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/float_ball/menu/b;->ahg()I

    move-result v3

    invoke-static {v2, v3}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 47
    iget-object v1, p1, Lcom/mimikko/mimikkoui/float_ball/menu/a$a;->chw:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/float_ball/menu/b;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 48
    iget-object v1, p1, Lcom/mimikko/mimikkoui/float_ball/menu/a$a;->itemView:Landroid/view/View;

    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/float_ball/menu/a;->enabled:Z

    invoke-virtual {v1, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 49
    iget-object p1, p1, Lcom/mimikko/mimikkoui/float_ball/menu/a$a;->itemView:Landroid/view/View;

    new-instance v1, Lcom/mimikko/mimikkoui/float_ball/menu/-$$Lambda$a$-gQzwFIWyRvIA-bOWbKyyBX6kQA;

    invoke-direct {v1, p0, v0, p2}, Lcom/mimikko/mimikkoui/float_ball/menu/-$$Lambda$a$-gQzwFIWyRvIA-bOWbKyyBX6kQA;-><init>(Lcom/mimikko/mimikkoui/float_ball/menu/a;Lcom/mimikko/mimikkoui/float_ball/menu/b;I)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/float_ball/menu/a$b;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/a;->chu:Lcom/mimikko/mimikkoui/float_ball/menu/a$b;

    return-void
.end method

.method public f(Landroid/view/ViewGroup;I)Lcom/mimikko/mimikkoui/float_ball/menu/a$a;
    .locals 2

    .line 38
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/mimikko/mimikkoui/float_ball/f$l;->item_float_menu:I

    const/4 v1, 0x0

    .line 39
    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 40
    new-instance p2, Lcom/mimikko/mimikkoui/float_ball/menu/a$a;

    invoke-direct {p2, p1}, Lcom/mimikko/mimikkoui/float_ball/menu/a$a;-><init>(Landroid/view/View;)V

    return-object p2
.end method

.method public getItemCount()I
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/a;->cht:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/a;->cht:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_0
    return v0
.end method

.method public synthetic onBindViewHolder(Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 20
    check-cast p1, Lcom/mimikko/mimikkoui/float_ball/menu/a$a;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/float_ball/menu/a;->a(Lcom/mimikko/mimikkoui/float_ball/menu/a$a;I)V

    return-void
.end method

.method public synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroid/support/v7/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 20
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/float_ball/menu/a;->f(Landroid/view/ViewGroup;I)Lcom/mimikko/mimikkoui/float_ball/menu/a$a;

    move-result-object p1

    return-object p1
.end method

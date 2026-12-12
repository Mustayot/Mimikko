.class public Lcom/mimikko/mimikkoui/note/adapter/a;
.super Landroid/support/v7/widget/RecyclerView$Adapter;
.source "NotePaperAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/note/adapter/a$b;,
        Lcom/mimikko/mimikkoui/note/adapter/a$c;,
        Lcom/mimikko/mimikkoui/note/adapter/a$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/support/v7/widget/RecyclerView$Adapter<",
        "Landroid/support/v7/widget/RecyclerView$ViewHolder;",
        ">;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "NotePaperAdapter"


# instance fields
.field private cht:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/bav;",
            ">;"
        }
    .end annotation
.end field

.field private final czh:I

.field private final czi:I

.field private czj:Lcom/mimikko/mimikkoui/note/adapter/a$b;

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ldef/bav;",
            ">;)V"
        }
    .end annotation

    .line 37
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$Adapter;-><init>()V

    const/4 v0, 0x1

    .line 27
    iput v0, p0, Lcom/mimikko/mimikkoui/note/adapter/a;->czh:I

    const/4 v0, 0x2

    .line 29
    iput v0, p0, Lcom/mimikko/mimikkoui/note/adapter/a;->czi:I

    .line 38
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/adapter/a;->mContext:Landroid/content/Context;

    .line 43
    iput-object p2, p0, Lcom/mimikko/mimikkoui/note/adapter/a;->cht:Ljava/util/List;

    return-void
.end method

.method private a(Lcom/mimikko/mimikkoui/note/adapter/a$a;I)V
    .locals 3

    .line 92
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/adapter/a;->cht:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldef/bav;

    .line 93
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/adapter/a;->mContext:Landroid/content/Context;

    iget-object v1, p2, Ldef/bav;->czv:Landroid/net/Uri;

    iget-object v2, p1, Lcom/mimikko/mimikkoui/note/adapter/a$a;->czk:Landroid/widget/ImageView;

    invoke-static {v0, v1, v2}, Ldef/bbb;->a(Landroid/content/Context;Landroid/net/Uri;Landroid/view/View;)V

    .line 94
    iget-object p1, p1, Lcom/mimikko/mimikkoui/note/adapter/a$a;->itemView:Landroid/view/View;

    new-instance v0, Lcom/mimikko/mimikkoui/note/adapter/-$$Lambda$a$x_39gq4y2anZs8-y-RdMKx3hngA;

    invoke-direct {v0, p0, p2}, Lcom/mimikko/mimikkoui/note/adapter/-$$Lambda$a$x_39gq4y2anZs8-y-RdMKx3hngA;-><init>(Lcom/mimikko/mimikkoui/note/adapter/a;Ldef/bav;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private a(Lcom/mimikko/mimikkoui/note/adapter/a$c;)V
    .locals 1

    .line 84
    iget-object p1, p1, Lcom/mimikko/mimikkoui/note/adapter/a$c;->itemView:Landroid/view/View;

    new-instance v0, Lcom/mimikko/mimikkoui/note/adapter/-$$Lambda$a$4UNUEC8AVt5iWVwHtHD_omPif6g;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/note/adapter/-$$Lambda$a$4UNUEC8AVt5iWVwHtHD_omPif6g;-><init>(Lcom/mimikko/mimikkoui/note/adapter/a;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private synthetic a(Ldef/bav;Landroid/view/View;)V
    .locals 1

    .line 95
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/adapter/a;->czj:Lcom/mimikko/mimikkoui/note/adapter/a$b;

    if-eqz p2, :cond_0

    .line 96
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/adapter/a;->czj:Lcom/mimikko/mimikkoui/note/adapter/a$b;

    const/4 v0, 0x0

    invoke-interface {p2, p1, v0}, Lcom/mimikko/mimikkoui/note/adapter/a$b;->a(Ldef/bav;Z)V

    :cond_0
    return-void
.end method

.method private synthetic bF(Landroid/view/View;)V
    .locals 2

    .line 85
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/adapter/a;->czj:Lcom/mimikko/mimikkoui/note/adapter/a$b;

    if-eqz p1, :cond_0

    .line 86
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/adapter/a;->czj:Lcom/mimikko/mimikkoui/note/adapter/a$b;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Lcom/mimikko/mimikkoui/note/adapter/a$b;->a(Ldef/bav;Z)V

    :cond_0
    return-void
.end method

.method public static synthetic lambda$4UNUEC8AVt5iWVwHtHD_omPif6g(Lcom/mimikko/mimikkoui/note/adapter/a;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/adapter/a;->bF(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$x_39gq4y2anZs8-y-RdMKx3hngA(Lcom/mimikko/mimikkoui/note/adapter/a;Ldef/bav;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/adapter/a;->a(Ldef/bav;Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/adapter/a;->cht:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItemViewType(I)I
    .locals 2

    .line 71
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/adapter/a;->cht:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bav;

    iget-object p1, p1, Ldef/bav;->id:Ljava/lang/String;

    const-wide/16 v0, -0x1

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x2

    return p1
.end method

.method public onBindViewHolder(Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V
    .locals 2
    .param p1    # Landroid/support/v7/widget/RecyclerView$ViewHolder;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "NotePaperAdapter"

    .line 61
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/adapter/a;->cht:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/bav;

    invoke-virtual {v1}, Ldef/bav;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    instance-of v0, p1, Lcom/mimikko/mimikkoui/note/adapter/a$c;

    if-eqz v0, :cond_0

    .line 63
    check-cast p1, Lcom/mimikko/mimikkoui/note/adapter/a$c;

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/adapter/a;->a(Lcom/mimikko/mimikkoui/note/adapter/a$c;)V

    goto :goto_0

    .line 64
    :cond_0
    instance-of v0, p1, Lcom/mimikko/mimikkoui/note/adapter/a$a;

    if-eqz v0, :cond_1

    .line 65
    check-cast p1, Lcom/mimikko/mimikkoui/note/adapter/a$a;

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/adapter/a;->a(Lcom/mimikko/mimikkoui/note/adapter/a$a;I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Landroid/support/v7/widget/RecyclerView$ViewHolder;
    .locals 2
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p2, v1, :cond_0

    .line 51
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/adapter/a;->mContext:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v1, Ldef/bbe$l;->item_note_paper_more:I

    invoke-virtual {p2, v1, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 52
    new-instance p2, Lcom/mimikko/mimikkoui/note/adapter/a$c;

    invoke-direct {p2, p0, p1}, Lcom/mimikko/mimikkoui/note/adapter/a$c;-><init>(Lcom/mimikko/mimikkoui/note/adapter/a;Landroid/view/View;)V

    return-object p2

    .line 54
    :cond_0
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/adapter/a;->mContext:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v1, Ldef/bbe$l;->item_note_paper:I

    invoke-virtual {p2, v1, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 55
    new-instance p2, Lcom/mimikko/mimikkoui/note/adapter/a$a;

    invoke-direct {p2, p0, p1}, Lcom/mimikko/mimikkoui/note/adapter/a$a;-><init>(Lcom/mimikko/mimikkoui/note/adapter/a;Landroid/view/View;)V

    return-object p2
.end method

.method public setOnPaperClickListener(Lcom/mimikko/mimikkoui/note/adapter/a$b;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/adapter/a;->czj:Lcom/mimikko/mimikkoui/note/adapter/a$b;

    return-void
.end method

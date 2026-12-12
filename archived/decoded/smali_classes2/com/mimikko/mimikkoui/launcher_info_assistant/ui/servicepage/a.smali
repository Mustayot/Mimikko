.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;
.super Landroid/support/v7/widget/RecyclerView$Adapter;
.source "ServiceCardAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/support/v7/widget/RecyclerView$Adapter<",
        "Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$a;",
        ">;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ServiceCardAdapter"

.field public static final cwy:Z = true

.field public static final cwz:I = -0x2


# instance fields
.field private chM:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;",
            ">;"
        }
    .end annotation
.end field

.field private cwA:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;

.field private cwB:I

.field private cwC:I

.field private mContext:Landroid/content/Context;

.field private mSpanCount:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 46
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$Adapter;-><init>()V

    .line 39
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->chM:Ljava/util/List;

    .line 47
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->mContext:Landroid/content/Context;

    .line 48
    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->eL(Landroid/content/Context;)Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->cwA:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;

    .line 49
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->cwA:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->getSpanCount()I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->mSpanCount:I

    const/high16 v0, 0x41000000    # 8.0f

    .line 50
    invoke-static {p1, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->cwB:I

    const/high16 v0, 0x40c00000    # 6.0f

    .line 51
    invoke-static {p1, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->cwC:I

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;)I
    .locals 0

    .line 32
    iget p0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->mSpanCount:I

    return p0
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;)I
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->b(Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;)I

    move-result p0

    return p0
.end method

.method private anA()V
    .locals 2

    const-string v0, "ServiceCardAdapter"

    const-string v1, "goCustomPage: "

    .line 116
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/serviceCard/edit"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;)I
    .locals 0

    .line 32
    iget p0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->cwB:I

    return p0
.end method

.method private b(Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;)I
    .locals 1
    .param p1    # Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 176
    iget p1, p1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->type:I

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->lY(I)Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;

    move-result-object p1

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;->getSpanCount()I

    move-result p1

    if-gtz p1, :cond_0

    .line 177
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->mSpanCount:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->mSpanCount:I

    div-int p1, v0, p1

    :goto_0
    return p1
.end method

.method private synthetic bA(Landroid/view/View;)V
    .locals 0

    .line 104
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->anA()V

    return-void
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;)I
    .locals 0

    .line 32
    iget p0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->cwC:I

    return p0
.end method

.method private lY(I)Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->cwA:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->lY(I)Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;

    move-result-object p1

    return-object p1
.end method

.method public static synthetic lambda$o1hJcHhDE8C9gP3CReueg_5wTUM(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->bA(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$a;I)V
    .locals 1

    .line 126
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->chM:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p2, v0, :cond_0

    .line 127
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->chM:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    .line 128
    iget v0, p2, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->type:I

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->lY(I)Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;

    move-result-object v0

    .line 129
    iget-object p1, p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$a;->cwG:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;

    invoke-interface {v0, p1, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;->a(Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;)V

    :cond_0
    return-void
.end method

.method public anB()Landroid/support/v7/widget/RecyclerView$ItemDecoration;
    .locals 3

    .line 197
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->mSpanCount:I

    .line 198
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->mContext:Landroid/content/Context;

    invoke-static {v1}, Ldef/bhm;->gs(Landroid/content/Context;)I

    move-result v1

    .line 199
    new-instance v2, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$2;

    invoke-direct {v2, p0, v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$2;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;II)V

    return-object v2
.end method

.method public anz()V
    .locals 13

    .line 55
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->cwA:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->anE()Ljava/util/List;

    move-result-object v0

    .line 56
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 57
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v6, v3

    const/4 v5, 0x0

    const/4 v7, 0x0

    :goto_0
    if-ge v5, v2, :cond_5

    .line 61
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    if-eqz v6, :cond_0

    .line 62
    invoke-virtual {v6, v8}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    const-string v8, "ServiceCardAdapter"

    .line 63
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "updateModels: skip filled Model="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v6}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    move-object v6, v3

    goto :goto_4

    .line 67
    :cond_0
    invoke-direct {p0, v8}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->b(Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;)I

    move-result v9

    add-int/2addr v9, v7

    .line 69
    iget v10, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->mSpanCount:I

    if-gt v9, v10, :cond_2

    .line 71
    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 72
    iget v7, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->mSpanCount:I

    if-ge v9, v7, :cond_1

    goto :goto_1

    :cond_1
    const/4 v9, 0x0

    :goto_1
    move v7, v9

    goto :goto_4

    :cond_2
    add-int/lit8 v9, v5, 0x1

    :goto_2
    if-ge v9, v2, :cond_4

    .line 75
    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    .line 76
    invoke-direct {p0, v10}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->b(Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;)I

    move-result v11

    add-int/2addr v11, v7

    .line 77
    iget v12, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->mSpanCount:I

    if-gt v11, v12, :cond_3

    .line 78
    invoke-interface {v1, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v6, v10

    goto :goto_3

    :cond_3
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 83
    :cond_4
    :goto_3
    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v7, 0x0

    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 87
    :cond_5
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->chM:Ljava/util/List;

    invoke-static {v0, v1}, Ldef/bgz;->d(Ljava/util/List;Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "ServiceCardAdapter"

    const-string v2, "updateModels mCardModels"

    .line 88
    invoke-static {v0, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->chM:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 90
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->chM:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 91
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->notifyDataSetChanged()V

    goto :goto_5

    :cond_6
    const-string v0, "ServiceCardAdapter"

    const-string v1, "updateModels same list, not need update"

    .line 93
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_5
    return-void
.end method

.method public getItemCount()I
    .locals 1

    .line 169
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->chM:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public getItemViewType(I)I
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->chM:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    const/4 p1, -0x2

    return p1

    .line 163
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->chM:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    iget p1, p1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->type:I

    return p1
.end method

.method public getLayoutManager()Landroid/support/v7/widget/RecyclerView$LayoutManager;
    .locals 3

    .line 182
    new-instance v0, Landroid/support/v7/widget/GridLayoutManager;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->mSpanCount:I

    invoke-direct {v0, v1, v2}, Landroid/support/v7/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    .line 183
    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$1;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$1;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/GridLayoutManager;->setSpanSizeLookup(Landroid/support/v7/widget/GridLayoutManager$SpanSizeLookup;)V

    return-object v0
.end method

.method public l(Landroid/view/ViewGroup;I)Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$a;
    .locals 2

    const/4 v0, -0x2

    if-eq p2, v0, :cond_0

    .line 108
    invoke-direct {p0, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->lY(I)Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;

    move-result-object p2

    .line 109
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-interface {p2, v0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;->c(Landroid/content/Context;Landroid/view/ViewGroup;)Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;

    move-result-object p1

    .line 110
    new-instance p2, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$a;

    invoke-direct {p2, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$a;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;)V

    return-object p2

    .line 102
    :cond_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Ldef/bak$l;->item_service_card_custom:I

    const/4 v1, 0x0

    .line 103
    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 104
    new-instance p2, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/-$$Lambda$a$o1hJcHhDE8C9gP3CReueg_5wTUM;

    invoke-direct {p2, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/-$$Lambda$a$o1hJcHhDE8C9gP3CReueg_5wTUM;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    new-instance p2, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$a;

    invoke-direct {p2, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$a;-><init>(Landroid/view/View;)V

    return-object p2
.end method

.method public lZ(I)Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 135
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->chM:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 138
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->chM:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    return-object p1
.end method

.method public ma(I)I
    .locals 5

    .line 144
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->chM:Ljava/util/List;

    const/4 v1, -0x1

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->chM:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    const/4 v0, 0x0

    .line 147
    :goto_0
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->chM:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 148
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->chM:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    .line 149
    iget v3, v2, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->type:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_1

    iget v2, v2, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->subType:I

    if-ne v2, p1, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, -0x1

    :goto_1
    return v0

    :cond_3
    :goto_2
    return v1
.end method

.method public synthetic onBindViewHolder(Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 32
    check-cast p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$a;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$a;I)V

    return-void
.end method

.method public synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroid/support/v7/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 32
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->l(Landroid/view/ViewGroup;I)Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$a;

    move-result-object p1

    return-object p1
.end method

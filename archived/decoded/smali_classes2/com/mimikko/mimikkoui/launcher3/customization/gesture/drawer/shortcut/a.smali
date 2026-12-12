.class public Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;
.super Landroid/support/v7/widget/RecyclerView$Adapter;
.source "ShortcutMenuAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$b;,
        Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$d;,
        Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$c;,
        Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$a;,
        Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$g;,
        Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$f;,
        Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$e;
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
.field private static final TAG:Ljava/lang/String; = "ShortcutMenuAdapter"

.field private static final cpe:I = 0x10

.field private static final cpf:I = 0xb


# instance fields
.field private cpg:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;",
            ">;"
        }
    .end annotation
.end field

.field private cph:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$c;

.field private cpi:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$d;

.field private cpj:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$b;

.field private cpk:Z

.field private cpl:I

.field private cpm:Z

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 48
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$Adapter;-><init>()V

    .line 37
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpg:Ljava/util/List;

    const/4 v0, 0x0

    .line 45
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpl:I

    return-void
.end method

.method private a(Landroid/support/v7/widget/RecyclerView$ViewHolder;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 235
    :cond_0
    iget-object v0, p1, Landroid/support/v7/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$a$EPodDDwCZJikI_ioZk1pz0VRf8o;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$a$EPodDDwCZJikI_ioZk1pz0VRf8o;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/support/v7/widget/RecyclerView$ViewHolder;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 242
    iget-object v0, p1, Landroid/support/v7/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$a$-QThimBApazXB1UhPXzndV5douc;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$a$-QThimBApazXB1UhPXzndV5douc;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/support/v7/widget/RecyclerView$ViewHolder;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 248
    instance-of v0, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$e;

    if-eqz v0, :cond_1

    .line 249
    move-object v0, p1

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$e;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$e;->cpr:Landroid/widget/ImageView;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$a$fmDTG5e9KCzVYlMRTirFMBW8qRU;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$a$fmDTG5e9KCzVYlMRTirFMBW8qRU;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/support/v7/widget/RecyclerView$ViewHolder;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 254
    :cond_1
    instance-of v0, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$f;

    if-eqz v0, :cond_2

    .line 255
    move-object v0, p1

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$f;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$f;->cpr:Landroid/widget/ImageView;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$a$0ibzH6jRpQksydCbH_dbEzIrmAo;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$a$0ibzH6jRpQksydCbH_dbEzIrmAo;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/support/v7/widget/RecyclerView$ViewHolder;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private synthetic a(Landroid/support/v7/widget/RecyclerView$ViewHolder;Landroid/view/View;)V
    .locals 1

    .line 256
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpj:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$b;

    if-eqz v0, :cond_0

    .line 257
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpj:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$b;

    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p1

    invoke-interface {v0, p0, p2, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$b;->onItemClickDelete(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/view/View;I)V

    :cond_0
    return-void
.end method

.method private akK()V
    .locals 3

    .line 202
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->akL()Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    move-result-object v0

    .line 204
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->aks()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpg:Ljava/util/List;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->aD(Ljava/util/List;)I

    move-result v1

    const/16 v2, 0x10

    if-ge v1, v2, :cond_0

    if-nez v0, :cond_1

    .line 206
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpg:Ljava/util/List;

    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->alm()Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->ep(Landroid/content/Context;)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 207
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpg:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->notifyItemInserted(I)V

    goto :goto_0

    :cond_0
    if-eqz v0, :cond_1

    .line 210
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpg:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 211
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpg:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    .line 212
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpg:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 213
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->notifyItemRemoved(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private akL()Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;
    .locals 3

    .line 220
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpg:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 221
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 222
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    .line 223
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->alj()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method private synthetic b(Landroid/support/v7/widget/RecyclerView$ViewHolder;Landroid/view/View;)V
    .locals 1

    .line 250
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpj:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$b;

    if-eqz v0, :cond_0

    .line 251
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpj:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$b;

    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p1

    invoke-interface {v0, p0, p2, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$b;->onItemClickDelete(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/view/View;I)V

    :cond_0
    return-void
.end method

.method private synthetic c(Landroid/support/v7/widget/RecyclerView$ViewHolder;Landroid/view/View;)V
    .locals 1

    .line 243
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cph:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$c;

    if-eqz v0, :cond_0

    .line 244
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cph:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$c;

    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p1

    invoke-interface {v0, p0, p2, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$c;->onItemClick(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/view/View;I)V

    :cond_0
    return-void
.end method

.method private synthetic d(Landroid/support/v7/widget/RecyclerView$ViewHolder;Landroid/view/View;)Z
    .locals 1

    .line 236
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpi:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$d;

    if-eqz v0, :cond_0

    .line 237
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpi:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$d;

    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p1

    invoke-interface {v0, p0, p2, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$d;->onItemLongClick(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/view/View;I)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public static synthetic lambda$-QThimBApazXB1UhPXzndV5douc(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/support/v7/widget/RecyclerView$ViewHolder;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->c(Landroid/support/v7/widget/RecyclerView$ViewHolder;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$0ibzH6jRpQksydCbH_dbEzIrmAo(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/support/v7/widget/RecyclerView$ViewHolder;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->a(Landroid/support/v7/widget/RecyclerView$ViewHolder;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$EPodDDwCZJikI_ioZk1pz0VRf8o(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/support/v7/widget/RecyclerView$ViewHolder;Landroid/view/View;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->d(Landroid/support/v7/widget/RecyclerView$ViewHolder;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$fmDTG5e9KCzVYlMRTirFMBW8qRU(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/support/v7/widget/RecyclerView$ViewHolder;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->b(Landroid/support/v7/widget/RecyclerView$ViewHolder;Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public a(ILcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;)V
    .locals 2
    .param p2    # Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    if-ltz p1, :cond_3

    .line 159
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpg:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 162
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpg:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    if-eqz v0, :cond_2

    .line 164
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 167
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpg:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 168
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpg:Ljava/util/List;

    invoke-interface {v0, p1, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 169
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->akK()V

    .line 170
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->notifyItemChanged(I)V

    .line 171
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->akJ()V

    :cond_2
    return-void

    :cond_3
    :goto_0
    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$b;)V
    .locals 0

    .line 188
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpj:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$b;

    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$c;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cph:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$c;

    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$d;)V
    .locals 0

    .line 184
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpi:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$d;

    return-void
.end method

.method public aB(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 134
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpl:I

    .line 135
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 136
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 137
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    .line 138
    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpl:I

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->getSpan()I

    move-result v3

    add-int/2addr v2, v3

    iput v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpl:I

    .line 139
    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpl:I

    const/16 v3, 0x10

    if-le v2, v3, :cond_0

    .line 140
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 141
    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpl:I

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->getSpan()I

    move-result v1

    sub-int/2addr v2, v1

    iput v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpl:I

    goto :goto_0

    .line 144
    :cond_1
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$a;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpg:Ljava/util/List;

    invoke-direct {v0, p0, v1, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$a;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Ljava/util/List;Ljava/util/List;)V

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/support/v7/util/DiffUtil;->calculateDiff(Landroid/support/v7/util/DiffUtil$Callback;Z)Landroid/support/v7/util/DiffUtil$DiffResult;

    move-result-object v0

    .line 146
    invoke-virtual {v0, p0}, Landroid/support/v7/util/DiffUtil$DiffResult;->dispatchUpdatesTo(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 147
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpg:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 148
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpg:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public afS()Z
    .locals 1

    .line 264
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpm:Z

    return v0
.end method

.method akJ()V
    .locals 4

    .line 192
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 193
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpg:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    .line 194
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->alg()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 195
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 198
    :cond_1
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->alm()Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v2, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->f(Landroid/content/Context;Ljava/util/List;)V

    return-void
.end method

.method public aks()Z
    .locals 1

    .line 113
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpk:Z

    return v0
.end method

.method public getData()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;",
            ">;"
        }
    .end annotation

    .line 176
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpg:Ljava/util/List;

    return-object v0
.end method

.method public getItemCount()I
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpg:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItemViewType(I)I
    .locals 1

    .line 100
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->lB(I)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 102
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->getItemType()I

    move-result p1

    return p1

    .line 104
    :cond_0
    invoke-super {p0, p1}, Landroid/support/v7/widget/RecyclerView$Adapter;->getItemViewType(I)I

    move-result p1

    return p1
.end method

.method public lB(I)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    if-ltz p1, :cond_0

    .line 127
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpg:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 128
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpg:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public onBindViewHolder(Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V
    .locals 5

    const-string v0, "ShortcutMenuAdapter"

    .line 74
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onBindViewHolder: position="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpg:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    .line 76
    instance-of v0, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$e;

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    .line 77
    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$e;

    .line 78
    iget-object v0, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$e;->cpq:Landroid/widget/ImageView;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->getIconResId()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 79
    iget-object v0, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$e;->cpq:Landroid/widget/ImageView;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->qF()I

    move-result v3

    invoke-static {v0, v3}, Ldef/bhs;->x(Landroid/view/View;I)V

    .line 80
    iget-object v0, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$e;->cpr:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->aks()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->alg()Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    const/16 v3, 0x8

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 81
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->alg()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 82
    iget-object v0, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$e;->cps:Landroid/widget/TextView;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->alf()Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->mContext:Landroid/content/Context;

    .line 83
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/android/launcher3/ba$f;->textColorBlackTint:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    goto :goto_1

    :cond_1
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->mContext:Landroid/content/Context;

    .line 84
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/android/launcher3/ba$f;->textColorWhite:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    .line 82
    :goto_1
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 85
    iget-object v0, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$e;->cps:Landroid/widget/TextView;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->getLabel()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 86
    iget-object p2, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$e;->cps:Landroid/widget/TextView;

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpm:Z

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    :cond_2
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 87
    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpm:Z

    if-eqz p2, :cond_3

    const/4 p2, 0x0

    goto :goto_2

    :cond_3
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->mContext:Landroid/content/Context;

    const/high16 v0, 0x41300000    # 11.0f

    invoke-static {p2, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p2

    .line 88
    :goto_2
    iget-object p1, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$e;->cpq:Landroid/widget/ImageView;

    invoke-virtual {p1, v2, p2, v2, v2}, Landroid/widget/ImageView;->setPadding(IIII)V

    goto :goto_3

    .line 90
    :cond_4
    instance-of v0, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$f;

    if-eqz v0, :cond_6

    .line 91
    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$f;

    .line 92
    iget-object v0, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$f;->cpq:Landroid/widget/ImageView;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->getIconResId()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 93
    iget-object v0, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$f;->cpq:Landroid/widget/ImageView;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->qF()I

    move-result v3

    invoke-static {v0, v3}, Ldef/bhs;->x(Landroid/view/View;I)V

    .line 94
    iget-object p1, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$f;->cpr:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->aks()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->alg()Z

    move-result p2

    if-eqz p2, :cond_5

    const/4 v1, 0x0

    :cond_5
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_6
    :goto_3
    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Landroid/support/v7/widget/RecyclerView$ViewHolder;
    .locals 2

    .line 53
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->mContext:Landroid/content/Context;

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p2, v1, :cond_0

    .line 56
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v1, Lcom/android/launcher3/ba$m;->item_shortcut_menu_1x1:I

    .line 57
    invoke-virtual {p2, v1, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 58
    new-instance p2, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$e;

    invoke-direct {p2, p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$e;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/view/View;)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    if-ne p2, v1, :cond_1

    .line 60
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v1, Lcom/android/launcher3/ba$m;->item_shortcut_menu_1x2:I

    .line 61
    invoke-virtual {p2, v1, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 62
    new-instance p2, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$f;

    invoke-direct {p2, p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$f;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/view/View;)V

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    if-ne p2, v1, :cond_2

    .line 64
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v1, Lcom/android/launcher3/ba$m;->item_shorcut_menu_add_new:I

    .line 65
    invoke-virtual {p2, v1, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 66
    new-instance p2, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$g;

    invoke-direct {p2, p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$g;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/view/View;)V

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    .line 68
    :goto_0
    invoke-direct {p0, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->a(Landroid/support/v7/widget/RecyclerView$ViewHolder;)V

    return-object p2
.end method

.method public remove(I)V
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpg:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 153
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->notifyItemRemoved(I)V

    .line 154
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->akJ()V

    .line 155
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->akK()V

    return-void
.end method

.method public setEditting(Z)V
    .locals 1

    .line 117
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpk:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 120
    :cond_0
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpk:Z

    .line 121
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->notifyDataSetChanged()V

    .line 122
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->akK()V

    return-void
.end method

.method public setIsShowAppLabel(Z)V
    .locals 0

    .line 268
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->cpm:Z

    return-void
.end method

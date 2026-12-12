.class public Ldef/bcs;
.super Landroid/support/v7/widget/RecyclerView$Adapter;
.source "AlbumFolderAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bcs$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/support/v7/widget/RecyclerView$Adapter<",
        "Ldef/bcs$a;",
        ">;"
    }
.end annotation


# instance fields
.field private cFx:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;",
            ">;"
        }
    .end annotation
.end field

.field private cFz:Ldef/bcf;

.field private cGG:Landroid/content/res/ColorStateList;

.field private cGL:I

.field private mInflater:Landroid/view/LayoutInflater;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;Landroid/content/res/ColorStateList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;",
            ">;",
            "Landroid/content/res/ColorStateList;",
            ")V"
        }
    .end annotation

    .line 50
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$Adapter;-><init>()V

    const/high16 v0, 0x42a00000    # 80.0f

    .line 47
    invoke-static {v0}, Ldef/bcw;->dip2px(F)I

    move-result v0

    iput v0, p0, Ldef/bcs;->cGL:I

    .line 51
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Ldef/bcs;->mInflater:Landroid/view/LayoutInflater;

    .line 52
    iput-object p3, p0, Ldef/bcs;->cGG:Landroid/content/res/ColorStateList;

    .line 53
    iput-object p2, p0, Ldef/bcs;->cFx:Ljava/util/List;

    return-void
.end method

.method static synthetic a(Ldef/bcs;)Ldef/bcf;
    .locals 0

    .line 41
    iget-object p0, p0, Ldef/bcs;->cFz:Ldef/bcf;

    return-object p0
.end method

.method static synthetic b(Ldef/bcs;)Ljava/util/List;
    .locals 0

    .line 41
    iget-object p0, p0, Ldef/bcs;->cFx:Ljava/util/List;

    return-object p0
.end method


# virtual methods
.method public a(Ldef/bcs$a;I)V
    .locals 1

    .line 88
    invoke-virtual {p1}, Ldef/bcs$a;->getAdapterPosition()I

    move-result p2

    .line 89
    iget-object v0, p0, Ldef/bcs;->cFx:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    invoke-virtual {p1, p2}, Ldef/bcs$a;->a(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;)V

    return-void
.end method

.method public b(Ldef/bcf;)V
    .locals 0

    .line 57
    iput-object p1, p0, Ldef/bcs;->cFz:Ldef/bcf;

    return-void
.end method

.method public getItemCount()I
    .locals 1

    .line 94
    iget-object v0, p0, Ldef/bcs;->cFx:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/bcs;->cFx:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_0
    return v0
.end method

.method public m(Landroid/view/ViewGroup;I)Ldef/bcs$a;
    .locals 6

    .line 62
    new-instance p2, Ldef/bcs$a;

    iget-object v0, p0, Ldef/bcs;->mInflater:Landroid/view/LayoutInflater;

    sget v1, Ldef/bbg$k;->album_item_dialog_folder:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    iget v2, p0, Ldef/bcs;->cGL:I

    iget-object v3, p0, Ldef/bcs;->cGG:Landroid/content/res/ColorStateList;

    new-instance v4, Ldef/bcs$1;

    invoke-direct {v4, p0}, Ldef/bcs$1;-><init>(Ldef/bcs;)V

    const/4 v5, 0x0

    move-object v0, p2

    invoke-direct/range {v0 .. v5}, Ldef/bcs$a;-><init>(Landroid/view/View;ILandroid/content/res/ColorStateList;Ldef/bcf;Ldef/bcs$1;)V

    return-object p2
.end method

.method public synthetic onBindViewHolder(Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 41
    check-cast p1, Ldef/bcs$a;

    invoke-virtual {p0, p1, p2}, Ldef/bcs;->a(Ldef/bcs$a;I)V

    return-void
.end method

.method public synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroid/support/v7/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 41
    invoke-virtual {p0, p1, p2}, Ldef/bcs;->m(Landroid/view/ViewGroup;I)Ldef/bcs$a;

    move-result-object p1

    return-object p1
.end method

.class public Ldef/bcq;
.super Landroid/support/v7/widget/RecyclerView$Adapter;
.source "AlbumFileAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bcq$c;,
        Ldef/bcq$b;,
        Ldef/bcq$a;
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
.field private static final TYPE_IMAGE:I = 0x2

.field private static final TYPE_VIDEO:I = 0x3

.field private static final cGD:I = 0x1


# instance fields
.field private final cFQ:I

.field private cFz:Ldef/bcf;

.field private final cGE:I

.field private final cGF:Z

.field private final cGG:Landroid/content/res/ColorStateList;

.field private cGH:Ldef/bcf;

.field private cGI:Ldef/bce;

.field private cGl:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;"
        }
    .end annotation
.end field

.field private final mInflater:Landroid/view/LayoutInflater;


# direct methods
.method public constructor <init>(Landroid/content/Context;IZILandroid/content/res/ColorStateList;)V
    .locals 0

    .line 61
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$Adapter;-><init>()V

    .line 62
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Ldef/bcq;->mInflater:Landroid/view/LayoutInflater;

    .line 63
    iput-boolean p3, p0, Ldef/bcq;->cGF:Z

    .line 64
    iput p2, p0, Ldef/bcq;->cGE:I

    .line 65
    iput p4, p0, Ldef/bcq;->cFQ:I

    .line 66
    iput-object p5, p0, Ldef/bcq;->cGG:Landroid/content/res/ColorStateList;

    return-void
.end method


# virtual methods
.method public a(Ldef/bce;)V
    .locals 0

    .line 83
    iput-object p1, p0, Ldef/bcq;->cGI:Ldef/bce;

    return-void
.end method

.method public a(Ldef/bcf;)V
    .locals 0

    .line 75
    iput-object p1, p0, Ldef/bcq;->cGH:Ldef/bcf;

    return-void
.end method

.method public ah(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;)V"
        }
    .end annotation

    .line 70
    iput-object p1, p0, Ldef/bcq;->cGl:Ljava/util/List;

    .line 71
    invoke-super {p0}, Landroid/support/v7/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    return-void
.end method

.method public b(Ldef/bcf;)V
    .locals 0

    .line 79
    iput-object p1, p0, Ldef/bcq;->cFz:Ldef/bcf;

    return-void
.end method

.method public getItemCount()I
    .locals 2

    .line 88
    iget-boolean v0, p0, Ldef/bcq;->cGF:Z

    .line 89
    iget-object v1, p0, Ldef/bcq;->cGl:Ljava/util/List;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Ldef/bcq;->cGl:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v0, v1

    :goto_0
    return v0
.end method

.method public getItemViewType(I)I
    .locals 2

    const/4 v0, 0x2

    if-eqz p1, :cond_2

    .line 99
    iget-boolean v1, p0, Ldef/bcq;->cGF:Z

    if-eqz v1, :cond_0

    add-int/lit8 p1, p1, -0x1

    .line 100
    :cond_0
    iget-object v1, p0, Ldef/bcq;->cGl:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    .line 101
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->aqc()I

    move-result p1

    if-ne p1, v0, :cond_1

    const/4 v0, 0x3

    :cond_1
    return v0

    .line 96
    :cond_2
    iget-boolean p1, p0, Ldef/bcq;->cGF:Z

    if-eqz p1, :cond_3

    const/4 v0, 0x1

    :cond_3
    return v0
.end method

.method public onBindViewHolder(Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V
    .locals 1

    .line 139
    invoke-virtual {p0, p2}, Ldef/bcq;->getItemViewType(I)I

    move-result p2

    packed-switch p2, :pswitch_data_0

    .line 154
    move-object p2, p1

    check-cast p2, Ldef/bcq$c;

    .line 155
    iget-boolean v0, p0, Ldef/bcq;->cGF:Z

    goto :goto_0

    .line 145
    :pswitch_0
    move-object p2, p1

    check-cast p2, Ldef/bcq$b;

    .line 146
    iget-boolean v0, p0, Ldef/bcq;->cGF:Z

    .line 147
    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p1

    sub-int/2addr p1, v0

    .line 148
    iget-object v0, p0, Ldef/bcq;->cGl:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    .line 149
    invoke-virtual {p2, p1}, Ldef/bcq$b;->f(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V

    goto :goto_1

    .line 156
    :goto_0
    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p1

    sub-int/2addr p1, v0

    .line 157
    iget-object v0, p0, Ldef/bcq;->cGl:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    .line 158
    invoke-virtual {p2, p1}, Ldef/bcq$c;->f(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V

    :goto_1
    :pswitch_1
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Landroid/support/v7/widget/RecyclerView$ViewHolder;
    .locals 11

    const/4 v0, 0x0

    packed-switch p2, :pswitch_data_0

    .line 126
    new-instance p2, Ldef/bcq$c;

    iget-object v1, p0, Ldef/bcq;->mInflater:Landroid/view/LayoutInflater;

    sget v2, Ldef/bbg$k;->album_item_content_video:I

    invoke-virtual {v1, v2, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v4

    iget v5, p0, Ldef/bcq;->cGE:I

    iget-boolean v6, p0, Ldef/bcq;->cGF:Z

    iget v7, p0, Ldef/bcq;->cFQ:I

    iget-object v8, p0, Ldef/bcq;->cGG:Landroid/content/res/ColorStateList;

    iget-object v9, p0, Ldef/bcq;->cFz:Ldef/bcf;

    iget-object v10, p0, Ldef/bcq;->cGI:Ldef/bce;

    move-object v3, p2

    invoke-direct/range {v3 .. v10}, Ldef/bcq$c;-><init>(Landroid/view/View;IZILandroid/content/res/ColorStateList;Ldef/bcf;Ldef/bce;)V

    return-object p2

    .line 116
    :pswitch_0
    new-instance p2, Ldef/bcq$b;

    iget-object v1, p0, Ldef/bcq;->mInflater:Landroid/view/LayoutInflater;

    sget v2, Ldef/bbg$k;->album_item_content_image:I

    invoke-virtual {v1, v2, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    iget v3, p0, Ldef/bcq;->cGE:I

    iget-boolean v4, p0, Ldef/bcq;->cGF:Z

    iget v5, p0, Ldef/bcq;->cFQ:I

    iget-object v6, p0, Ldef/bcq;->cGG:Landroid/content/res/ColorStateList;

    iget-object v7, p0, Ldef/bcq;->cFz:Ldef/bcf;

    iget-object v8, p0, Ldef/bcq;->cGI:Ldef/bce;

    move-object v1, p2

    invoke-direct/range {v1 .. v8}, Ldef/bcq$b;-><init>(Landroid/view/View;IZILandroid/content/res/ColorStateList;Ldef/bcf;Ldef/bce;)V

    return-object p2

    .line 110
    :pswitch_1
    new-instance p2, Ldef/bcq$a;

    iget-object v1, p0, Ldef/bcq;->mInflater:Landroid/view/LayoutInflater;

    sget v2, Ldef/bbg$k;->album_item_content_button:I

    invoke-virtual {v1, v2, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iget v0, p0, Ldef/bcq;->cGE:I

    iget-boolean v1, p0, Ldef/bcq;->cGF:Z

    iget-object v2, p0, Ldef/bcq;->cGH:Ldef/bcf;

    invoke-direct {p2, p1, v0, v1, v2}, Ldef/bcq$a;-><init>(Landroid/view/View;IZLdef/bcf;)V

    return-object p2

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

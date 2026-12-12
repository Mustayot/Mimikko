.class public Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;
.super Landroid/support/v7/widget/Toolbar;
.source "AlbumToolbar.java"


# instance fields
.field cAh:Landroid/widget/ImageView;

.field cAi:Landroid/widget/TextView;

.field cGU:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 25
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 29
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 33
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/Toolbar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 35
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;->init(Landroid/content/Context;)V

    return-void
.end method

.method private init(Landroid/content/Context;)V
    .locals 3

    .line 39
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Ldef/bbg$k;->photo_toolbar:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 40
    sget v1, Ldef/bbg$h;->tv_album_title:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;->cAi:Landroid/widget/TextView;

    .line 41
    sget v1, Ldef/bbg$h;->iv_alblum_back:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;->cAh:Landroid/widget/ImageView;

    .line 42
    sget v1, Ldef/bbg$h;->iv_album_menu:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;->cGU:Landroid/widget/ImageView;

    .line 43
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;->addView(Landroid/view/View;)V

    .line 44
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/a;->fn(Landroid/content/Context;)I

    move-result p1

    invoke-virtual {p0, v2, p1, v2, v2}, Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;->setPadding(IIII)V

    return-void
.end method


# virtual methods
.method public getBackImageView()Landroid/widget/ImageView;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;->cAh:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getMenuImageView()Landroid/widget/ImageView;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;->cGU:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getTitleTextView()Landroid/widget/TextView;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/AlbumToolbar;->cAi:Landroid/widget/TextView;

    return-object v0
.end method

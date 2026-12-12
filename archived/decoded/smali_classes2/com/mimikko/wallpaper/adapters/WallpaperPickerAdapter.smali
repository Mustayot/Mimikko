.class public Lcom/mimikko/wallpaper/adapters/WallpaperPickerAdapter;
.super Lcom/chad/library/adapter/base/BaseQuickAdapter;
.source "WallpaperPickerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chad/library/adapter/base/BaseQuickAdapter<",
        "Lcom/mimikko/wallpaper/beans/Wallpaper;",
        "Lcom/chad/library/adapter/base/BaseViewHolder;",
        ">;"
    }
.end annotation


# static fields
.field private static final dxJ:I = 0x50


# instance fields
.field private height:I

.field private mContext:Landroid/content/Context;

.field private width:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 1
    .param p2    # Ljava/util/List;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/mimikko/wallpaper/beans/Wallpaper;",
            ">;)V"
        }
    .end annotation

    .line 31
    sget v0, Ldef/bmh$l;->item_wallpaper_full_preview:I

    invoke-direct {p0, v0, p2}, Lcom/chad/library/adapter/base/BaseQuickAdapter;-><init>(ILjava/util/List;)V

    .line 32
    iput-object p1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperPickerAdapter;->mContext:Landroid/content/Context;

    .line 33
    invoke-static {p1}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result p2

    iput p2, p0, Lcom/mimikko/wallpaper/adapters/WallpaperPickerAdapter;->width:I

    .line 34
    invoke-static {p1}, Ldef/bhk;->gm(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperPickerAdapter;->height:I

    return-void
.end method

.method private d(Lcom/mimikko/wallpaper/beans/Wallpaper;)Ljava/lang/String;
    .locals 3

    .line 47
    invoke-static {p1}, Ldef/bmo;->e(Lcom/mimikko/wallpaper/beans/Wallpaper;)Ljava/lang/String;

    move-result-object v0

    .line 48
    invoke-static {v0}, Ldef/bgw;->ii(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 49
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "file://"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 51
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/Wallpaper;->getUrl()Ljava/lang/String;

    move-result-object p1

    iget v0, p0, Lcom/mimikko/wallpaper/adapters/WallpaperPickerAdapter;->width:I

    iget v1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperPickerAdapter;->height:I

    const/16 v2, 0x50

    invoke-static {p1, v0, v1, v2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/c;->e(Ljava/lang/String;III)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/wallpaper/beans/Wallpaper;)V
    .locals 6

    .line 39
    invoke-direct {p0, p2}, Lcom/mimikko/wallpaper/adapters/WallpaperPickerAdapter;->d(Lcom/mimikko/wallpaper/beans/Wallpaper;)Ljava/lang/String;

    move-result-object v2

    .line 40
    sget p2, Ldef/bmh$i;->preview:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/github/chrisbanes/photoview/PhotoView;

    .line 41
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p2, v0}, Lcom/github/chrisbanes/photoview/PhotoView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 43
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperPickerAdapter;->mContext:Landroid/content/Context;

    sget p2, Ldef/bmh$i;->preview:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    move-object v3, p1

    check-cast v3, Landroid/widget/ImageView;

    iget v4, p0, Lcom/mimikko/wallpaper/adapters/WallpaperPickerAdapter;->width:I

    iget v5, p0, Lcom/mimikko/wallpaper/adapters/WallpaperPickerAdapter;->height:I

    invoke-virtual/range {v0 .. v5}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;II)V

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 24
    check-cast p2, Lcom/mimikko/wallpaper/beans/Wallpaper;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/wallpaper/adapters/WallpaperPickerAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/wallpaper/beans/Wallpaper;)V

    return-void
.end method

.class public Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.source "WallpaperListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
        "Lcom/mimikko/wallpaper/beans/Wallpaper;",
        ">;"
    }
.end annotation


# instance fields
.field private height:I

.field private width:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 23
    sget v0, Ldef/bmh$l;->item_wallpaper_preview:I

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(I)V

    .line 24
    iput-object p1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;->mContext:Landroid/content/Context;

    .line 25
    invoke-static {p1}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result p1

    div-int/lit8 p1, p1, 0x3

    iput p1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;->width:I

    .line 26
    iget p1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;->width:I

    int-to-double v0, p1

    const-wide v2, 0x3ffccccccccccccdL    # 1.8

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    double-to-int p1, v0

    iput p1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;->height:I

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/wallpaper/beans/Wallpaper;)V
    .locals 3

    .line 31
    invoke-virtual {p2}, Lcom/mimikko/wallpaper/beans/Wallpaper;->getUrl()Ljava/lang/String;

    move-result-object p2

    iget v0, p0, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;->width:I

    iget v1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;->height:I

    invoke-static {p2, v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/c;->j(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p2

    .line 32
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;->mContext:Landroid/content/Context;

    sget v2, Ldef/bmh$i;->preview:I

    invoke-virtual {p1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {v0, v1, p2, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 18
    check-cast p2, Lcom/mimikko/wallpaper/beans/Wallpaper;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/wallpaper/adapters/WallpaperListAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/wallpaper/beans/Wallpaper;)V

    return-void
.end method

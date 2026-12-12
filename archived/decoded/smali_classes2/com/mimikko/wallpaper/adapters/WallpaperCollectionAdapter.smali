.class public Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.source "WallpaperCollectionAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
        "Lcom/mimikko/wallpaper/beans/WallpaperCollection;",
        ">;"
    }
.end annotation


# instance fields
.field private width:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 23
    sget v0, Ldef/bmh$l;->item_wallpaper_lib:I

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(I)V

    .line 24
    iput-object p1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->mContext:Landroid/content/Context;

    .line 25
    invoke-static {p1}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->width:I

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/wallpaper/beans/WallpaperCollection;)V
    .locals 4

    .line 30
    sget v0, Ldef/bmh$i;->wallpaper_lib_item_name:I

    invoke-virtual {p2}, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 31
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->getUrl()Ljava/lang/String;

    move-result-object p2

    iget v2, p0, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->width:I

    iget v3, p0, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->width:I

    invoke-static {p2, v2, v3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/c;->j(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p2

    sget v2, Ldef/bmh$i;->wallpaper_lib_img:I

    invoke-virtual {p1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {v0, v1, p2, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 18
    check-cast p2, Lcom/mimikko/wallpaper/beans/WallpaperCollection;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/wallpaper/adapters/WallpaperCollectionAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/wallpaper/beans/WallpaperCollection;)V

    return-void
.end method

.class public Lcom/mimikko/wallpaper/adapters/WallpaperSettingWeeklyAdapter;
.super Lcom/chad/library/adapter/base/BaseQuickAdapter;
.source "WallpaperSettingWeeklyAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chad/library/adapter/base/BaseQuickAdapter<",
        "Lcom/mimikko/wallpaper/beans/PositionWallpaper;",
        "Lcom/chad/library/adapter/base/BaseViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 20
    sget v0, Ldef/bmh$l;->item_wallpaper_setting:I

    invoke-direct {p0, v0}, Lcom/chad/library/adapter/base/BaseQuickAdapter;-><init>(I)V

    .line 21
    iput-object p1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperSettingWeeklyAdapter;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/wallpaper/beans/PositionWallpaper;)V
    .locals 3

    .line 26
    sget v0, Ldef/bmh$i;->weekday:I

    invoke-virtual {p2}, Lcom/mimikko/wallpaper/beans/PositionWallpaper;->getPosition()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 27
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperSettingWeeklyAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/mimikko/wallpaper/beans/PositionWallpaper;->getUrl()Ljava/lang/String;

    move-result-object p2

    sget v2, Ldef/bmh$i;->dayimage:I

    invoke-virtual {p1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    invoke-virtual {v0, v1, p2, v2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 28
    sget p2, Ldef/bmh$i;->weekclear:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->addOnClickListener(I)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p1

    sget p2, Ldef/bmh$i;->dayimage:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->addOnClickListener(I)Lcom/chad/library/adapter/base/BaseViewHolder;

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 15
    check-cast p2, Lcom/mimikko/wallpaper/beans/PositionWallpaper;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/wallpaper/adapters/WallpaperSettingWeeklyAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/wallpaper/beans/PositionWallpaper;)V

    return-void
.end method

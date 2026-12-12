.class public Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.source "WallpaperMainAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
        "Lcom/mimikko/wallpaper/beans/WallpaperLibItem;",
        ">;"
    }
.end annotation


# instance fields
.field private cLq:I

.field private cvG:I

.field private mTitleTextColor:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/mimikko/wallpaper/beans/WallpaperLibItem;",
            ">;)V"
        }
    .end annotation

    .line 28
    invoke-direct {p0, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(Ljava/util/List;)V

    .line 29
    iput-object p1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->mContext:Landroid/content/Context;

    .line 30
    new-instance p1, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter$1;

    invoke-direct {p1, p0}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter$1;-><init>(Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;)V

    invoke-virtual {p0, p1}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->setMultiTypeDelegate(Lcom/chad/library/adapter/base/util/MultiTypeDelegate;)V

    .line 37
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->getMultiTypeDelegate()Lcom/chad/library/adapter/base/util/MultiTypeDelegate;

    move-result-object p1

    sget-object p2, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->TITLE:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    .line 38
    invoke-virtual {p2}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->ordinal()I

    move-result p2

    sget v0, Ldef/bmh$l;->common_layout_header:I

    invoke-virtual {p1, p2, v0}, Lcom/chad/library/adapter/base/util/MultiTypeDelegate;->registerItemType(II)Lcom/chad/library/adapter/base/util/MultiTypeDelegate;

    move-result-object p1

    sget-object p2, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->CATEGORY:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    .line 39
    invoke-virtual {p2}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->ordinal()I

    move-result p2

    sget v0, Ldef/bmh$l;->item_wallpaper_lib:I

    invoke-virtual {p1, p2, v0}, Lcom/chad/library/adapter/base/util/MultiTypeDelegate;->registerItemType(II)Lcom/chad/library/adapter/base/util/MultiTypeDelegate;

    move-result-object p1

    sget-object p2, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->COLLECTION:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    .line 40
    invoke-virtual {p2}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->ordinal()I

    move-result p2

    sget v0, Ldef/bmh$l;->item_wallpaper_lib:I

    invoke-virtual {p1, p2, v0}, Lcom/chad/library/adapter/base/util/MultiTypeDelegate;->registerItemType(II)Lcom/chad/library/adapter/base/util/MultiTypeDelegate;

    move-result-object p1

    sget-object p2, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->SPECIAL:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    .line 41
    invoke-virtual {p2}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->ordinal()I

    move-result p2

    sget v0, Ldef/bmh$l;->item_wallpaper_special_cover:I

    invoke-virtual {p1, p2, v0}, Lcom/chad/library/adapter/base/util/MultiTypeDelegate;->registerItemType(II)Lcom/chad/library/adapter/base/util/MultiTypeDelegate;

    .line 43
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->avd()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->mContext:Landroid/content/Context;

    sget p2, Ldef/bmh$f;->white:I

    .line 44
    invoke-static {p1, p2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->mContext:Landroid/content/Context;

    sget p2, Ldef/bmh$f;->textColorBlackTint:I

    .line 45
    invoke-static {p1, p2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    :goto_0
    iput p1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->mTitleTextColor:I

    .line 46
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->avd()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->mContext:Landroid/content/Context;

    sget p2, Ldef/bmh$f;->white:I

    .line 47
    invoke-static {p1, p2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    goto :goto_1

    :cond_1
    iget-object p1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->mContext:Landroid/content/Context;

    sget p2, Ldef/bmh$f;->textColorGrayDark:I

    .line 48
    invoke-static {p1, p2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    :goto_1
    iput p1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->cLq:I

    .line 49
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->getSkinThemeColor()I

    move-result p1

    iput p1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->cvG:I

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/wallpaper/beans/WallpaperLibItem;)V
    .locals 4

    .line 55
    sget-object v0, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter$2;->dwD:[I

    invoke-virtual {p2}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getType()Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 72
    :pswitch_0
    invoke-virtual {p2}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getCover()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 73
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getCover()Ljava/lang/String;

    move-result-object p2

    sget v2, Ldef/bmh$i;->specialCover:I

    invoke-virtual {p1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {v0, v1, p2, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    goto :goto_0

    .line 66
    :pswitch_1
    invoke-virtual {p2}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getCover()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 67
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getCover()Ljava/lang/String;

    move-result-object v2

    sget v3, Ldef/bmh$i;->wallpaper_lib_img:I

    invoke-virtual {p1, v3}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    invoke-virtual {v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 69
    :cond_0
    sget v0, Ldef/bmh$i;->wallpaper_lib_item_name:I

    invoke-virtual {p2}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getTitle()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    goto :goto_0

    .line 57
    :pswitch_2
    sget v0, Ldef/bmh$i;->tv_header_label:I

    invoke-virtual {p2}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getTitle()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p1

    sget p2, Ldef/bmh$i;->tv_header_right:I

    iget-object v0, p0, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->mContext:Landroid/content/Context;

    .line 58
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Ldef/bmh$p;->wallpaper_for_more:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p1

    sget p2, Ldef/bmh$i;->tv_header_label:I

    iget v0, p0, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->mTitleTextColor:I

    .line 59
    invoke-virtual {p1, p2, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->setTextColor(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p1

    sget p2, Ldef/bmh$i;->tv_header_right:I

    iget v0, p0, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->cLq:I

    .line 60
    invoke-virtual {p1, p2, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->setTextColor(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p1

    sget p2, Ldef/bmh$i;->tv_header_right:I

    const/4 v0, 0x1

    .line 61
    invoke-virtual {p1, p2, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->setVisible(IZ)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p1

    sget p2, Ldef/bmh$i;->iv_header_line:I

    iget v0, p0, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->cvG:I

    .line 62
    invoke-virtual {p1, p2, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->setBackgroundColor(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    :cond_1
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 21
    check-cast p2, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/wallpaper/beans/WallpaperLibItem;)V

    return-void
.end method

.method public synthetic getItem(I)Ljava/lang/Object;
    .locals 0
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 21
    invoke-virtual {p0, p1}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->py(I)Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    move-result-object p1

    return-object p1
.end method

.method public py(I)Lcom/mimikko/wallpaper/beans/WallpaperLibItem;
    .locals 0
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 84
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    return-object p1
.end method

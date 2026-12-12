.class public Lcom/mimikko/wallpaper/adapters/WallpaperSearchHistoryAdapter;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.source "WallpaperSearchHistoryAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field private dxK:Z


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
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 27
    sget v0, Ldef/bmh$l;->item_wallpaper_search_history:I

    invoke-direct {p0, v0, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(ILjava/util/List;)V

    .line 28
    iput-object p1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperSearchHistoryAdapter;->mContext:Landroid/content/Context;

    .line 29
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->avd()Z

    move-result p1

    iput-boolean p1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperSearchHistoryAdapter;->dxK:Z

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/String;)V
    .locals 2

    .line 34
    sget v0, Ldef/bmh$i;->history_info:I

    invoke-virtual {p1, v0, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 35
    iget-boolean p2, p0, Lcom/mimikko/wallpaper/adapters/WallpaperSearchHistoryAdapter;->dxK:Z

    if-eqz p2, :cond_0

    .line 36
    sget p2, Ldef/bmh$i;->search_history_item_bg:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    iget-object v0, p0, Lcom/mimikko/wallpaper/adapters/WallpaperSearchHistoryAdapter;->mContext:Landroid/content/Context;

    sget v1, Ldef/bmh$f;->bg_color_white_trans:I

    invoke-static {v0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 37
    sget p2, Ldef/bmh$i;->history_info:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/mimikko/wallpaper/adapters/WallpaperSearchHistoryAdapter;->mContext:Landroid/content/Context;

    sget v1, Ldef/bmh$f;->white:I

    invoke-static {v0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 38
    sget p2, Ldef/bmh$i;->history_logo:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/mimikko/wallpaper/adapters/WallpaperSearchHistoryAdapter;->mContext:Landroid/content/Context;

    sget v1, Ldef/bmh$f;->white:I

    invoke-static {v0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-static {p2, v0}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    .line 39
    sget p2, Ldef/bmh$i;->history_delete:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/mimikko/wallpaper/adapters/WallpaperSearchHistoryAdapter;->mContext:Landroid/content/Context;

    sget v1, Ldef/bmh$f;->white:I

    invoke-static {v0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-static {p2, v0}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    .line 41
    :cond_0
    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseViewHolder;->getAdapterPosition()I

    move-result p2

    if-nez p2, :cond_1

    .line 42
    iget-object p2, p1, Lcom/chad/library/adapter/base/BaseViewHolder;->itemView:Landroid/view/View;

    sget v0, Ldef/bmh$i;->item_history_bottom_line:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const/16 v0, 0x8

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 44
    :cond_1
    sget p2, Ldef/bmh$i;->clean_area:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->addOnClickListener(I)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p1

    sget p2, Ldef/bmh$i;->history_info:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->addOnClickListener(I)Lcom/chad/library/adapter/base/BaseViewHolder;

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 22
    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/wallpaper/adapters/WallpaperSearchHistoryAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/String;)V

    return-void
.end method

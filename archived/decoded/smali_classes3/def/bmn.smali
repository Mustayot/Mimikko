.class public Ldef/bmn;
.super Landroid/support/v7/widget/RecyclerView$ItemDecoration;
.source "WallpaperItemDecoration.java"


# instance fields
.field private cqo:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 21
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$ItemDecoration;-><init>()V

    .line 22
    iput p1, p0, Ldef/bmn;->cqo:I

    return-void
.end method


# virtual methods
.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V
    .locals 3

    .line 27
    invoke-virtual {p3, p2}, Landroid/support/v7/widget/RecyclerView;->getChildLayoutPosition(Landroid/view/View;)I

    move-result p4

    .line 28
    invoke-virtual {p3}, Landroid/support/v7/widget/RecyclerView;->getAdapter()Landroid/support/v7/widget/RecyclerView$Adapter;

    move-result-object p3

    check-cast p3, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;

    invoke-virtual {p3}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;->getData()Ljava/util/List;

    move-result-object p3

    .line 29
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 32
    :cond_0
    invoke-interface {p3, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    invoke-virtual {v0}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getPosition()I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_3

    .line 35
    invoke-interface {p3, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    invoke-virtual {v0}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getType()Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    move-result-object v0

    sget-object v1, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->TITLE:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    if-ne v0, v1, :cond_2

    if-nez p4, :cond_1

    .line 37
    iget p2, p0, Ldef/bmn;->cqo:I

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {p1, v2, p2, v2, v2}, Landroid/graphics/Rect;->set(IIII)V

    goto/16 :goto_0

    .line 39
    :cond_1
    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Ldef/bmh$g;->item_line_space:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {p1, v2, p2, v2, v2}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    .line 41
    :cond_2
    invoke-interface {p3, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    invoke-virtual {p2}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getType()Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    move-result-object p2

    sget-object p3, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->SPECIAL:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    if-ne p2, p3, :cond_4

    .line 42
    iget p2, p0, Ldef/bmn;->cqo:I

    iget p3, p0, Ldef/bmn;->cqo:I

    invoke-virtual {p1, v2, p2, v2, p3}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    :cond_3
    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 60
    :pswitch_0
    iget p2, p0, Ldef/bmn;->cqo:I

    div-int/lit8 p2, p2, 0x3

    iget p3, p0, Ldef/bmn;->cqo:I

    iget p4, p0, Ldef/bmn;->cqo:I

    invoke-virtual {p1, p2, v2, p3, p4}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    .line 57
    :pswitch_1
    iget p2, p0, Ldef/bmn;->cqo:I

    mul-int/lit8 p2, p2, 0x2

    div-int/lit8 p2, p2, 0x3

    iget p3, p0, Ldef/bmn;->cqo:I

    mul-int/lit8 p3, p3, 0x2

    div-int/lit8 p3, p3, 0x3

    iget p4, p0, Ldef/bmn;->cqo:I

    invoke-virtual {p1, p2, v2, p3, p4}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    .line 54
    :pswitch_2
    iget p2, p0, Ldef/bmn;->cqo:I

    iget p3, p0, Ldef/bmn;->cqo:I

    div-int/lit8 p3, p3, 0x3

    iget p4, p0, Ldef/bmn;->cqo:I

    invoke-virtual {p1, p2, v2, p3, p4}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    .line 51
    :pswitch_3
    iget p2, p0, Ldef/bmn;->cqo:I

    div-int/lit8 p2, p2, 0x2

    iget p3, p0, Ldef/bmn;->cqo:I

    iget p4, p0, Ldef/bmn;->cqo:I

    iget v0, p0, Ldef/bmn;->cqo:I

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    .line 48
    :pswitch_4
    iget p2, p0, Ldef/bmn;->cqo:I

    iget p3, p0, Ldef/bmn;->cqo:I

    iget p4, p0, Ldef/bmn;->cqo:I

    div-int/lit8 p4, p4, 0x2

    iget v0, p0, Ldef/bmn;->cqo:I

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Rect;->set(IIII)V

    :cond_4
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

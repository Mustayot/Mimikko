.class Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$a;
.super Ljava/lang/Object;
.source "WallpaperMainActivity.java"

# interfaces
.implements Lcom/chad/library/adapter/base/BaseQuickAdapter$SpanSizeLookup;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;


# direct methods
.method private constructor <init>(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)V
    .locals 0

    .line 208
    iput-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$a;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;)V
    .locals 0

    .line 208
    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$a;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)V

    return-void
.end method


# virtual methods
.method public getSpanSize(Landroid/support/v7/widget/GridLayoutManager;I)I
    .locals 3

    if-ltz p2, :cond_4

    .line 211
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$a;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lt p2, p1, :cond_0

    goto :goto_2

    .line 214
    :cond_0
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$a;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    .line 215
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getType()Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    move-result-object v0

    sget-object v1, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->CATEGORY:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    if-eq v0, v1, :cond_1

    .line 216
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getType()Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    move-result-object v0

    sget-object v1, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->COLLECTION:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    if-eq v0, v1, :cond_1

    .line 217
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getType()Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->getSpan()I

    move-result p1

    return p1

    :cond_1
    add-int/lit8 v0, p2, -0x1

    :goto_0
    if-ltz v0, :cond_3

    .line 221
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$a;->dwC:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    invoke-static {v1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;->a(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    .line 222
    invoke-virtual {v1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getType()Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    move-result-object v1

    sget-object v2, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->TITLE:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    if-ne v1, v2, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 227
    :cond_3
    :goto_1
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getType()Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    move-result-object p1

    sub-int/2addr p2, v0

    add-int/lit8 p2, p2, -0x1

    invoke-virtual {p1, p2}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->getSpan(I)I

    move-result p1

    return p1

    :cond_4
    :goto_2
    const/4 p1, 0x0

    return p1
.end method

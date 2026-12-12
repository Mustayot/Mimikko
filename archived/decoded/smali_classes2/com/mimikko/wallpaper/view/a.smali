.class public Lcom/mimikko/wallpaper/view/a;
.super Lcom/chad/library/adapter/base/loadmore/LoadMoreView;
.source "WallpaperLoadMoreView.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Lcom/chad/library/adapter/base/loadmore/LoadMoreView;-><init>()V

    return-void
.end method


# virtual methods
.method public getLayoutId()I
    .locals 1

    .line 13
    sget v0, Ldef/bmh$l;->view_wallpaper_loadmore:I

    return v0
.end method

.method protected getLoadEndViewId()I
    .locals 1

    .line 28
    sget v0, Ldef/bmh$i;->load_more:I

    return v0
.end method

.method protected getLoadFailViewId()I
    .locals 1

    .line 23
    sget v0, Ldef/bmh$i;->load_more:I

    return v0
.end method

.method protected getLoadingViewId()I
    .locals 1

    .line 18
    sget v0, Ldef/bmh$i;->load_more:I

    return v0
.end method

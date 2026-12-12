.class public Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/c;
.super Lcom/chad/library/adapter/base/loadmore/LoadMoreView;
.source "DefaultLoadMoreView.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Lcom/chad/library/adapter/base/loadmore/LoadMoreView;-><init>()V

    return-void
.end method


# virtual methods
.method public convert(Lcom/chad/library/adapter/base/BaseViewHolder;)V
    .locals 2

    .line 36
    invoke-super {p0, p1}, Lcom/chad/library/adapter/base/loadmore/LoadMoreView;->convert(Lcom/chad/library/adapter/base/BaseViewHolder;)V

    .line 37
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/c;->getLoadMoreStatus()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 38
    sget v0, Ldef/bic$i;->loading_progress:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->getSkinThemeColor()I

    move-result v0

    invoke-static {p1, v0}, Ldef/bhs;->a(Landroid/widget/ProgressBar;I)V

    :cond_0
    return-void
.end method

.method public getLayoutId()I
    .locals 1

    .line 16
    sget v0, Ldef/bic$l;->include_default_view_load_more:I

    return v0
.end method

.method protected getLoadEndViewId()I
    .locals 1

    .line 31
    sget v0, Ldef/bic$i;->load_more_load_end_view:I

    return v0
.end method

.method protected getLoadFailViewId()I
    .locals 1

    .line 26
    sget v0, Ldef/bic$i;->load_more_load_fail_view:I

    return v0
.end method

.method protected getLoadingViewId()I
    .locals 1

    .line 21
    sget v0, Ldef/bic$i;->load_more_loading_view:I

    return v0
.end method

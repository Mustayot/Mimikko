.class public Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/h;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/b;
.source "DefaultLoadingViewBinder.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/b;-><init>()V

    return-void
.end method


# virtual methods
.method protected a(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/chad/library/adapter/base/BaseViewHolder;
    .locals 2
    .param p1    # Landroid/view/LayoutInflater;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 23
    sget v0, Ldef/bic$l;->include_loading_page:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 24
    new-instance p2, Lcom/chad/library/adapter/base/BaseViewHolder;

    invoke-direct {p2, p1}, Lcom/chad/library/adapter/base/BaseViewHolder;-><init>(Landroid/view/View;)V

    return-object p2
.end method

.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;)V
    .locals 1
    .param p1    # Lcom/chad/library/adapter/base/BaseViewHolder;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 29
    sget v0, Ldef/bic$i;->progressBar:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    .line 30
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->getSkinThemeColor()I

    move-result v0

    .line 31
    invoke-static {p1, v0}, Ldef/bhs;->a(Landroid/widget/ProgressBar;I)V

    return-void
.end method

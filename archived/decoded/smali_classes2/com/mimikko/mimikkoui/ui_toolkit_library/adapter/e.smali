.class public Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/e;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;
.source "DefaultLoadingFailedViewBinder.java"


# instance fields
.field cWb:I

.field cWc:I

.field cvG:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;-><init>()V

    return-void
.end method

.method private synthetic cd(Landroid/view/View;)V
    .locals 0

    .line 46
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/e;->cVL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;

    if-eqz p1, :cond_0

    .line 47
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/e;->cVL:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;->onRefreshed()V

    :cond_0
    return-void
.end method

.method public static synthetic lambda$4_cZIj2nVPMsTKGBys4MXWabuF4(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/e;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/e;->cd(Landroid/view/View;)V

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

    .line 31
    sget v0, Ldef/bic$l;->include_loading_failed:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 32
    new-instance p2, Lcom/chad/library/adapter/base/BaseViewHolder;

    invoke-direct {p2, p1}, Lcom/chad/library/adapter/base/BaseViewHolder;-><init>(Landroid/view/View;)V

    return-object p2
.end method

.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;)V
    .locals 2
    .param p1    # Lcom/chad/library/adapter/base/BaseViewHolder;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 37
    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/e;->cWc:I

    if-eqz v0, :cond_0

    .line 38
    sget v0, Ldef/bic$i;->text_load_failed:I

    iget v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/e;->cWc:I

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setTextColor(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 40
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/e;->cWb:I

    if-eqz v0, :cond_1

    .line 41
    sget v0, Ldef/bic$i;->image_no_network:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iget v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/e;->cWb:I

    invoke-static {v0, v1}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    .line 43
    :cond_1
    sget v0, Ldef/bic$i;->error_btn:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 45
    new-instance v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/-$$Lambda$e$4_cZIj2nVPMsTKGBys4MXWabuF4;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/-$$Lambda$e$4_cZIj2nVPMsTKGBys4MXWabuF4;-><init>(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/e;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 51
    :cond_2
    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/e;->cvG:I

    if-eqz v0, :cond_3

    .line 52
    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/e;->cvG:I

    .line 53
    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    .line 52
    invoke-static {p1, v0}, Landroid/support/v4/view/ViewCompat;->setBackgroundTintList(Landroid/view/View;Landroid/content/res/ColorStateList;)V

    :cond_3
    return-void
.end method

.method public co(Landroid/content/Context;)V
    .locals 2

    .line 60
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 61
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v1

    invoke-virtual {v1}, Ldef/bja;->avd()Z

    move-result v1

    if-eqz v1, :cond_0

    sget v1, Ldef/bic$f;->backgroundLight:I

    invoke-static {p1, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    goto :goto_0

    :cond_0
    sget v1, Ldef/bic$f;->textColorGrayDark:I

    .line 62
    invoke-static {p1, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    :goto_0
    iput v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/e;->cWb:I

    if-eqz v0, :cond_1

    .line 63
    sget v0, Ldef/bic$f;->btnColorGray:I

    goto :goto_1

    :cond_1
    sget v0, Ldef/bic$f;->textColorWhite:I

    :goto_1
    invoke-static {p1, v0}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/e;->cWc:I

    .line 65
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->getSkinThemeColor()I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/e;->cvG:I

    return-void
.end method

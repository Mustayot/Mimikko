.class public Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/d;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;
.source "DefaultLoadingEmptyBinder.java"


# instance fields
.field private cWb:I
    .annotation build Landroid/support/annotation/ColorInt;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;-><init>()V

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

    .line 28
    sget v0, Ldef/bic$l;->include_loading_empty:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 29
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

    .line 34
    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/d;->cWb:I

    if-eqz v0, :cond_0

    .line 36
    sget v0, Ldef/bic$i;->image_empty:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/d;->cWb:I

    invoke-static {p1, v0}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    :cond_0
    return-void
.end method

.method public co(Landroid/content/Context;)V
    .locals 1

    .line 42
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;->co(Landroid/content/Context;)V

    .line 43
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Ldef/bic$f;->backgroundLight:I

    invoke-static {p1, v0}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    goto :goto_0

    :cond_0
    sget v0, Ldef/bic$f;->textColorGrayDark:I

    .line 44
    invoke-static {p1, v0}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    :goto_0
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/d;->cWb:I

    return-void
.end method

.class public Lcom/mimikko/user/widget/UserExtraInfoView;
.super Landroid/widget/FrameLayout;
.source "UserExtraInfoView.java"


# instance fields
.field private dvU:Landroid/widget/TextView;

.field private dvV:Landroid/widget/TextView;

.field private dvW:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 29
    invoke-direct {p0, p1, v0}, Lcom/mimikko/user/widget/UserExtraInfoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 33
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/user/widget/UserExtraInfoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 37
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 39
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget p2, Lcom/mimikko/user/b$l;->layout_user_extra_info:I

    invoke-virtual {p1, p2, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 40
    sget p1, Lcom/mimikko/user/b$i;->tv_primary:I

    invoke-virtual {p0, p1}, Lcom/mimikko/user/widget/UserExtraInfoView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/user/widget/UserExtraInfoView;->dvU:Landroid/widget/TextView;

    .line 41
    sget p1, Lcom/mimikko/user/b$i;->tv_secondary:I

    invoke-virtual {p0, p1}, Lcom/mimikko/user/widget/UserExtraInfoView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/user/widget/UserExtraInfoView;->dvV:Landroid/widget/TextView;

    .line 42
    sget p1, Lcom/mimikko/user/b$i;->tv_tertiary:I

    invoke-virtual {p0, p1}, Lcom/mimikko/user/widget/UserExtraInfoView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/user/widget/UserExtraInfoView;->dvW:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public getPrimaryView()Landroid/widget/TextView;
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/mimikko/user/widget/UserExtraInfoView;->dvU:Landroid/widget/TextView;

    return-object v0
.end method

.method public getSecondaryView()Landroid/widget/TextView;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/mimikko/user/widget/UserExtraInfoView;->dvV:Landroid/widget/TextView;

    return-object v0
.end method

.method public getTertiaryView()Landroid/widget/TextView;
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/mimikko/user/widget/UserExtraInfoView;->dvW:Landroid/widget/TextView;

    return-object v0
.end method

.method public setPrimaryText(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param

    .line 50
    iget-object v0, p0, Lcom/mimikko/user/widget/UserExtraInfoView;->dvU:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method

.method public setPrimaryText(Ljava/lang/CharSequence;)V
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/mimikko/user/widget/UserExtraInfoView;->dvU:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setSecondaryText(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param

    .line 58
    iget-object v0, p0, Lcom/mimikko/user/widget/UserExtraInfoView;->dvV:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method

.method public setSecondaryText(Ljava/lang/CharSequence;)V
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/mimikko/user/widget/UserExtraInfoView;->dvV:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setTertiaryCompoundDrawable(I)V
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 73
    invoke-virtual {p0}, Lcom/mimikko/user/widget/UserExtraInfoView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v0

    .line 74
    :goto_0
    iget-object v1, p0, Lcom/mimikko/user/widget/UserExtraInfoView;->dvW:Landroid/widget/TextView;

    invoke-virtual {v1, v0, v0, p1, v0}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setTertiaryText(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param

    .line 69
    iget-object v0, p0, Lcom/mimikko/user/widget/UserExtraInfoView;->dvW:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setTertiaryText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setTertiaryText(Ljava/lang/CharSequence;)V
    .locals 2

    .line 62
    iget-object v0, p0, Lcom/mimikko/user/widget/UserExtraInfoView;->dvW:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    .line 63
    iget-object v0, p0, Lcom/mimikko/user/widget/UserExtraInfoView;->dvW:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 65
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/widget/UserExtraInfoView;->dvW:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

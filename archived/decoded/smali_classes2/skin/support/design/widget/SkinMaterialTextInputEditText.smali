.class public Lskin/support/design/widget/SkinMaterialTextInputEditText;
.super Landroid/support/design/widget/TextInputEditText;
.source "SkinMaterialTextInputEditText.java"

# interfaces
.implements Lskin/support/widget/g;


# instance fields
.field private cXS:Lskin/support/widget/h;

.field private cnK:Lskin/support/widget/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 24
    invoke-direct {p0, p1, v0}, Lskin/support/design/widget/SkinMaterialTextInputEditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 28
    sget v0, Landroid/support/v7/appcompat/R$attr;->editTextStyle:I

    invoke-direct {p0, p1, p2, v0}, Lskin/support/design/widget/SkinMaterialTextInputEditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 32
    invoke-direct {p0, p1, p2, p3}, Landroid/support/design/widget/TextInputEditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 33
    new-instance p1, Lskin/support/widget/a;

    invoke-direct {p1, p0}, Lskin/support/widget/a;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lskin/support/design/widget/SkinMaterialTextInputEditText;->cnK:Lskin/support/widget/a;

    .line 34
    iget-object p1, p0, Lskin/support/design/widget/SkinMaterialTextInputEditText;->cnK:Lskin/support/widget/a;

    invoke-virtual {p1, p2, p3}, Lskin/support/widget/a;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    .line 35
    invoke-static {p0}, Lskin/support/widget/h;->u(Landroid/widget/TextView;)Lskin/support/widget/h;

    move-result-object p1

    iput-object p1, p0, Lskin/support/design/widget/SkinMaterialTextInputEditText;->cXS:Lskin/support/widget/h;

    .line 36
    iget-object p1, p0, Lskin/support/design/widget/SkinMaterialTextInputEditText;->cXS:Lskin/support/widget/h;

    invoke-virtual {p1, p2, p3}, Lskin/support/widget/h;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public aeq()V
    .locals 1

    .line 84
    iget-object v0, p0, Lskin/support/design/widget/SkinMaterialTextInputEditText;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 85
    iget-object v0, p0, Lskin/support/design/widget/SkinMaterialTextInputEditText;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0}, Lskin/support/widget/a;->aeq()V

    .line 87
    :cond_0
    iget-object v0, p0, Lskin/support/design/widget/SkinMaterialTextInputEditText;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_1

    .line 88
    iget-object v0, p0, Lskin/support/design/widget/SkinMaterialTextInputEditText;->cXS:Lskin/support/widget/h;

    invoke-virtual {v0}, Lskin/support/widget/h;->aeq()V

    :cond_1
    return-void
.end method

.method public getTextColorResId()I
    .locals 1

    .line 61
    iget-object v0, p0, Lskin/support/design/widget/SkinMaterialTextInputEditText;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lskin/support/design/widget/SkinMaterialTextInputEditText;->cXS:Lskin/support/widget/h;

    invoke-virtual {v0}, Lskin/support/widget/h;->getTextColorResId()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setBackgroundResource(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 41
    invoke-super {p0, p1}, Landroid/support/design/widget/TextInputEditText;->setBackgroundResource(I)V

    .line 42
    iget-object v0, p0, Lskin/support/design/widget/SkinMaterialTextInputEditText;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 43
    iget-object v0, p0, Lskin/support/design/widget/SkinMaterialTextInputEditText;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0, p1}, Lskin/support/widget/a;->onSetBackgroundResource(I)V

    :cond_0
    return-void
.end method

.method public setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param
    .param p3    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param
    .param p4    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 67
    invoke-super {p0, p1, p2, p3, p4}, Landroid/support/design/widget/TextInputEditText;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V

    .line 68
    iget-object v0, p0, Lskin/support/design/widget/SkinMaterialTextInputEditText;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_0

    .line 69
    iget-object v0, p0, Lskin/support/design/widget/SkinMaterialTextInputEditText;->cXS:Lskin/support/widget/h;

    invoke-virtual {v0, p1, p2, p3, p4}, Lskin/support/widget/h;->v(IIII)V

    :cond_0
    return-void
.end method

.method public setCompoundDrawablesWithIntrinsicBounds(IIII)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param
    .param p3    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param
    .param p4    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 76
    invoke-super {p0, p1, p2, p3, p4}, Landroid/support/design/widget/TextInputEditText;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    .line 77
    iget-object v0, p0, Lskin/support/design/widget/SkinMaterialTextInputEditText;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_0

    .line 78
    iget-object v0, p0, Lskin/support/design/widget/SkinMaterialTextInputEditText;->cXS:Lskin/support/widget/h;

    invoke-virtual {v0, p1, p2, p3, p4}, Lskin/support/widget/h;->w(IIII)V

    :cond_0
    return-void
.end method

.method public setTextAppearance(I)V
    .locals 1

    .line 49
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialTextInputEditText;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lskin/support/design/widget/SkinMaterialTextInputEditText;->setTextAppearance(Landroid/content/Context;I)V

    return-void
.end method

.method public setTextAppearance(Landroid/content/Context;I)V
    .locals 1

    .line 54
    invoke-super {p0, p1, p2}, Landroid/support/design/widget/TextInputEditText;->setTextAppearance(Landroid/content/Context;I)V

    .line 55
    iget-object v0, p0, Lskin/support/design/widget/SkinMaterialTextInputEditText;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_0

    .line 56
    iget-object v0, p0, Lskin/support/design/widget/SkinMaterialTextInputEditText;->cXS:Lskin/support/widget/h;

    invoke-virtual {v0, p1, p2}, Lskin/support/widget/h;->onSetTextAppearance(Landroid/content/Context;I)V

    :cond_0
    return-void
.end method

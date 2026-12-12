.class public Lskin/support/widget/SkinCompatRadioButton;
.super Landroid/support/v7/widget/AppCompatRadioButton;
.source "SkinCompatRadioButton.java"

# interfaces
.implements Lskin/support/widget/g;


# instance fields
.field private cXS:Lskin/support/widget/h;

.field private cnK:Lskin/support/widget/a;

.field private eib:Lskin/support/widget/b;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 20
    invoke-direct {p0, p1, v0}, Lskin/support/widget/SkinCompatRadioButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 24
    sget v0, Ldef/clm$b;->radioButtonStyle:I

    invoke-direct {p0, p1, p2, v0}, Lskin/support/widget/SkinCompatRadioButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/AppCompatRadioButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 29
    new-instance p1, Lskin/support/widget/b;

    invoke-direct {p1, p0}, Lskin/support/widget/b;-><init>(Landroid/widget/CompoundButton;)V

    iput-object p1, p0, Lskin/support/widget/SkinCompatRadioButton;->eib:Lskin/support/widget/b;

    .line 30
    iget-object p1, p0, Lskin/support/widget/SkinCompatRadioButton;->eib:Lskin/support/widget/b;

    invoke-virtual {p1, p2, p3}, Lskin/support/widget/b;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    .line 31
    invoke-static {p0}, Lskin/support/widget/h;->u(Landroid/widget/TextView;)Lskin/support/widget/h;

    move-result-object p1

    iput-object p1, p0, Lskin/support/widget/SkinCompatRadioButton;->cXS:Lskin/support/widget/h;

    .line 32
    iget-object p1, p0, Lskin/support/widget/SkinCompatRadioButton;->cXS:Lskin/support/widget/h;

    invoke-virtual {p1, p2, p3}, Lskin/support/widget/h;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    .line 33
    new-instance p1, Lskin/support/widget/a;

    invoke-direct {p1, p0}, Lskin/support/widget/a;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lskin/support/widget/SkinCompatRadioButton;->cnK:Lskin/support/widget/a;

    .line 34
    iget-object p1, p0, Lskin/support/widget/SkinCompatRadioButton;->cnK:Lskin/support/widget/a;

    invoke-virtual {p1, p2, p3}, Lskin/support/widget/a;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public aeq()V
    .locals 1

    .line 84
    iget-object v0, p0, Lskin/support/widget/SkinCompatRadioButton;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 85
    iget-object v0, p0, Lskin/support/widget/SkinCompatRadioButton;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0}, Lskin/support/widget/a;->aeq()V

    .line 87
    :cond_0
    iget-object v0, p0, Lskin/support/widget/SkinCompatRadioButton;->eib:Lskin/support/widget/b;

    if-eqz v0, :cond_1

    .line 88
    iget-object v0, p0, Lskin/support/widget/SkinCompatRadioButton;->eib:Lskin/support/widget/b;

    invoke-virtual {v0}, Lskin/support/widget/b;->aeq()V

    .line 90
    :cond_1
    iget-object v0, p0, Lskin/support/widget/SkinCompatRadioButton;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_2

    .line 91
    iget-object v0, p0, Lskin/support/widget/SkinCompatRadioButton;->cXS:Lskin/support/widget/h;

    invoke-virtual {v0}, Lskin/support/widget/h;->aeq()V

    :cond_2
    return-void
.end method

.method public setBackgroundResource(I)V
    .locals 1

    .line 76
    invoke-super {p0, p1}, Landroid/support/v7/widget/AppCompatRadioButton;->setBackgroundResource(I)V

    .line 77
    iget-object v0, p0, Lskin/support/widget/SkinCompatRadioButton;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 78
    iget-object v0, p0, Lskin/support/widget/SkinCompatRadioButton;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0, p1}, Lskin/support/widget/a;->onSetBackgroundResource(I)V

    :cond_0
    return-void
.end method

.method public setButtonDrawable(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 39
    invoke-super {p0, p1}, Landroid/support/v7/widget/AppCompatRadioButton;->setButtonDrawable(I)V

    .line 40
    iget-object v0, p0, Lskin/support/widget/SkinCompatRadioButton;->eib:Lskin/support/widget/b;

    if-eqz v0, :cond_0

    .line 41
    iget-object v0, p0, Lskin/support/widget/SkinCompatRadioButton;->eib:Lskin/support/widget/b;

    invoke-virtual {v0, p1}, Lskin/support/widget/b;->setButtonDrawable(I)V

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

    .line 61
    invoke-super {p0, p1, p2, p3, p4}, Landroid/support/v7/widget/AppCompatRadioButton;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V

    .line 62
    iget-object v0, p0, Lskin/support/widget/SkinCompatRadioButton;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_0

    .line 63
    iget-object v0, p0, Lskin/support/widget/SkinCompatRadioButton;->cXS:Lskin/support/widget/h;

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

    .line 70
    invoke-super {p0, p1, p2, p3, p4}, Landroid/support/v7/widget/AppCompatRadioButton;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    .line 71
    iget-object v0, p0, Lskin/support/widget/SkinCompatRadioButton;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_0

    .line 72
    iget-object v0, p0, Lskin/support/widget/SkinCompatRadioButton;->cXS:Lskin/support/widget/h;

    invoke-virtual {v0, p1, p2, p3, p4}, Lskin/support/widget/h;->w(IIII)V

    :cond_0
    return-void
.end method

.method public setTextAppearance(I)V
    .locals 1

    .line 47
    invoke-virtual {p0}, Lskin/support/widget/SkinCompatRadioButton;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lskin/support/widget/SkinCompatRadioButton;->setTextAppearance(Landroid/content/Context;I)V

    return-void
.end method

.method public setTextAppearance(Landroid/content/Context;I)V
    .locals 1

    .line 52
    invoke-super {p0, p1, p2}, Landroid/support/v7/widget/AppCompatRadioButton;->setTextAppearance(Landroid/content/Context;I)V

    .line 53
    iget-object v0, p0, Lskin/support/widget/SkinCompatRadioButton;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_0

    .line 54
    iget-object v0, p0, Lskin/support/widget/SkinCompatRadioButton;->cXS:Lskin/support/widget/h;

    invoke-virtual {v0, p1, p2}, Lskin/support/widget/h;->onSetTextAppearance(Landroid/content/Context;I)V

    :cond_0
    return-void
.end method

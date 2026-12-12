.class public Lskin/support/widget/SkinCompatCheckBox;
.super Landroid/support/v7/widget/AppCompatCheckBox;
.source "SkinCompatCheckBox.java"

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
    invoke-direct {p0, p1, v0}, Lskin/support/widget/SkinCompatCheckBox;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 24
    sget v0, Ldef/clm$b;->checkboxStyle:I

    invoke-direct {p0, p1, p2, v0}, Lskin/support/widget/SkinCompatCheckBox;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/AppCompatCheckBox;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 29
    new-instance p1, Lskin/support/widget/b;

    invoke-direct {p1, p0}, Lskin/support/widget/b;-><init>(Landroid/widget/CompoundButton;)V

    iput-object p1, p0, Lskin/support/widget/SkinCompatCheckBox;->eib:Lskin/support/widget/b;

    .line 30
    iget-object p1, p0, Lskin/support/widget/SkinCompatCheckBox;->eib:Lskin/support/widget/b;

    invoke-virtual {p1, p2, p3}, Lskin/support/widget/b;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    .line 31
    new-instance p1, Lskin/support/widget/a;

    invoke-direct {p1, p0}, Lskin/support/widget/a;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lskin/support/widget/SkinCompatCheckBox;->cnK:Lskin/support/widget/a;

    .line 32
    iget-object p1, p0, Lskin/support/widget/SkinCompatCheckBox;->cnK:Lskin/support/widget/a;

    invoke-virtual {p1, p2, p3}, Lskin/support/widget/a;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    .line 33
    invoke-static {p0}, Lskin/support/widget/h;->u(Landroid/widget/TextView;)Lskin/support/widget/h;

    move-result-object p1

    iput-object p1, p0, Lskin/support/widget/SkinCompatCheckBox;->cXS:Lskin/support/widget/h;

    .line 34
    iget-object p1, p0, Lskin/support/widget/SkinCompatCheckBox;->cXS:Lskin/support/widget/h;

    invoke-virtual {p1, p2, p3}, Lskin/support/widget/h;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public aeq()V
    .locals 1

    .line 86
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckBox;->eib:Lskin/support/widget/b;

    if-eqz v0, :cond_0

    .line 87
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckBox;->eib:Lskin/support/widget/b;

    invoke-virtual {v0}, Lskin/support/widget/b;->aeq()V

    .line 89
    :cond_0
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckBox;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_1

    .line 90
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckBox;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0}, Lskin/support/widget/a;->aeq()V

    .line 92
    :cond_1
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckBox;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_2

    .line 93
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckBox;->cXS:Lskin/support/widget/h;

    invoke-virtual {v0}, Lskin/support/widget/h;->aeq()V

    :cond_2
    return-void
.end method

.method public setBackgroundResource(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 47
    invoke-super {p0, p1}, Landroid/support/v7/widget/AppCompatCheckBox;->setBackgroundResource(I)V

    .line 48
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckBox;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 49
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckBox;->cnK:Lskin/support/widget/a;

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
    invoke-super {p0, p1}, Landroid/support/v7/widget/AppCompatCheckBox;->setButtonDrawable(I)V

    .line 40
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckBox;->eib:Lskin/support/widget/b;

    if-eqz v0, :cond_0

    .line 41
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckBox;->eib:Lskin/support/widget/b;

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

    .line 69
    invoke-super {p0, p1, p2, p3, p4}, Landroid/support/v7/widget/AppCompatCheckBox;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V

    .line 70
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckBox;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_0

    .line 71
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckBox;->cXS:Lskin/support/widget/h;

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

    .line 78
    invoke-super {p0, p1, p2, p3, p4}, Landroid/support/v7/widget/AppCompatCheckBox;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    .line 79
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckBox;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_0

    .line 80
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckBox;->cXS:Lskin/support/widget/h;

    invoke-virtual {v0, p1, p2, p3, p4}, Lskin/support/widget/h;->w(IIII)V

    :cond_0
    return-void
.end method

.method public setTextAppearance(I)V
    .locals 1

    .line 55
    invoke-virtual {p0}, Lskin/support/widget/SkinCompatCheckBox;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lskin/support/widget/SkinCompatCheckBox;->setTextAppearance(Landroid/content/Context;I)V

    return-void
.end method

.method public setTextAppearance(Landroid/content/Context;I)V
    .locals 1

    .line 60
    invoke-super {p0, p1, p2}, Landroid/support/v7/widget/AppCompatCheckBox;->setTextAppearance(Landroid/content/Context;I)V

    .line 61
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckBox;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_0

    .line 62
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckBox;->cXS:Lskin/support/widget/h;

    invoke-virtual {v0, p1, p2}, Lskin/support/widget/h;->onSetTextAppearance(Landroid/content/Context;I)V

    :cond_0
    return-void
.end method

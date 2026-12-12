.class public Lskin/support/widget/SkinCompatTextView;
.super Landroid/support/v7/widget/AppCompatTextView;
.source "SkinCompatTextView.java"

# interfaces
.implements Lskin/support/widget/g;


# instance fields
.field private cXS:Lskin/support/widget/h;

.field private cnK:Lskin/support/widget/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 17
    invoke-direct {p0, p1, v0}, Lskin/support/widget/SkinCompatTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const v0, 0x1010084

    .line 21
    invoke-direct {p0, p1, p2, v0}, Lskin/support/widget/SkinCompatTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/AppCompatTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 26
    new-instance p1, Lskin/support/widget/a;

    invoke-direct {p1, p0}, Lskin/support/widget/a;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lskin/support/widget/SkinCompatTextView;->cnK:Lskin/support/widget/a;

    .line 27
    iget-object p1, p0, Lskin/support/widget/SkinCompatTextView;->cnK:Lskin/support/widget/a;

    invoke-virtual {p1, p2, p3}, Lskin/support/widget/a;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    .line 28
    invoke-static {p0}, Lskin/support/widget/h;->u(Landroid/widget/TextView;)Lskin/support/widget/h;

    move-result-object p1

    iput-object p1, p0, Lskin/support/widget/SkinCompatTextView;->cXS:Lskin/support/widget/h;

    .line 29
    iget-object p1, p0, Lskin/support/widget/SkinCompatTextView;->cXS:Lskin/support/widget/h;

    invoke-virtual {p1, p2, p3}, Lskin/support/widget/h;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public aeq()V
    .locals 1

    .line 73
    iget-object v0, p0, Lskin/support/widget/SkinCompatTextView;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 74
    iget-object v0, p0, Lskin/support/widget/SkinCompatTextView;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0}, Lskin/support/widget/a;->aeq()V

    .line 76
    :cond_0
    iget-object v0, p0, Lskin/support/widget/SkinCompatTextView;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_1

    .line 77
    iget-object v0, p0, Lskin/support/widget/SkinCompatTextView;->cXS:Lskin/support/widget/h;

    invoke-virtual {v0}, Lskin/support/widget/h;->aeq()V

    :cond_1
    return-void
.end method

.method public setBackgroundResource(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 34
    invoke-super {p0, p1}, Landroid/support/v7/widget/AppCompatTextView;->setBackgroundResource(I)V

    .line 35
    iget-object v0, p0, Lskin/support/widget/SkinCompatTextView;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 36
    iget-object v0, p0, Lskin/support/widget/SkinCompatTextView;->cnK:Lskin/support/widget/a;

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

    .line 56
    invoke-super {p0, p1, p2, p3, p4}, Landroid/support/v7/widget/AppCompatTextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V

    .line 57
    iget-object v0, p0, Lskin/support/widget/SkinCompatTextView;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_0

    .line 58
    iget-object v0, p0, Lskin/support/widget/SkinCompatTextView;->cXS:Lskin/support/widget/h;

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

    .line 65
    invoke-super {p0, p1, p2, p3, p4}, Landroid/support/v7/widget/AppCompatTextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    .line 66
    iget-object v0, p0, Lskin/support/widget/SkinCompatTextView;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_0

    .line 67
    iget-object v0, p0, Lskin/support/widget/SkinCompatTextView;->cXS:Lskin/support/widget/h;

    invoke-virtual {v0, p1, p2, p3, p4}, Lskin/support/widget/h;->w(IIII)V

    :cond_0
    return-void
.end method

.method public setTextAppearance(I)V
    .locals 1

    .line 42
    invoke-virtual {p0}, Lskin/support/widget/SkinCompatTextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lskin/support/widget/SkinCompatTextView;->setTextAppearance(Landroid/content/Context;I)V

    return-void
.end method

.method public setTextAppearance(Landroid/content/Context;I)V
    .locals 1

    .line 47
    invoke-super {p0, p1, p2}, Landroid/support/v7/widget/AppCompatTextView;->setTextAppearance(Landroid/content/Context;I)V

    .line 48
    iget-object v0, p0, Lskin/support/widget/SkinCompatTextView;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_0

    .line 49
    iget-object v0, p0, Lskin/support/widget/SkinCompatTextView;->cXS:Lskin/support/widget/h;

    invoke-virtual {v0, p1, p2}, Lskin/support/widget/h;->onSetTextAppearance(Landroid/content/Context;I)V

    :cond_0
    return-void
.end method

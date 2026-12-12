.class public Lskin/support/widget/SkinCompatImageButton;
.super Landroid/support/v7/widget/AppCompatImageButton;
.source "SkinCompatImageButton.java"

# interfaces
.implements Lskin/support/widget/g;


# instance fields
.field private cnK:Lskin/support/widget/a;

.field private ehz:Lskin/support/widget/d;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 18
    invoke-direct {p0, p1, v0}, Lskin/support/widget/SkinCompatImageButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 22
    sget v0, Landroid/support/v7/appcompat/R$attr;->imageButtonStyle:I

    invoke-direct {p0, p1, p2, v0}, Lskin/support/widget/SkinCompatImageButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/AppCompatImageButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 27
    new-instance p1, Lskin/support/widget/a;

    invoke-direct {p1, p0}, Lskin/support/widget/a;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lskin/support/widget/SkinCompatImageButton;->cnK:Lskin/support/widget/a;

    .line 28
    iget-object p1, p0, Lskin/support/widget/SkinCompatImageButton;->cnK:Lskin/support/widget/a;

    invoke-virtual {p1, p2, p3}, Lskin/support/widget/a;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    .line 30
    new-instance p1, Lskin/support/widget/d;

    invoke-direct {p1, p0}, Lskin/support/widget/d;-><init>(Landroid/widget/ImageView;)V

    iput-object p1, p0, Lskin/support/widget/SkinCompatImageButton;->ehz:Lskin/support/widget/d;

    .line 31
    iget-object p1, p0, Lskin/support/widget/SkinCompatImageButton;->ehz:Lskin/support/widget/d;

    invoke-virtual {p1, p2, p3}, Lskin/support/widget/d;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public aeq()V
    .locals 1

    .line 52
    iget-object v0, p0, Lskin/support/widget/SkinCompatImageButton;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 53
    iget-object v0, p0, Lskin/support/widget/SkinCompatImageButton;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0}, Lskin/support/widget/a;->aeq()V

    .line 55
    :cond_0
    iget-object v0, p0, Lskin/support/widget/SkinCompatImageButton;->ehz:Lskin/support/widget/d;

    if-eqz v0, :cond_1

    .line 56
    iget-object v0, p0, Lskin/support/widget/SkinCompatImageButton;->ehz:Lskin/support/widget/d;

    invoke-virtual {v0}, Lskin/support/widget/d;->aeq()V

    :cond_1
    return-void
.end method

.method public setBackgroundResource(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 36
    invoke-super {p0, p1}, Landroid/support/v7/widget/AppCompatImageButton;->setBackgroundResource(I)V

    .line 37
    iget-object v0, p0, Lskin/support/widget/SkinCompatImageButton;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 38
    iget-object v0, p0, Lskin/support/widget/SkinCompatImageButton;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0, p1}, Lskin/support/widget/a;->onSetBackgroundResource(I)V

    :cond_0
    return-void
.end method

.method public setImageResource(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 45
    iget-object v0, p0, Lskin/support/widget/SkinCompatImageButton;->ehz:Lskin/support/widget/d;

    if-eqz v0, :cond_0

    .line 46
    iget-object v0, p0, Lskin/support/widget/SkinCompatImageButton;->ehz:Lskin/support/widget/d;

    invoke-virtual {v0, p1}, Lskin/support/widget/d;->setImageResource(I)V

    :cond_0
    return-void
.end method

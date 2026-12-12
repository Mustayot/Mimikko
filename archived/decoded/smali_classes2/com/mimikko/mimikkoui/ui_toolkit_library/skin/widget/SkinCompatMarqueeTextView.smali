.class public Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatMarqueeTextView;
.super Lcom/mimikko/mimikkoui/toolkit/widget/MarqueeTextView;
.source "SkinCompatMarqueeTextView.java"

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
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatMarqueeTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 28
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatMarqueeTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 32
    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/toolkit/widget/MarqueeTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 34
    new-instance p1, Lskin/support/widget/a;

    invoke-direct {p1, p0}, Lskin/support/widget/a;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatMarqueeTextView;->cnK:Lskin/support/widget/a;

    .line 35
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatMarqueeTextView;->cnK:Lskin/support/widget/a;

    invoke-virtual {p1, p2, p3}, Lskin/support/widget/a;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    .line 36
    invoke-static {p0}, Lskin/support/widget/h;->u(Landroid/widget/TextView;)Lskin/support/widget/h;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatMarqueeTextView;->cXS:Lskin/support/widget/h;

    .line 37
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatMarqueeTextView;->cXS:Lskin/support/widget/h;

    invoke-virtual {p1, p2, p3}, Lskin/support/widget/h;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public aeq()V
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatMarqueeTextView;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 82
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatMarqueeTextView;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0}, Lskin/support/widget/a;->aeq()V

    .line 84
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatMarqueeTextView;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_1

    .line 85
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatMarqueeTextView;->cXS:Lskin/support/widget/h;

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

    .line 42
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MarqueeTextView;->setBackgroundResource(I)V

    .line 43
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatMarqueeTextView;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 44
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatMarqueeTextView;->cnK:Lskin/support/widget/a;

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

    .line 64
    invoke-super {p0, p1, p2, p3, p4}, Lcom/mimikko/mimikkoui/toolkit/widget/MarqueeTextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V

    .line 65
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatMarqueeTextView;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_0

    .line 66
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatMarqueeTextView;->cXS:Lskin/support/widget/h;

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

    .line 73
    invoke-super {p0, p1, p2, p3, p4}, Lcom/mimikko/mimikkoui/toolkit/widget/MarqueeTextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    .line 74
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatMarqueeTextView;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_0

    .line 75
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatMarqueeTextView;->cXS:Lskin/support/widget/h;

    invoke-virtual {v0, p1, p2, p3, p4}, Lskin/support/widget/h;->w(IIII)V

    :cond_0
    return-void
.end method

.method public setTextAppearance(I)V
    .locals 1

    .line 50
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatMarqueeTextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatMarqueeTextView;->setTextAppearance(Landroid/content/Context;I)V

    return-void
.end method

.method public setTextAppearance(Landroid/content/Context;I)V
    .locals 1

    .line 55
    invoke-super {p0, p1, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/MarqueeTextView;->setTextAppearance(Landroid/content/Context;I)V

    .line 56
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatMarqueeTextView;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_0

    .line 57
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatMarqueeTextView;->cXS:Lskin/support/widget/h;

    invoke-virtual {v0, p1, p2}, Lskin/support/widget/h;->onSetTextAppearance(Landroid/content/Context;I)V

    :cond_0
    return-void
.end method

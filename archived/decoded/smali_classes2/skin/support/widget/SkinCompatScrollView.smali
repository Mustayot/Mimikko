.class public Lskin/support/widget/SkinCompatScrollView;
.super Landroid/widget/ScrollView;
.source "SkinCompatScrollView.java"

# interfaces
.implements Lskin/support/widget/g;


# instance fields
.field private cnK:Lskin/support/widget/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 15
    invoke-direct {p0, p1, v0}, Lskin/support/widget/SkinCompatScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 19
    invoke-direct {p0, p1, p2, v0}, Lskin/support/widget/SkinCompatScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 24
    new-instance p1, Lskin/support/widget/a;

    invoke-direct {p1, p0}, Lskin/support/widget/a;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lskin/support/widget/SkinCompatScrollView;->cnK:Lskin/support/widget/a;

    .line 25
    iget-object p1, p0, Lskin/support/widget/SkinCompatScrollView;->cnK:Lskin/support/widget/a;

    invoke-virtual {p1, p2, p3}, Lskin/support/widget/a;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public aeq()V
    .locals 1

    .line 38
    iget-object v0, p0, Lskin/support/widget/SkinCompatScrollView;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 39
    iget-object v0, p0, Lskin/support/widget/SkinCompatScrollView;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0}, Lskin/support/widget/a;->aeq()V

    :cond_0
    return-void
.end method

.method public setBackgroundResource(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 30
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->setBackgroundResource(I)V

    .line 31
    iget-object v0, p0, Lskin/support/widget/SkinCompatScrollView;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 32
    iget-object v0, p0, Lskin/support/widget/SkinCompatScrollView;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0, p1}, Lskin/support/widget/a;->onSetBackgroundResource(I)V

    :cond_0
    return-void
.end method

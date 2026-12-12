.class public Lskin/support/constraint/SkinCompatConstraintLayout;
.super Landroid/support/constraint/ConstraintLayout;
.source "SkinCompatConstraintLayout.java"

# interfaces
.implements Lskin/support/widget/g;


# instance fields
.field private final cnK:Lskin/support/widget/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 18
    invoke-direct {p0, p1, v0}, Lskin/support/constraint/SkinCompatConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 22
    invoke-direct {p0, p1, p2, v0}, Lskin/support/constraint/SkinCompatConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2, p3}, Landroid/support/constraint/ConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 27
    new-instance p1, Lskin/support/widget/a;

    invoke-direct {p1, p0}, Lskin/support/widget/a;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lskin/support/constraint/SkinCompatConstraintLayout;->cnK:Lskin/support/widget/a;

    .line 28
    iget-object p1, p0, Lskin/support/constraint/SkinCompatConstraintLayout;->cnK:Lskin/support/widget/a;

    invoke-virtual {p1, p2, p3}, Lskin/support/widget/a;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public aeq()V
    .locals 1

    .line 41
    iget-object v0, p0, Lskin/support/constraint/SkinCompatConstraintLayout;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 42
    iget-object v0, p0, Lskin/support/constraint/SkinCompatConstraintLayout;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0}, Lskin/support/widget/a;->aeq()V

    :cond_0
    return-void
.end method

.method public setBackgroundResource(I)V
    .locals 1

    .line 33
    invoke-super {p0, p1}, Landroid/support/constraint/ConstraintLayout;->setBackgroundResource(I)V

    .line 34
    iget-object v0, p0, Lskin/support/constraint/SkinCompatConstraintLayout;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 35
    iget-object v0, p0, Lskin/support/constraint/SkinCompatConstraintLayout;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0, p1}, Lskin/support/widget/a;->onSetBackgroundResource(I)V

    :cond_0
    return-void
.end method

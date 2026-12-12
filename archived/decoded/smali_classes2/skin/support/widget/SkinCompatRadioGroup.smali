.class public Lskin/support/widget/SkinCompatRadioGroup;
.super Landroid/widget/RadioGroup;
.source "SkinCompatRadioGroup.java"

# interfaces
.implements Lskin/support/widget/g;


# instance fields
.field private cnK:Lskin/support/widget/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 14
    invoke-direct {p0, p1, v0}, Lskin/support/widget/SkinCompatRadioGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 18
    invoke-direct {p0, p1, p2}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 19
    new-instance p1, Lskin/support/widget/a;

    invoke-direct {p1, p0}, Lskin/support/widget/a;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lskin/support/widget/SkinCompatRadioGroup;->cnK:Lskin/support/widget/a;

    .line 20
    iget-object p1, p0, Lskin/support/widget/SkinCompatRadioGroup;->cnK:Lskin/support/widget/a;

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lskin/support/widget/a;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public aeq()V
    .locals 1

    .line 33
    iget-object v0, p0, Lskin/support/widget/SkinCompatRadioGroup;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 34
    iget-object v0, p0, Lskin/support/widget/SkinCompatRadioGroup;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0}, Lskin/support/widget/a;->aeq()V

    :cond_0
    return-void
.end method

.method public setBackgroundResource(I)V
    .locals 1

    .line 25
    invoke-super {p0, p1}, Landroid/widget/RadioGroup;->setBackgroundResource(I)V

    .line 26
    iget-object v0, p0, Lskin/support/widget/SkinCompatRadioGroup;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 27
    iget-object v0, p0, Lskin/support/widget/SkinCompatRadioGroup;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0, p1}, Lskin/support/widget/a;->onSetBackgroundResource(I)V

    :cond_0
    return-void
.end method

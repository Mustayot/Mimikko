.class public Lskin/support/design/widget/SkinMaterialAppBarLayout;
.super Landroid/support/design/widget/AppBarLayout;
.source "SkinMaterialAppBarLayout.java"

# interfaces
.implements Lskin/support/widget/g;


# instance fields
.field private cnK:Lskin/support/widget/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 18
    invoke-direct {p0, p1, v0}, Lskin/support/design/widget/SkinMaterialAppBarLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 22
    invoke-direct {p0, p1, p2}, Landroid/support/design/widget/AppBarLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 23
    new-instance p1, Lskin/support/widget/a;

    invoke-direct {p1, p0}, Lskin/support/widget/a;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lskin/support/design/widget/SkinMaterialAppBarLayout;->cnK:Lskin/support/widget/a;

    .line 24
    iget-object p1, p0, Lskin/support/design/widget/SkinMaterialAppBarLayout;->cnK:Lskin/support/widget/a;

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lskin/support/widget/a;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public aeq()V
    .locals 1

    .line 29
    iget-object v0, p0, Lskin/support/design/widget/SkinMaterialAppBarLayout;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 30
    iget-object v0, p0, Lskin/support/design/widget/SkinMaterialAppBarLayout;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0}, Lskin/support/widget/a;->aeq()V

    :cond_0
    return-void
.end method

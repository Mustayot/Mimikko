.class public abstract Ldef/bfx;
.super Ldef/bfw;
.source "BaseTabListFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bfx$a;,
        Ldef/bfx$b;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ldef/bfx$b;",
        ">",
        "Ldef/bfw;"
    }
.end annotation


# instance fields
.field protected bYc:Landroid/support/v4/view/ViewPager;

.field protected cRZ:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ldef/bfw;-><init>()V

    return-void
.end method


# virtual methods
.method protected abstract a(Ldef/bfx$b;)Landroid/support/v4/app/Fragment;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Landroid/support/v4/app/Fragment;"
        }
    .end annotation
.end method

.method protected a(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 53
    invoke-super {p0, p1, p2}, Ldef/bfw;->a(Landroid/view/View;Landroid/os/Bundle;)V

    .line 54
    invoke-virtual {p0}, Ldef/bfx;->amT()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v4/view/ViewPager;

    iput-object p1, p0, Ldef/bfx;->bYc:Landroid/support/v4/view/ViewPager;

    .line 55
    invoke-virtual {p0}, Ldef/bfx;->atJ()Landroid/support/v4/view/PagerAdapter;

    move-result-object p1

    .line 56
    invoke-virtual {p0}, Ldef/bfx;->amU()Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Ldef/bfx;->cRZ:Ljava/util/List;

    .line 57
    iget-object p2, p0, Ldef/bfx;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p2, p1}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    return-void
.end method

.method public ahz()V
    .locals 0

    return-void
.end method

.method public abstract amT()I
.end method

.method public abstract amU()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end method

.method public atH()Z
    .locals 1

    const/4 v0, 0x0

    .line 72
    invoke-virtual {p0, v0}, Ldef/bfx;->eH(Z)Z

    move-result v0

    return v0
.end method

.method protected atJ()Landroid/support/v4/view/PagerAdapter;
    .locals 2

    .line 61
    new-instance v0, Ldef/bfx$a;

    invoke-virtual {p0}, Ldef/bfx;->getChildFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldef/bfx$a;-><init>(Ldef/bfx;Landroid/support/v4/app/FragmentManager;)V

    return-object v0
.end method

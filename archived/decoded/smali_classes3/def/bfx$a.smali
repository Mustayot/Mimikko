.class public Ldef/bfx$a;
.super Landroid/support/v4/app/FragmentPagerAdapter;
.source "BaseTabListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bfx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic cSa:Ldef/bfx;


# direct methods
.method public constructor <init>(Ldef/bfx;Landroid/support/v4/app/FragmentManager;)V
    .locals 0

    .line 78
    iput-object p1, p0, Ldef/bfx$a;->cSa:Ldef/bfx;

    .line 79
    invoke-direct {p0, p2}, Landroid/support/v4/app/FragmentPagerAdapter;-><init>(Landroid/support/v4/app/FragmentManager;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 95
    iget-object v0, p0, Ldef/bfx$a;->cSa:Ldef/bfx;

    iget-object v0, v0, Ldef/bfx;->cRZ:Ljava/util/List;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bfx$a;->cSa:Ldef/bfx;

    iget-object v0, v0, Ldef/bfx;->cRZ:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getItem(I)Landroid/support/v4/app/Fragment;
    .locals 2

    .line 84
    iget-object v0, p0, Ldef/bfx$a;->cSa:Ldef/bfx;

    iget-object v1, p0, Ldef/bfx$a;->cSa:Ldef/bfx;

    iget-object v1, v1, Ldef/bfx;->cRZ:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bfx$b;

    invoke-virtual {v0, p1}, Ldef/bfx;->a(Ldef/bfx$b;)Landroid/support/v4/app/Fragment;

    move-result-object p1

    return-object p1
.end method

.method public getPageTitle(I)Ljava/lang/CharSequence;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 90
    iget-object v0, p0, Ldef/bfx$a;->cSa:Ldef/bfx;

    iget-object v0, v0, Ldef/bfx;->cRZ:Ljava/util/List;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bfx$a;->cSa:Ldef/bfx;

    iget-object v0, v0, Ldef/bfx;->cRZ:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bfx$b;

    iget-object p1, p1, Ldef/bfx$b;->title:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

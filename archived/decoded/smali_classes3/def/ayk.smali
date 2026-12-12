.class public abstract Ldef/ayk;
.super Ljava/lang/Object;
.source "BaseGestureManager.java"

# interfaces
.implements Ldef/ayn;


# instance fields
.field protected cog:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/ayk;->cog:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public aZ(F)V
    .locals 0

    return-void
.end method

.method public akk()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 25
    iget-object v0, p0, Ldef/ayk;->cog:Ljava/util/ArrayList;

    return-object v0
.end method

.method public i(Landroid/graphics/Rect;)V
    .locals 0

    return-void
.end method

.method public kR()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public lv(I)V
    .locals 1

    .line 20
    iget-object v0, p0, Ldef/ayk;->cog:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected lw(I)V
    .locals 2

    .line 48
    iget-object v0, p0, Ldef/ayk;->cog:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/ayk;->cog:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 51
    :cond_0
    iget-object v0, p0, Ldef/ayk;->cog:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 52
    iget-object v0, p0, Ldef/ayk;->cog:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public onResume()V
    .locals 0

    return-void
.end method

.method public show(I)V
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Ldef/ayk;->lw(I)V

    return-void
.end method

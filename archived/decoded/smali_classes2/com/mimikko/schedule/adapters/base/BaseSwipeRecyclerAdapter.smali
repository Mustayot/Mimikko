.class public abstract Lcom/mimikko/schedule/adapters/base/BaseSwipeRecyclerAdapter;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.source "BaseSwipeRecyclerAdapter.java"

# interfaces
.implements Ldef/wz;
.implements Ldef/xa;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
        "TT;>;",
        "Ldef/wz;",
        "Ldef/xa;"
    }
.end annotation


# instance fields
.field public aPB:Ldef/wy;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(I)V

    .line 23
    new-instance p1, Ldef/wy;

    invoke-direct {p1, p0}, Ldef/wy;-><init>(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    iput-object p1, p0, Lcom/mimikko/schedule/adapters/base/BaseSwipeRecyclerAdapter;->aPB:Ldef/wy;

    return-void
.end method

.method public constructor <init>(ILjava/util/List;)V
    .locals 0
    .param p2    # Ljava/util/List;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    .line 30
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(ILjava/util/List;)V

    .line 23
    new-instance p1, Ldef/wy;

    invoke-direct {p1, p0}, Ldef/wy;-><init>(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    iput-object p1, p0, Lcom/mimikko/schedule/adapters/base/BaseSwipeRecyclerAdapter;->aPB:Ldef/wy;

    return-void
.end method


# virtual methods
.method public Gc()V
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/mimikko/schedule/adapters/base/BaseSwipeRecyclerAdapter;->aPB:Ldef/wy;

    invoke-virtual {v0}, Ldef/wy;->Gc()V

    return-void
.end method

.method public Gd()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lcom/mimikko/schedule/adapters/base/BaseSwipeRecyclerAdapter;->aPB:Ldef/wy;

    invoke-virtual {v0}, Ldef/wy;->Gd()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public Ge()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/daimajia/swipe/SwipeLayout;",
            ">;"
        }
    .end annotation

    .line 61
    iget-object v0, p0, Lcom/mimikko/schedule/adapters/base/BaseSwipeRecyclerAdapter;->aPB:Ldef/wy;

    invoke-virtual {v0}, Ldef/wy;->Ge()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public Gf()Lcom/daimajia/swipe/util/Attributes$Mode;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/mimikko/schedule/adapters/base/BaseSwipeRecyclerAdapter;->aPB:Ldef/wy;

    invoke-virtual {v0}, Ldef/wy;->Gf()Lcom/daimajia/swipe/util/Attributes$Mode;

    move-result-object v0

    return-object v0
.end method

.method public a(Lcom/daimajia/swipe/util/Attributes$Mode;)V
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/mimikko/schedule/adapters/base/BaseSwipeRecyclerAdapter;->aPB:Ldef/wy;

    invoke-virtual {v0, p1}, Ldef/wy;->a(Lcom/daimajia/swipe/util/Attributes$Mode;)V

    return-void
.end method

.method public et(I)V
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/mimikko/schedule/adapters/base/BaseSwipeRecyclerAdapter;->aPB:Ldef/wy;

    invoke-virtual {v0, p1}, Ldef/wy;->et(I)V

    return-void
.end method

.method public eu(I)V
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/mimikko/schedule/adapters/base/BaseSwipeRecyclerAdapter;->aPB:Ldef/wy;

    invoke-virtual {v0, p1}, Ldef/wy;->eu(I)V

    return-void
.end method

.method public ev(I)Z
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/mimikko/schedule/adapters/base/BaseSwipeRecyclerAdapter;->aPB:Ldef/wy;

    invoke-virtual {v0, p1}, Ldef/wy;->ev(I)Z

    move-result p1

    return p1
.end method

.method public n(Lcom/daimajia/swipe/SwipeLayout;)V
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/mimikko/schedule/adapters/base/BaseSwipeRecyclerAdapter;->aPB:Ldef/wy;

    invoke-virtual {v0, p1}, Ldef/wy;->n(Lcom/daimajia/swipe/SwipeLayout;)V

    return-void
.end method

.method public o(Lcom/daimajia/swipe/SwipeLayout;)V
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/mimikko/schedule/adapters/base/BaseSwipeRecyclerAdapter;->aPB:Ldef/wy;

    invoke-virtual {v0, p1}, Ldef/wy;->o(Lcom/daimajia/swipe/SwipeLayout;)V

    return-void
.end method

.class public abstract Ldef/wu;
.super Landroid/support/v7/widget/RecyclerView$Adapter;
.source "RecyclerSwipeAdapter.java"

# interfaces
.implements Ldef/wz;
.implements Ldef/xa;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<VH:",
        "Landroid/support/v7/widget/RecyclerView$ViewHolder;",
        ">",
        "Landroid/support/v7/widget/RecyclerView$Adapter<",
        "TVH;>;",
        "Ldef/wz;",
        "Ldef/xa;"
    }
.end annotation


# instance fields
.field public aPB:Ldef/wy;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$Adapter;-><init>()V

    .line 16
    new-instance v0, Ldef/wy;

    invoke-direct {v0, p0}, Ldef/wy;-><init>(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    iput-object v0, p0, Ldef/wu;->aPB:Ldef/wy;

    return-void
.end method


# virtual methods
.method public Gc()V
    .locals 1

    .line 41
    iget-object v0, p0, Ldef/wu;->aPB:Ldef/wy;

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

    .line 46
    iget-object v0, p0, Ldef/wu;->aPB:Ldef/wy;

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

    .line 51
    iget-object v0, p0, Ldef/wu;->aPB:Ldef/wy;

    invoke-virtual {v0}, Ldef/wy;->Ge()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public Gf()Lcom/daimajia/swipe/util/Attributes$Mode;
    .locals 1

    .line 66
    iget-object v0, p0, Ldef/wu;->aPB:Ldef/wy;

    invoke-virtual {v0}, Ldef/wy;->Gf()Lcom/daimajia/swipe/util/Attributes$Mode;

    move-result-object v0

    return-object v0
.end method

.method public a(Lcom/daimajia/swipe/util/Attributes$Mode;)V
    .locals 1

    .line 71
    iget-object v0, p0, Ldef/wu;->aPB:Ldef/wy;

    invoke-virtual {v0, p1}, Ldef/wy;->a(Lcom/daimajia/swipe/util/Attributes$Mode;)V

    return-void
.end method

.method public et(I)V
    .locals 1

    .line 26
    iget-object v0, p0, Ldef/wu;->aPB:Ldef/wy;

    invoke-virtual {v0, p1}, Ldef/wy;->et(I)V

    return-void
.end method

.method public eu(I)V
    .locals 1

    .line 31
    iget-object v0, p0, Ldef/wu;->aPB:Ldef/wy;

    invoke-virtual {v0, p1}, Ldef/wy;->eu(I)V

    return-void
.end method

.method public ev(I)Z
    .locals 1

    .line 61
    iget-object v0, p0, Ldef/wu;->aPB:Ldef/wy;

    invoke-virtual {v0, p1}, Ldef/wy;->ev(I)Z

    move-result p1

    return p1
.end method

.method public n(Lcom/daimajia/swipe/SwipeLayout;)V
    .locals 1

    .line 36
    iget-object v0, p0, Ldef/wu;->aPB:Ldef/wy;

    invoke-virtual {v0, p1}, Ldef/wy;->n(Lcom/daimajia/swipe/SwipeLayout;)V

    return-void
.end method

.method public o(Lcom/daimajia/swipe/SwipeLayout;)V
    .locals 1

    .line 56
    iget-object v0, p0, Ldef/wu;->aPB:Ldef/wy;

    invoke-virtual {v0, p1}, Ldef/wy;->o(Lcom/daimajia/swipe/SwipeLayout;)V

    return-void
.end method

.method public abstract onBindViewHolder(Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TVH;I)V"
        }
    .end annotation
.end method

.method public abstract onCreateViewHolder(Landroid/view/ViewGroup;I)Landroid/support/v7/widget/RecyclerView$ViewHolder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "I)TVH;"
        }
    .end annotation
.end method

.class public Landroid/support/v7/widget/AbsorbRecyclerView;
.super Landroid/support/v7/widget/RecyclerView;
.source "AbsorbRecyclerView.java"


# direct methods
.method protected constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 13
    invoke-direct {p0, p1, v0}, Landroid/support/v7/widget/AbsorbRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 17
    invoke-direct {p0, p1, p2, v0}, Landroid/support/v7/widget/AbsorbRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 21
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method protected absorbGlows(II)V
    .locals 0

    return-void
.end method

.method public clearRecycler()V
    .locals 1

    .line 29
    iget-object v0, p0, Landroid/support/v7/widget/AbsorbRecyclerView;->mRecycler:Landroid/support/v7/widget/RecyclerView$Recycler;

    invoke-virtual {v0}, Landroid/support/v7/widget/RecyclerView$Recycler;->clear()V

    .line 30
    invoke-virtual {p0}, Landroid/support/v7/widget/AbsorbRecyclerView;->getRecycledViewPool()Landroid/support/v7/widget/RecyclerView$RecycledViewPool;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/widget/RecyclerView$RecycledViewPool;->clear()V

    .line 31
    invoke-virtual {p0}, Landroid/support/v7/widget/AbsorbRecyclerView;->invalidateItemDecorations()V

    return-void
.end method

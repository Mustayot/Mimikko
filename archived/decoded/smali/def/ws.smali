.class public abstract Ldef/ws;
.super Landroid/widget/BaseAdapter;
.source "BaseSwipeAdapter.java"

# interfaces
.implements Ldef/wz;
.implements Ldef/xa;


# instance fields
.field protected aPA:Ldef/ww;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 18
    new-instance v0, Ldef/ww;

    invoke-direct {v0, p0}, Ldef/ww;-><init>(Landroid/widget/BaseAdapter;)V

    iput-object v0, p0, Ldef/ws;->aPA:Ldef/ww;

    return-void
.end method


# virtual methods
.method public Gc()V
    .locals 1

    .line 76
    iget-object v0, p0, Ldef/ws;->aPA:Ldef/ww;

    invoke-virtual {v0}, Ldef/ww;->Gc()V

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

    .line 81
    iget-object v0, p0, Ldef/ws;->aPA:Ldef/ww;

    invoke-virtual {v0}, Ldef/ww;->Gd()Ljava/util/List;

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

    .line 86
    iget-object v0, p0, Ldef/ws;->aPA:Ldef/ww;

    invoke-virtual {v0}, Ldef/ww;->Ge()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public Gf()Lcom/daimajia/swipe/util/Attributes$Mode;
    .locals 1

    .line 101
    iget-object v0, p0, Ldef/ws;->aPA:Ldef/ww;

    invoke-virtual {v0}, Ldef/ww;->Gf()Lcom/daimajia/swipe/util/Attributes$Mode;

    move-result-object v0

    return-object v0
.end method

.method public abstract a(ILandroid/view/ViewGroup;)Landroid/view/View;
.end method

.method public a(Lcom/daimajia/swipe/util/Attributes$Mode;)V
    .locals 1

    .line 106
    iget-object v0, p0, Ldef/ws;->aPA:Ldef/ww;

    invoke-virtual {v0, p1}, Ldef/ww;->a(Lcom/daimajia/swipe/util/Attributes$Mode;)V

    return-void
.end method

.method public abstract d(ILandroid/view/View;)V
.end method

.method public et(I)V
    .locals 1

    .line 61
    iget-object v0, p0, Ldef/ws;->aPA:Ldef/ww;

    invoke-virtual {v0, p1}, Ldef/ww;->et(I)V

    return-void
.end method

.method public eu(I)V
    .locals 1

    .line 66
    iget-object v0, p0, Ldef/ws;->aPA:Ldef/ww;

    invoke-virtual {v0, p1}, Ldef/ww;->eu(I)V

    return-void
.end method

.method public ev(I)Z
    .locals 1

    .line 96
    iget-object v0, p0, Ldef/ws;->aPA:Ldef/ww;

    invoke-virtual {v0, p1}, Ldef/ww;->ev(I)Z

    move-result p1

    return p1
.end method

.method public abstract ew(I)I
.end method

.method public final getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    if-nez p2, :cond_0

    .line 50
    invoke-virtual {p0, p1, p3}, Ldef/ws;->a(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 51
    iget-object p3, p0, Ldef/ws;->aPA:Ldef/ww;

    invoke-virtual {p3, p2, p1}, Ldef/ww;->f(Landroid/view/View;I)V

    goto :goto_0

    .line 53
    :cond_0
    iget-object p3, p0, Ldef/ws;->aPA:Ldef/ww;

    invoke-virtual {p3, p2, p1}, Ldef/ww;->g(Landroid/view/View;I)V

    .line 55
    :goto_0
    invoke-virtual {p0, p1, p2}, Ldef/ws;->d(ILandroid/view/View;)V

    return-object p2
.end method

.method public n(Lcom/daimajia/swipe/SwipeLayout;)V
    .locals 1

    .line 71
    iget-object v0, p0, Ldef/ws;->aPA:Ldef/ww;

    invoke-virtual {v0, p1}, Ldef/ww;->n(Lcom/daimajia/swipe/SwipeLayout;)V

    return-void
.end method

.method public o(Lcom/daimajia/swipe/SwipeLayout;)V
    .locals 1

    .line 91
    iget-object v0, p0, Ldef/ws;->aPA:Ldef/ww;

    invoke-virtual {v0, p1}, Ldef/ww;->o(Lcom/daimajia/swipe/SwipeLayout;)V

    return-void
.end method

.class public abstract Ldef/wr;
.super Landroid/widget/ArrayAdapter;
.source "ArraySwipeAdapter.java"

# interfaces
.implements Ldef/wz;
.implements Ldef/xa;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Landroid/widget/ArrayAdapter;",
        "Ldef/wz;",
        "Ldef/xa;"
    }
.end annotation


# instance fields
.field private aPA:Ldef/ww;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    .line 19
    new-instance p1, Ldef/ww;

    invoke-direct {p1, p0}, Ldef/ww;-><init>(Landroid/widget/BaseAdapter;)V

    iput-object p1, p0, Ldef/wr;->aPA:Ldef/ww;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;II)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;II)V

    .line 19
    new-instance p1, Ldef/ww;

    invoke-direct {p1, p0}, Ldef/ww;-><init>(Landroid/widget/BaseAdapter;)V

    iput-object p1, p0, Ldef/wr;->aPA:Ldef/ww;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "II",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    .line 42
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;IILjava/util/List;)V

    .line 19
    new-instance p1, Ldef/ww;

    invoke-direct {p1, p0}, Ldef/ww;-><init>(Landroid/widget/BaseAdapter;)V

    iput-object p1, p0, Ldef/wr;->aPA:Ldef/ww;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;II[Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "II[TT;)V"
        }
    .end annotation

    .line 34
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;II[Ljava/lang/Object;)V

    .line 19
    new-instance p1, Ldef/ww;

    invoke-direct {p1, p0}, Ldef/ww;-><init>(Landroid/widget/BaseAdapter;)V

    iput-object p1, p0, Ldef/wr;->aPA:Ldef/ww;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    .line 38
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 19
    new-instance p1, Ldef/ww;

    invoke-direct {p1, p0}, Ldef/ww;-><init>(Landroid/widget/BaseAdapter;)V

    iput-object p1, p0, Ldef/wr;->aPA:Ldef/ww;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I[Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I[TT;)V"
        }
    .end annotation

    .line 30
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 19
    new-instance p1, Ldef/ww;

    invoke-direct {p1, p0}, Ldef/ww;-><init>(Landroid/widget/BaseAdapter;)V

    iput-object p1, p0, Ldef/wr;->aPA:Ldef/ww;

    return-void
.end method


# virtual methods
.method public Gc()V
    .locals 1

    .line 74
    iget-object v0, p0, Ldef/wr;->aPA:Ldef/ww;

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

    .line 79
    iget-object v0, p0, Ldef/wr;->aPA:Ldef/ww;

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

    .line 84
    iget-object v0, p0, Ldef/wr;->aPA:Ldef/ww;

    invoke-virtual {v0}, Ldef/ww;->Ge()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public Gf()Lcom/daimajia/swipe/util/Attributes$Mode;
    .locals 1

    .line 99
    iget-object v0, p0, Ldef/wr;->aPA:Ldef/ww;

    invoke-virtual {v0}, Ldef/ww;->Gf()Lcom/daimajia/swipe/util/Attributes$Mode;

    move-result-object v0

    return-object v0
.end method

.method public a(Lcom/daimajia/swipe/util/Attributes$Mode;)V
    .locals 1

    .line 104
    iget-object v0, p0, Ldef/wr;->aPA:Ldef/ww;

    invoke-virtual {v0, p1}, Ldef/ww;->a(Lcom/daimajia/swipe/util/Attributes$Mode;)V

    return-void
.end method

.method public et(I)V
    .locals 1

    .line 59
    iget-object v0, p0, Ldef/wr;->aPA:Ldef/ww;

    invoke-virtual {v0, p1}, Ldef/ww;->et(I)V

    return-void
.end method

.method public eu(I)V
    .locals 1

    .line 64
    iget-object v0, p0, Ldef/wr;->aPA:Ldef/ww;

    invoke-virtual {v0, p1}, Ldef/ww;->eu(I)V

    return-void
.end method

.method public ev(I)Z
    .locals 1

    .line 94
    iget-object v0, p0, Ldef/wr;->aPA:Ldef/ww;

    invoke-virtual {v0, p1}, Ldef/ww;->ev(I)Z

    move-result p1

    return p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    if-nez p2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 48
    :goto_0
    invoke-super {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    if-eqz v0, :cond_1

    .line 50
    iget-object p3, p0, Ldef/wr;->aPA:Ldef/ww;

    invoke-virtual {p3, p2, p1}, Ldef/ww;->f(Landroid/view/View;I)V

    goto :goto_1

    .line 52
    :cond_1
    iget-object p3, p0, Ldef/wr;->aPA:Ldef/ww;

    invoke-virtual {p3, p2, p1}, Ldef/ww;->g(Landroid/view/View;I)V

    :goto_1
    return-object p2
.end method

.method public n(Lcom/daimajia/swipe/SwipeLayout;)V
    .locals 1

    .line 69
    iget-object v0, p0, Ldef/wr;->aPA:Ldef/ww;

    invoke-virtual {v0, p1}, Ldef/ww;->n(Lcom/daimajia/swipe/SwipeLayout;)V

    return-void
.end method

.method public o(Lcom/daimajia/swipe/SwipeLayout;)V
    .locals 1

    .line 89
    iget-object v0, p0, Ldef/wr;->aPA:Ldef/ww;

    invoke-virtual {v0, p1}, Ldef/ww;->o(Lcom/daimajia/swipe/SwipeLayout;)V

    return-void
.end method

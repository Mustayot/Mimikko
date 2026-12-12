.class public Ldef/azu;
.super Ldef/azt;
.source "TransitionEffectClassic.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ldef/azt;-><init>()V

    return-void
.end method


# virtual methods
.method public a(FLandroid/view/View;)V
    .locals 0

    .line 8
    iget-object p1, p0, Ldef/azu;->cuh:Ldef/azt;

    if-nez p1, :cond_0

    .line 9
    invoke-virtual {p0, p2}, Ldef/azu;->bv(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public a(Landroid/view/View;Landroid/view/ViewGroup;)V
    .locals 0

    .line 22
    invoke-super {p0, p1}, Ldef/azt;->bu(Landroid/view/View;)V

    return-void
.end method

.method public amG()F
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public amH()I
    .locals 1

    const/16 v0, 0x190

    return v0
.end method

.class public Ldef/awv;
.super Landroid/widget/Scroller;
.source "ScrollerCustomDuration.java"


# instance fields
.field private bZw:D


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 18
    invoke-direct {p0, p1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    const-wide v0, 0x407f400000000000L    # 500.0

    .line 15
    iput-wide v0, p0, Ldef/awv;->bZw:D

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    const-wide p1, 0x407f400000000000L    # 500.0

    .line 15
    iput-wide p1, p0, Ldef/awv;->bZw:D

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/view/animation/Interpolator;Z)V
    .locals 0
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    .line 27
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;Z)V

    const-wide p1, 0x407f400000000000L    # 500.0

    .line 15
    iput-wide p1, p0, Ldef/awv;->bZw:D

    return-void
.end method


# virtual methods
.method public startScroll(IIIII)V
    .locals 8

    .line 39
    iget-wide v0, p0, Ldef/awv;->bZw:D

    double-to-int v7, v0

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    invoke-super/range {v2 .. v7}, Landroid/widget/Scroller;->startScroll(IIIII)V

    return-void
.end method

.method public x(D)V
    .locals 0

    .line 34
    iput-wide p1, p0, Ldef/awv;->bZw:D

    return-void
.end method

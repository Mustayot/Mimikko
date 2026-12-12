.class public Ldef/ahd;
.super Ljava/lang/Object;
.source "Math.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static aU(II)I
    .locals 1

    :goto_0
    move v0, p1

    move p1, p0

    move p0, v0

    if-gtz p0, :cond_0

    return p1

    .line 16
    :cond_0
    rem-int/2addr p1, p0

    goto :goto_0
.end method

.method public static aV(II)I
    .locals 1

    .line 27
    invoke-static {p0, p1}, Ldef/ahd;->aU(II)I

    move-result v0

    div-int/2addr p1, v0

    mul-int p0, p0, p1

    return p0
.end method

.method public static o(JJ)J
    .locals 5

    :goto_0
    move-wide v3, p0

    move-wide p0, p2

    move-wide p2, v3

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_0

    return-wide p2

    .line 7
    :cond_0
    rem-long/2addr p2, p0

    goto :goto_0
.end method

.method public static p(JJ)J
    .locals 2

    .line 23
    invoke-static {p0, p1, p2, p3}, Ldef/ahd;->o(JJ)J

    move-result-wide v0

    div-long/2addr p2, v0

    mul-long p0, p0, p2

    return-wide p0
.end method

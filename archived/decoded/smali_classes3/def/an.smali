.class public Ldef/an;
.super Ldef/ak;
.source "PathKeyframeAnimation.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/ak<",
        "Landroid/graphics/PointF;",
        ">;"
    }
.end annotation


# instance fields
.field private final hD:Landroid/graphics/PointF;

.field private final hE:[F

.field private hF:Ldef/am;

.field private hG:Landroid/graphics/PathMeasure;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Ldef/dp<",
            "Landroid/graphics/PointF;",
            ">;>;)V"
        }
    .end annotation

    .line 18
    invoke-direct {p0, p1}, Ldef/ak;-><init>(Ljava/util/List;)V

    .line 12
    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1}, Landroid/graphics/PointF;-><init>()V

    iput-object p1, p0, Ldef/an;->hD:Landroid/graphics/PointF;

    const/4 p1, 0x2

    .line 13
    new-array p1, p1, [F

    iput-object p1, p0, Ldef/an;->hE:[F

    return-void
.end method


# virtual methods
.method public synthetic a(Ldef/dp;F)Ljava/lang/Object;
    .locals 0

    .line 11
    invoke-virtual {p0, p1, p2}, Ldef/an;->e(Ldef/dp;F)Landroid/graphics/PointF;

    move-result-object p1

    return-object p1
.end method

.method public e(Ldef/dp;F)Landroid/graphics/PointF;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/dp<",
            "Landroid/graphics/PointF;",
            ">;F)",
            "Landroid/graphics/PointF;"
        }
    .end annotation

    .line 22
    move-object v0, p1

    check-cast v0, Ldef/am;

    .line 23
    invoke-virtual {v0}, Ldef/am;->getPath()Landroid/graphics/Path;

    move-result-object v1

    if-nez v1, :cond_0

    .line 25
    iget-object p1, p1, Ldef/dp;->ln:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/PointF;

    return-object p1

    .line 28
    :cond_0
    iget-object p1, p0, Ldef/an;->hx:Ldef/dy;

    if-eqz p1, :cond_1

    .line 29
    iget-object v2, p0, Ldef/an;->hx:Ldef/dy;

    iget v3, v0, Ldef/am;->eO:F

    iget-object p1, v0, Ldef/am;->lq:Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result v4

    iget-object v5, v0, Ldef/am;->ln:Ljava/lang/Object;

    iget-object v6, v0, Ldef/am;->lo:Ljava/lang/Object;

    .line 30
    invoke-virtual {p0}, Ldef/an;->ce()F

    move-result v7

    .line 31
    invoke-virtual {p0}, Ldef/an;->getProgress()F

    move-result v9

    move v8, p2

    .line 29
    invoke-virtual/range {v2 .. v9}, Ldef/dy;->b(FFLjava/lang/Object;Ljava/lang/Object;FFF)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/PointF;

    if-eqz p1, :cond_1

    return-object p1

    .line 37
    :cond_1
    iget-object p1, p0, Ldef/an;->hF:Ldef/am;

    const/4 v2, 0x0

    if-eq p1, v0, :cond_2

    .line 38
    new-instance p1, Landroid/graphics/PathMeasure;

    invoke-direct {p1, v1, v2}, Landroid/graphics/PathMeasure;-><init>(Landroid/graphics/Path;Z)V

    iput-object p1, p0, Ldef/an;->hG:Landroid/graphics/PathMeasure;

    .line 39
    iput-object v0, p0, Ldef/an;->hF:Ldef/am;

    .line 42
    :cond_2
    iget-object p1, p0, Ldef/an;->hG:Landroid/graphics/PathMeasure;

    iget-object v0, p0, Ldef/an;->hG:Landroid/graphics/PathMeasure;

    invoke-virtual {v0}, Landroid/graphics/PathMeasure;->getLength()F

    move-result v0

    mul-float p2, p2, v0

    iget-object v0, p0, Ldef/an;->hE:[F

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v0, v1}, Landroid/graphics/PathMeasure;->getPosTan(F[F[F)Z

    .line 43
    iget-object p1, p0, Ldef/an;->hD:Landroid/graphics/PointF;

    iget-object p2, p0, Ldef/an;->hE:[F

    aget p2, p2, v2

    iget-object v0, p0, Ldef/an;->hE:[F

    const/4 v1, 0x1

    aget v0, v0, v1

    invoke-virtual {p1, p2, v0}, Landroid/graphics/PointF;->set(FF)V

    .line 44
    iget-object p1, p0, Ldef/an;->hD:Landroid/graphics/PointF;

    return-object p1
.end method

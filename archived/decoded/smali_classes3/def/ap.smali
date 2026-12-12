.class public Ldef/ap;
.super Ldef/ak;
.source "ScaleKeyframeAnimation.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/ak<",
        "Ldef/dz;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/dp<",
            "Ldef/dz;",
            ">;>;)V"
        }
    .end annotation

    .line 11
    invoke-direct {p0, p1}, Ldef/ak;-><init>(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public synthetic a(Ldef/dp;F)Ljava/lang/Object;
    .locals 0

    .line 9
    invoke-virtual {p0, p1, p2}, Ldef/ap;->f(Ldef/dp;F)Ldef/dz;

    move-result-object p1

    return-object p1
.end method

.method public f(Ldef/dp;F)Ldef/dz;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/dp<",
            "Ldef/dz;",
            ">;F)",
            "Ldef/dz;"
        }
    .end annotation

    .line 15
    iget-object v0, p1, Ldef/dp;->ln:Ljava/lang/Object;

    if-eqz v0, :cond_1

    iget-object v0, p1, Ldef/dp;->lo:Ljava/lang/Object;

    if-eqz v0, :cond_1

    .line 18
    iget-object v0, p1, Ldef/dp;->ln:Ljava/lang/Object;

    check-cast v0, Ldef/dz;

    .line 19
    iget-object v1, p1, Ldef/dp;->lo:Ljava/lang/Object;

    move-object v9, v1

    check-cast v9, Ldef/dz;

    .line 21
    iget-object v1, p0, Ldef/ap;->hx:Ldef/dy;

    if-eqz v1, :cond_0

    .line 23
    iget-object v1, p0, Ldef/ap;->hx:Ldef/dy;

    iget v2, p1, Ldef/dp;->eO:F

    iget-object p1, p1, Ldef/dp;->lq:Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result v3

    .line 25
    invoke-virtual {p0}, Ldef/ap;->ce()F

    move-result v7

    invoke-virtual {p0}, Ldef/ap;->getProgress()F

    move-result v8

    move-object v4, v0

    move-object v5, v9

    move v6, p2

    .line 23
    invoke-virtual/range {v1 .. v8}, Ldef/dy;->b(FFLjava/lang/Object;Ljava/lang/Object;FFF)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/dz;

    if-eqz p1, :cond_0

    return-object p1

    .line 31
    :cond_0
    new-instance p1, Ldef/dz;

    .line 32
    invoke-virtual {v0}, Ldef/dz;->getScaleX()F

    move-result v1

    invoke-virtual {v9}, Ldef/dz;->getScaleX()F

    move-result v2

    invoke-static {v1, v2, p2}, Ldef/dm;->lerp(FFF)F

    move-result v1

    .line 33
    invoke-virtual {v0}, Ldef/dz;->getScaleY()F

    move-result v0

    invoke-virtual {v9}, Ldef/dz;->getScaleY()F

    move-result v2

    invoke-static {v0, v2, p2}, Ldef/dm;->lerp(FFF)F

    move-result p2

    invoke-direct {p1, v1, p2}, Ldef/dz;-><init>(FF)V

    return-object p1

    .line 16
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Missing values for keyframe."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

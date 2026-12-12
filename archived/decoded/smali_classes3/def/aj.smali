.class public Ldef/aj;
.super Ldef/ak;
.source "IntegerKeyframeAnimation.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/ak<",
        "Ljava/lang/Integer;",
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
            "Ljava/lang/Integer;",
            ">;>;)V"
        }
    .end annotation

    .line 11
    invoke-direct {p0, p1}, Ldef/ak;-><init>(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method synthetic a(Ldef/dp;F)Ljava/lang/Object;
    .locals 0

    .line 8
    invoke-virtual {p0, p1, p2}, Ldef/aj;->b(Ldef/dp;F)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method b(Ldef/dp;F)Ljava/lang/Integer;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/dp<",
            "Ljava/lang/Integer;",
            ">;F)",
            "Ljava/lang/Integer;"
        }
    .end annotation

    .line 15
    iget-object v0, p1, Ldef/dp;->ln:Ljava/lang/Object;

    if-eqz v0, :cond_1

    iget-object v0, p1, Ldef/dp;->lo:Ljava/lang/Object;

    if-eqz v0, :cond_1

    .line 19
    iget-object v0, p0, Ldef/aj;->hx:Ldef/dy;

    if-eqz v0, :cond_0

    .line 21
    iget-object v1, p0, Ldef/aj;->hx:Ldef/dy;

    iget v2, p1, Ldef/dp;->eO:F

    iget-object v0, p1, Ldef/dp;->lq:Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v3

    iget-object v4, p1, Ldef/dp;->ln:Ljava/lang/Object;

    iget-object v5, p1, Ldef/dp;->lo:Ljava/lang/Object;

    .line 23
    invoke-virtual {p0}, Ldef/aj;->ce()F

    move-result v7

    invoke-virtual {p0}, Ldef/aj;->getProgress()F

    move-result v8

    move v6, p2

    .line 21
    invoke-virtual/range {v1 .. v8}, Ldef/dy;->b(FFLjava/lang/Object;Ljava/lang/Object;FFF)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    return-object v0

    .line 29
    :cond_0
    iget-object v0, p1, Ldef/dp;->ln:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object p1, p1, Ldef/dp;->lo:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v0, p1, p2}, Ldef/dm;->lerp(IIF)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 16
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Missing values for keyframe."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

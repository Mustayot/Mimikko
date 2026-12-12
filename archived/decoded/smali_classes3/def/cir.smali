.class abstract Ldef/cir;
.super Ldef/cip;
.source "AbstractQueryWithLimit.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/cip<",
        "TT;>;"
    }
.end annotation


# instance fields
.field protected final edJ:I

.field protected final edK:I


# direct methods
.method protected constructor <init>(Ldef/chq;Ljava/lang/String;[Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/chq<",
            "TT;*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "II)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0, p1, p2, p3}, Ldef/cip;-><init>(Ldef/chq;Ljava/lang/String;[Ljava/lang/String;)V

    .line 34
    iput p4, p0, Ldef/cir;->edJ:I

    .line 35
    iput p5, p0, Ldef/cir;->edK:I

    return-void
.end method


# virtual methods
.method public synthetic m(ILjava/lang/Object;)Ldef/cip;
    .locals 0

    .line 27
    invoke-virtual {p0, p1, p2}, Ldef/cir;->n(ILjava/lang/Object;)Ldef/cir;

    move-result-object p1

    return-object p1
.end method

.method public n(ILjava/lang/Object;)Ldef/cir;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Object;",
            ")",
            "Ldef/cir<",
            "TT;>;"
        }
    .end annotation

    if-ltz p1, :cond_1

    .line 43
    iget v0, p0, Ldef/cir;->edJ:I

    if-eq p1, v0, :cond_0

    iget v0, p0, Ldef/cir;->edK:I

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 44
    :cond_0
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Illegal parameter index: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 46
    :cond_1
    :goto_0
    invoke-super {p0, p1, p2}, Ldef/cip;->m(ILjava/lang/Object;)Ldef/cip;

    move-result-object p1

    check-cast p1, Ldef/cir;

    return-object p1
.end method

.method public sZ(I)V
    .locals 2

    .line 55
    invoke-virtual {p0}, Ldef/cir;->aYC()V

    .line 56
    iget v0, p0, Ldef/cir;->edJ:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 59
    iget-object v0, p0, Ldef/cir;->edF:[Ljava/lang/String;

    iget v1, p0, Ldef/cir;->edJ:I

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    return-void

    .line 57
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Limit must be set with QueryBuilder before it can be used here"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setOffset(I)V
    .locals 2

    .line 68
    invoke-virtual {p0}, Ldef/cir;->aYC()V

    .line 69
    iget v0, p0, Ldef/cir;->edK:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 72
    iget-object v0, p0, Ldef/cir;->edF:[Ljava/lang/String;

    iget v1, p0, Ldef/cir;->edK:I

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    return-void

    .line 70
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Offset must be set with QueryBuilder before it can be used here"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

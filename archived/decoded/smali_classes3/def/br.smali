.class public Ldef/br;
.super Ldef/bv;
.source "AnimatableTextFrame.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bv<",
        "Ldef/bb;",
        "Ldef/bb;",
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
            "Ldef/bb;",
            ">;>;)V"
        }
    .end annotation

    .line 12
    invoke-direct {p0, p1}, Ldef/bv;-><init>(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public synthetic cB()Ldef/af;
    .locals 1

    .line 9
    invoke-virtual {p0}, Ldef/br;->cC()Ldef/as;

    move-result-object v0

    return-object v0
.end method

.method public cC()Ldef/as;
    .locals 2

    .line 16
    new-instance v0, Ldef/as;

    iget-object v1, p0, Ldef/br;->hw:Ljava/util/List;

    invoke-direct {v0, v1}, Ldef/as;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public bridge synthetic toString()Ljava/lang/String;
    .locals 1

    .line 9
    invoke-super {p0}, Ldef/bv;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

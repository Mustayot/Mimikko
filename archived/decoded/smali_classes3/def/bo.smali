.class public Ldef/bo;
.super Ldef/bv;
.source "AnimatableScaleValue.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bv<",
        "Ldef/dz;",
        "Ldef/dz;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 2

    .line 13
    new-instance v0, Ldef/dz;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v1}, Ldef/dz;-><init>(FF)V

    invoke-direct {p0, v0}, Ldef/bo;-><init>(Ldef/dz;)V

    return-void
.end method

.method public constructor <init>(Ldef/dz;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Ldef/bv;-><init>(Ljava/lang/Object;)V

    return-void
.end method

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

    .line 21
    invoke-direct {p0, p1}, Ldef/bv;-><init>(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public cB()Ldef/af;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/af<",
            "Ldef/dz;",
            "Ldef/dz;",
            ">;"
        }
    .end annotation

    .line 25
    new-instance v0, Ldef/ap;

    iget-object v1, p0, Ldef/bo;->hw:Ljava/util/List;

    invoke-direct {v0, v1}, Ldef/ap;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public bridge synthetic toString()Ljava/lang/String;
    .locals 1

    .line 10
    invoke-super {p0}, Ldef/bv;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

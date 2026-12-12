.class public Ldef/bq;
.super Ljava/lang/Object;
.source "AnimatableSplitDimensionPathValue.java"

# interfaces
.implements Ldef/bu;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/bu<",
        "Landroid/graphics/PointF;",
        "Landroid/graphics/PointF;",
        ">;"
    }
.end annotation


# instance fields
.field private final iD:Ldef/bj;

.field private final iE:Ldef/bj;


# direct methods
.method public constructor <init>(Ldef/bj;Ldef/bj;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Ldef/bq;->iD:Ldef/bj;

    .line 16
    iput-object p2, p0, Ldef/bq;->iE:Ldef/bj;

    return-void
.end method


# virtual methods
.method public cB()Ldef/af;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/af<",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation

    .line 20
    new-instance v0, Ldef/ar;

    iget-object v1, p0, Ldef/bq;->iD:Ldef/bj;

    .line 21
    invoke-virtual {v1}, Ldef/bj;->cB()Ldef/af;

    move-result-object v1

    iget-object v2, p0, Ldef/bq;->iE:Ldef/bj;

    invoke-virtual {v2}, Ldef/bj;->cB()Ldef/af;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ldef/ar;-><init>(Ldef/af;Ldef/af;)V

    return-object v0
.end method

.class public Lcom/airbnb/lottie/model/content/PolystarShape;
.super Ljava/lang/Object;
.source "PolystarShape.java"

# interfaces
.implements Lcom/airbnb/lottie/model/content/b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/airbnb/lottie/model/content/PolystarShape$Type;
    }
.end annotation


# instance fields
.field private final hd:Lcom/airbnb/lottie/model/content/PolystarShape$Type;

.field private final iK:Ldef/bu;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bu<",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation
.end field

.field private final iM:Ldef/bj;

.field private final jn:Ldef/bj;

.field private final jo:Ldef/bj;

.field private final jp:Ldef/bj;

.field private final jq:Ldef/bj;

.field private final jr:Ldef/bj;

.field private final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/airbnb/lottie/model/content/PolystarShape$Type;Ldef/bj;Ldef/bu;Ldef/bj;Ldef/bj;Ldef/bj;Ldef/bj;Ldef/bj;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/airbnb/lottie/model/content/PolystarShape$Type;",
            "Ldef/bj;",
            "Ldef/bu<",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/PointF;",
            ">;",
            "Ldef/bj;",
            "Ldef/bj;",
            "Ldef/bj;",
            "Ldef/bj;",
            "Ldef/bj;",
            ")V"
        }
    .end annotation

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/airbnb/lottie/model/content/PolystarShape;->name:Ljava/lang/String;

    .line 49
    iput-object p2, p0, Lcom/airbnb/lottie/model/content/PolystarShape;->hd:Lcom/airbnb/lottie/model/content/PolystarShape$Type;

    .line 50
    iput-object p3, p0, Lcom/airbnb/lottie/model/content/PolystarShape;->jn:Ldef/bj;

    .line 51
    iput-object p4, p0, Lcom/airbnb/lottie/model/content/PolystarShape;->iK:Ldef/bu;

    .line 52
    iput-object p5, p0, Lcom/airbnb/lottie/model/content/PolystarShape;->iM:Ldef/bj;

    .line 53
    iput-object p6, p0, Lcom/airbnb/lottie/model/content/PolystarShape;->jo:Ldef/bj;

    .line 54
    iput-object p7, p0, Lcom/airbnb/lottie/model/content/PolystarShape;->jp:Ldef/bj;

    .line 55
    iput-object p8, p0, Lcom/airbnb/lottie/model/content/PolystarShape;->jq:Ldef/bj;

    .line 56
    iput-object p9, p0, Lcom/airbnb/lottie/model/content/PolystarShape;->jr:Ldef/bj;

    return-void
.end method


# virtual methods
.method public a(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/a;)Ldef/m;
    .locals 1

    .line 96
    new-instance v0, Ldef/y;

    invoke-direct {v0, p1, p2, p0}, Ldef/y;-><init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/a;Lcom/airbnb/lottie/model/content/PolystarShape;)V

    return-object v0
.end method

.method public cE()Ldef/bu;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bu<",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation

    .line 72
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/PolystarShape;->iK:Ldef/bu;

    return-object v0
.end method

.method public cG()Ldef/bj;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/PolystarShape;->iM:Ldef/bj;

    return-object v0
.end method

.method public dd()Lcom/airbnb/lottie/model/content/PolystarShape$Type;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/PolystarShape;->hd:Lcom/airbnb/lottie/model/content/PolystarShape$Type;

    return-object v0
.end method

.method public de()Ldef/bj;
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/PolystarShape;->jn:Ldef/bj;

    return-object v0
.end method

.method public df()Ldef/bj;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/PolystarShape;->jo:Ldef/bj;

    return-object v0
.end method

.method public dg()Ldef/bj;
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/PolystarShape;->jp:Ldef/bj;

    return-object v0
.end method

.method public dh()Ldef/bj;
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/PolystarShape;->jq:Ldef/bj;

    return-object v0
.end method

.method public di()Ldef/bj;
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/PolystarShape;->jr:Ldef/bj;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/PolystarShape;->name:Ljava/lang/String;

    return-object v0
.end method

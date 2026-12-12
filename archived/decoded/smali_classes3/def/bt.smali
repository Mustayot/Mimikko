.class public Ldef/bt;
.super Ljava/lang/Object;
.source "AnimatableTransform.java"

# interfaces
.implements Lcom/airbnb/lottie/model/content/b;
.implements Ldef/w;


# instance fields
.field private final iJ:Ldef/bm;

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

.field private final iL:Ldef/bo;

.field private final iM:Ldef/bj;

.field private final iN:Ldef/bl;

.field private final iO:Ldef/bj;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private final iP:Ldef/bj;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 8

    .line 25
    new-instance v1, Ldef/bm;

    invoke-direct {v1}, Ldef/bm;-><init>()V

    new-instance v2, Ldef/bm;

    invoke-direct {v2}, Ldef/bm;-><init>()V

    new-instance v3, Ldef/bo;

    invoke-direct {v3}, Ldef/bo;-><init>()V

    new-instance v4, Ldef/bj;

    invoke-direct {v4}, Ldef/bj;-><init>()V

    new-instance v5, Ldef/bl;

    invoke-direct {v5}, Ldef/bl;-><init>()V

    new-instance v6, Ldef/bj;

    invoke-direct {v6}, Ldef/bj;-><init>()V

    new-instance v7, Ldef/bj;

    invoke-direct {v7}, Ldef/bj;-><init>()V

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Ldef/bt;-><init>(Ldef/bm;Ldef/bu;Ldef/bo;Ldef/bj;Ldef/bl;Ldef/bj;Ldef/bj;)V

    return-void
.end method

.method public constructor <init>(Ldef/bm;Ldef/bu;Ldef/bo;Ldef/bj;Ldef/bl;Ldef/bj;Ldef/bj;)V
    .locals 0
    .param p6    # Ldef/bj;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p7    # Ldef/bj;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bm;",
            "Ldef/bu<",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/PointF;",
            ">;",
            "Ldef/bo;",
            "Ldef/bj;",
            "Ldef/bl;",
            "Ldef/bj;",
            "Ldef/bj;",
            ")V"
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Ldef/bt;->iJ:Ldef/bm;

    .line 41
    iput-object p2, p0, Ldef/bt;->iK:Ldef/bu;

    .line 42
    iput-object p3, p0, Ldef/bt;->iL:Ldef/bo;

    .line 43
    iput-object p4, p0, Ldef/bt;->iM:Ldef/bj;

    .line 44
    iput-object p5, p0, Ldef/bt;->iN:Ldef/bl;

    .line 45
    iput-object p6, p0, Ldef/bt;->iO:Ldef/bj;

    .line 46
    iput-object p7, p0, Ldef/bt;->iP:Ldef/bj;

    return-void
.end method


# virtual methods
.method public a(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/a;)Ldef/m;
    .locals 0
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public cD()Ldef/bm;
    .locals 1

    .line 50
    iget-object v0, p0, Ldef/bt;->iJ:Ldef/bm;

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

    .line 54
    iget-object v0, p0, Ldef/bt;->iK:Ldef/bu;

    return-object v0
.end method

.method public cF()Ldef/bo;
    .locals 1

    .line 58
    iget-object v0, p0, Ldef/bt;->iL:Ldef/bo;

    return-object v0
.end method

.method public cG()Ldef/bj;
    .locals 1

    .line 62
    iget-object v0, p0, Ldef/bt;->iM:Ldef/bj;

    return-object v0
.end method

.method public cH()Ldef/bl;
    .locals 1

    .line 66
    iget-object v0, p0, Ldef/bt;->iN:Ldef/bl;

    return-object v0
.end method

.method public cI()Ldef/bj;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 70
    iget-object v0, p0, Ldef/bt;->iO:Ldef/bj;

    return-object v0
.end method

.method public cJ()Ldef/bj;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 74
    iget-object v0, p0, Ldef/bt;->iP:Ldef/bj;

    return-object v0
.end method

.method public cK()Ldef/at;
    .locals 1

    .line 78
    new-instance v0, Ldef/at;

    invoke-direct {v0, p0}, Ldef/at;-><init>(Ldef/bt;)V

    return-object v0
.end method

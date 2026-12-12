.class public Lcom/airbnb/lottie/model/content/e;
.super Ljava/lang/Object;
.source "GradientStroke.java"

# interfaces
.implements Lcom/airbnb/lottie/model/content/b;


# instance fields
.field private final iN:Ldef/bl;

.field private final iU:Lcom/airbnb/lottie/model/content/GradientType;

.field private final iW:Ldef/bk;

.field private final iX:Ldef/bn;

.field private final iY:Ldef/bn;

.field private final jb:Ldef/bj;

.field private final jc:Lcom/airbnb/lottie/model/content/ShapeStroke$LineCapType;

.field private final jd:Lcom/airbnb/lottie/model/content/ShapeStroke$LineJoinType;

.field private final je:F

.field private final jf:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/bj;",
            ">;"
        }
    .end annotation
.end field

.field private final jg:Ldef/bj;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/airbnb/lottie/model/content/GradientType;Ldef/bk;Ldef/bl;Ldef/bn;Ldef/bn;Ldef/bj;Lcom/airbnb/lottie/model/content/ShapeStroke$LineCapType;Lcom/airbnb/lottie/model/content/ShapeStroke$LineJoinType;FLjava/util/List;Ldef/bj;)V
    .locals 0
    .param p12    # Ldef/bj;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/airbnb/lottie/model/content/GradientType;",
            "Ldef/bk;",
            "Ldef/bl;",
            "Ldef/bn;",
            "Ldef/bn;",
            "Ldef/bj;",
            "Lcom/airbnb/lottie/model/content/ShapeStroke$LineCapType;",
            "Lcom/airbnb/lottie/model/content/ShapeStroke$LineJoinType;",
            "F",
            "Ljava/util/List<",
            "Ldef/bj;",
            ">;",
            "Ldef/bj;",
            ")V"
        }
    .end annotation

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/airbnb/lottie/model/content/e;->name:Ljava/lang/String;

    .line 39
    iput-object p2, p0, Lcom/airbnb/lottie/model/content/e;->iU:Lcom/airbnb/lottie/model/content/GradientType;

    .line 40
    iput-object p3, p0, Lcom/airbnb/lottie/model/content/e;->iW:Ldef/bk;

    .line 41
    iput-object p4, p0, Lcom/airbnb/lottie/model/content/e;->iN:Ldef/bl;

    .line 42
    iput-object p5, p0, Lcom/airbnb/lottie/model/content/e;->iX:Ldef/bn;

    .line 43
    iput-object p6, p0, Lcom/airbnb/lottie/model/content/e;->iY:Ldef/bn;

    .line 44
    iput-object p7, p0, Lcom/airbnb/lottie/model/content/e;->jb:Ldef/bj;

    .line 45
    iput-object p8, p0, Lcom/airbnb/lottie/model/content/e;->jc:Lcom/airbnb/lottie/model/content/ShapeStroke$LineCapType;

    .line 46
    iput-object p9, p0, Lcom/airbnb/lottie/model/content/e;->jd:Lcom/airbnb/lottie/model/content/ShapeStroke$LineJoinType;

    .line 47
    iput p10, p0, Lcom/airbnb/lottie/model/content/e;->je:F

    .line 48
    iput-object p11, p0, Lcom/airbnb/lottie/model/content/e;->jf:Ljava/util/List;

    .line 49
    iput-object p12, p0, Lcom/airbnb/lottie/model/content/e;->jg:Ldef/bj;

    return-void
.end method


# virtual methods
.method public a(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/a;)Ldef/m;
    .locals 1

    .line 101
    new-instance v0, Ldef/s;

    invoke-direct {v0, p1, p2, p0}, Ldef/s;-><init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/a;Lcom/airbnb/lottie/model/content/e;)V

    return-object v0
.end method

.method public cH()Ldef/bl;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/e;->iN:Ldef/bl;

    return-object v0
.end method

.method public cO()Lcom/airbnb/lottie/model/content/GradientType;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/e;->iU:Lcom/airbnb/lottie/model/content/GradientType;

    return-object v0
.end method

.method public cP()Ldef/bk;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/e;->iW:Ldef/bk;

    return-object v0
.end method

.method public cQ()Ldef/bn;
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/e;->iX:Ldef/bn;

    return-object v0
.end method

.method public cR()Ldef/bn;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/e;->iY:Ldef/bn;

    return-object v0
.end method

.method public cU()Ldef/bj;
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/e;->jb:Ldef/bj;

    return-object v0
.end method

.method public cV()Lcom/airbnb/lottie/model/content/ShapeStroke$LineCapType;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/e;->jc:Lcom/airbnb/lottie/model/content/ShapeStroke$LineCapType;

    return-object v0
.end method

.method public cW()Lcom/airbnb/lottie/model/content/ShapeStroke$LineJoinType;
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/e;->jd:Lcom/airbnb/lottie/model/content/ShapeStroke$LineJoinType;

    return-object v0
.end method

.method public cX()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/bj;",
            ">;"
        }
    .end annotation

    .line 89
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/e;->jf:Ljava/util/List;

    return-object v0
.end method

.method public cY()Ldef/bj;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 93
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/e;->jg:Ldef/bj;

    return-object v0
.end method

.method public cZ()F
    .locals 1

    .line 97
    iget v0, p0, Lcom/airbnb/lottie/model/content/e;->je:F

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/e;->name:Ljava/lang/String;

    return-object v0
.end method

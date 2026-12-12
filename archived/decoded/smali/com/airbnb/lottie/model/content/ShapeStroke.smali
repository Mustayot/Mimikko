.class public Lcom/airbnb/lottie/model/content/ShapeStroke;
.super Ljava/lang/Object;
.source "ShapeStroke.java"

# interfaces
.implements Lcom/airbnb/lottie/model/content/b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/airbnb/lottie/model/content/ShapeStroke$LineJoinType;,
        Lcom/airbnb/lottie/model/content/ShapeStroke$LineCapType;
    }
.end annotation


# instance fields
.field private final iF:Ldef/bi;

.field private final iN:Ldef/bl;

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

.field private final jv:Ldef/bj;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ldef/bj;Ljava/util/List;Ldef/bi;Ldef/bl;Ldef/bj;Lcom/airbnb/lottie/model/content/ShapeStroke$LineCapType;Lcom/airbnb/lottie/model/content/ShapeStroke$LineJoinType;F)V
    .locals 0
    .param p2    # Ldef/bj;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ldef/bj;",
            "Ljava/util/List<",
            "Ldef/bj;",
            ">;",
            "Ldef/bi;",
            "Ldef/bl;",
            "Ldef/bj;",
            "Lcom/airbnb/lottie/model/content/ShapeStroke$LineCapType;",
            "Lcom/airbnb/lottie/model/content/ShapeStroke$LineJoinType;",
            "F)V"
        }
    .end annotation

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-object p1, p0, Lcom/airbnb/lottie/model/content/ShapeStroke;->name:Ljava/lang/String;

    .line 68
    iput-object p2, p0, Lcom/airbnb/lottie/model/content/ShapeStroke;->jv:Ldef/bj;

    .line 69
    iput-object p3, p0, Lcom/airbnb/lottie/model/content/ShapeStroke;->jf:Ljava/util/List;

    .line 70
    iput-object p4, p0, Lcom/airbnb/lottie/model/content/ShapeStroke;->iF:Ldef/bi;

    .line 71
    iput-object p5, p0, Lcom/airbnb/lottie/model/content/ShapeStroke;->iN:Ldef/bl;

    .line 72
    iput-object p6, p0, Lcom/airbnb/lottie/model/content/ShapeStroke;->jb:Ldef/bj;

    .line 73
    iput-object p7, p0, Lcom/airbnb/lottie/model/content/ShapeStroke;->jc:Lcom/airbnb/lottie/model/content/ShapeStroke$LineCapType;

    .line 74
    iput-object p8, p0, Lcom/airbnb/lottie/model/content/ShapeStroke;->jd:Lcom/airbnb/lottie/model/content/ShapeStroke$LineJoinType;

    .line 75
    iput p9, p0, Lcom/airbnb/lottie/model/content/ShapeStroke;->je:F

    return-void
.end method


# virtual methods
.method public a(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/a;)Ldef/m;
    .locals 1

    .line 79
    new-instance v0, Ldef/ac;

    invoke-direct {v0, p1, p2, p0}, Ldef/ac;-><init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/a;Lcom/airbnb/lottie/model/content/ShapeStroke;)V

    return-object v0
.end method

.method public cH()Ldef/bl;
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/ShapeStroke;->iN:Ldef/bl;

    return-object v0
.end method

.method public cU()Ldef/bj;
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/ShapeStroke;->jb:Ldef/bj;

    return-object v0
.end method

.method public cV()Lcom/airbnb/lottie/model/content/ShapeStroke$LineCapType;
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/ShapeStroke;->jc:Lcom/airbnb/lottie/model/content/ShapeStroke$LineCapType;

    return-object v0
.end method

.method public cW()Lcom/airbnb/lottie/model/content/ShapeStroke$LineJoinType;
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/ShapeStroke;->jd:Lcom/airbnb/lottie/model/content/ShapeStroke$LineJoinType;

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

    .line 99
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/ShapeStroke;->jf:Ljava/util/List;

    return-object v0
.end method

.method public cY()Ldef/bj;
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/ShapeStroke;->jv:Ldef/bj;

    return-object v0
.end method

.method public cZ()F
    .locals 1

    .line 115
    iget v0, p0, Lcom/airbnb/lottie/model/content/ShapeStroke;->je:F

    return v0
.end method

.method public dp()Ldef/bi;
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/ShapeStroke;->iF:Ldef/bi;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/ShapeStroke;->name:Ljava/lang/String;

    return-object v0
.end method

.class public Lcom/airbnb/lottie/model/content/a;
.super Ljava/lang/Object;
.source "CircleShape.java"

# interfaces
.implements Lcom/airbnb/lottie/model/content/b;


# instance fields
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

.field private final iQ:Ldef/bn;

.field private final iR:Z

.field private final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ldef/bu;Ldef/bn;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ldef/bu<",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/PointF;",
            ">;",
            "Ldef/bn;",
            "Z)V"
        }
    .end annotation

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/airbnb/lottie/model/content/a;->name:Ljava/lang/String;

    .line 21
    iput-object p2, p0, Lcom/airbnb/lottie/model/content/a;->iK:Ldef/bu;

    .line 22
    iput-object p3, p0, Lcom/airbnb/lottie/model/content/a;->iQ:Ldef/bn;

    .line 23
    iput-boolean p4, p0, Lcom/airbnb/lottie/model/content/a;->iR:Z

    return-void
.end method


# virtual methods
.method public a(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/a;)Ldef/m;
    .locals 1

    .line 27
    new-instance v0, Ldef/p;

    invoke-direct {v0, p1, p2, p0}, Ldef/p;-><init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/a;Lcom/airbnb/lottie/model/content/a;)V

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

    .line 35
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/a;->iK:Ldef/bu;

    return-object v0
.end method

.method public cL()Ldef/bn;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/a;->iQ:Ldef/bn;

    return-object v0
.end method

.method public cM()Z
    .locals 1

    .line 43
    iget-boolean v0, p0, Lcom/airbnb/lottie/model/content/a;->iR:Z

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/a;->name:Ljava/lang/String;

    return-object v0
.end method

.class public Lcom/airbnb/lottie/model/content/d;
.super Ljava/lang/Object;
.source "GradientFill.java"

# interfaces
.implements Lcom/airbnb/lottie/model/content/b;


# instance fields
.field private final iN:Ldef/bl;

.field private final iU:Lcom/airbnb/lottie/model/content/GradientType;

.field private final iV:Landroid/graphics/Path$FillType;

.field private final iW:Ldef/bk;

.field private final iX:Ldef/bn;

.field private final iY:Ldef/bn;

.field private final iZ:Ldef/bj;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private final ja:Ldef/bj;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/airbnb/lottie/model/content/GradientType;Landroid/graphics/Path$FillType;Ldef/bk;Ldef/bl;Ldef/bn;Ldef/bn;Ldef/bj;Ldef/bj;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p2, p0, Lcom/airbnb/lottie/model/content/d;->iU:Lcom/airbnb/lottie/model/content/GradientType;

    .line 33
    iput-object p3, p0, Lcom/airbnb/lottie/model/content/d;->iV:Landroid/graphics/Path$FillType;

    .line 34
    iput-object p4, p0, Lcom/airbnb/lottie/model/content/d;->iW:Ldef/bk;

    .line 35
    iput-object p5, p0, Lcom/airbnb/lottie/model/content/d;->iN:Ldef/bl;

    .line 36
    iput-object p6, p0, Lcom/airbnb/lottie/model/content/d;->iX:Ldef/bn;

    .line 37
    iput-object p7, p0, Lcom/airbnb/lottie/model/content/d;->iY:Ldef/bn;

    .line 38
    iput-object p1, p0, Lcom/airbnb/lottie/model/content/d;->name:Ljava/lang/String;

    .line 39
    iput-object p8, p0, Lcom/airbnb/lottie/model/content/d;->iZ:Ldef/bj;

    .line 40
    iput-object p9, p0, Lcom/airbnb/lottie/model/content/d;->ja:Ldef/bj;

    return-void
.end method


# virtual methods
.method public a(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/a;)Ldef/m;
    .locals 1

    .line 80
    new-instance v0, Ldef/r;

    invoke-direct {v0, p1, p2, p0}, Ldef/r;-><init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/a;Lcom/airbnb/lottie/model/content/d;)V

    return-object v0
.end method

.method public cH()Ldef/bl;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/d;->iN:Ldef/bl;

    return-object v0
.end method

.method public cO()Lcom/airbnb/lottie/model/content/GradientType;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/d;->iU:Lcom/airbnb/lottie/model/content/GradientType;

    return-object v0
.end method

.method public cP()Ldef/bk;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/d;->iW:Ldef/bk;

    return-object v0
.end method

.method public cQ()Ldef/bn;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/d;->iX:Ldef/bn;

    return-object v0
.end method

.method public cR()Ldef/bn;
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/d;->iY:Ldef/bn;

    return-object v0
.end method

.method cS()Ldef/bj;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 72
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/d;->iZ:Ldef/bj;

    return-object v0
.end method

.method cT()Ldef/bj;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 76
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/d;->ja:Ldef/bj;

    return-object v0
.end method

.method public getFillType()Landroid/graphics/Path$FillType;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/d;->iV:Landroid/graphics/Path$FillType;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/d;->name:Ljava/lang/String;

    return-object v0
.end method

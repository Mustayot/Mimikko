.class public Lcom/airbnb/lottie/model/content/Mask;
.super Ljava/lang/Object;
.source "Mask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/airbnb/lottie/model/content/Mask$MaskMode;
    }
.end annotation


# instance fields
.field private final iN:Ldef/bl;

.field private final ji:Lcom/airbnb/lottie/model/content/Mask$MaskMode;

.field private final jj:Ldef/bp;


# direct methods
.method public constructor <init>(Lcom/airbnb/lottie/model/content/Mask$MaskMode;Ldef/bp;Ldef/bl;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/airbnb/lottie/model/content/Mask;->ji:Lcom/airbnb/lottie/model/content/Mask$MaskMode;

    .line 19
    iput-object p2, p0, Lcom/airbnb/lottie/model/content/Mask;->jj:Ldef/bp;

    .line 20
    iput-object p3, p0, Lcom/airbnb/lottie/model/content/Mask;->iN:Ldef/bl;

    return-void
.end method


# virtual methods
.method public cH()Ldef/bl;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/Mask;->iN:Ldef/bl;

    return-object v0
.end method

.method public da()Lcom/airbnb/lottie/model/content/Mask$MaskMode;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/Mask;->ji:Lcom/airbnb/lottie/model/content/Mask$MaskMode;

    return-object v0
.end method

.method public db()Ldef/bp;
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/Mask;->jj:Ldef/bp;

    return-object v0
.end method

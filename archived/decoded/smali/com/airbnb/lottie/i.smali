.class public Lcom/airbnb/lottie/i;
.super Ljava/lang/Object;
.source "LottieImageAsset.java"


# instance fields
.field private final fA:Ljava/lang/String;

.field private final fB:Ljava/lang/String;

.field private fC:Landroid/graphics/Bitmap;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private final height:I

.field private final id:Ljava/lang/String;

.field private final width:I


# direct methods
.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation build Landroid/support/annotation/RestrictTo;
        value = {
            .enum Landroid/support/annotation/RestrictTo$Scope;->LIBRARY:Landroid/support/annotation/RestrictTo$Scope;
        }
    .end annotation

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput p1, p0, Lcom/airbnb/lottie/i;->width:I

    .line 22
    iput p2, p0, Lcom/airbnb/lottie/i;->height:I

    .line 23
    iput-object p3, p0, Lcom/airbnb/lottie/i;->id:Ljava/lang/String;

    .line 24
    iput-object p4, p0, Lcom/airbnb/lottie/i;->fA:Ljava/lang/String;

    .line 25
    iput-object p5, p0, Lcom/airbnb/lottie/i;->fB:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public bG()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/airbnb/lottie/i;->fB:Ljava/lang/String;

    return-object v0
.end method

.method public getBitmap()Landroid/graphics/Bitmap;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 52
    iget-object v0, p0, Lcom/airbnb/lottie/i;->fC:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getFileName()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/airbnb/lottie/i;->fA:Ljava/lang/String;

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    .line 33
    iget v0, p0, Lcom/airbnb/lottie/i;->height:I

    return v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/airbnb/lottie/i;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getWidth()I
    .locals 1

    .line 29
    iget v0, p0, Lcom/airbnb/lottie/i;->width:I

    return v0
.end method

.method public setBitmap(Landroid/graphics/Bitmap;)V
    .locals 0
    .param p1    # Landroid/graphics/Bitmap;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 59
    iput-object p1, p0, Lcom/airbnb/lottie/i;->fC:Landroid/graphics/Bitmap;

    return-void
.end method

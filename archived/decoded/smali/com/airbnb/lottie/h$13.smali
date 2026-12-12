.class Lcom/airbnb/lottie/h$13;
.super Ljava/lang/Object;
.source "LottieDrawable.java"

# interfaces
.implements Lcom/airbnb/lottie/h$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/airbnb/lottie/h;->setMinAndMaxProgress(FF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic fo:Lcom/airbnb/lottie/h;

.field final synthetic fv:F

.field final synthetic fx:F


# direct methods
.method constructor <init>(Lcom/airbnb/lottie/h;FF)V
    .locals 0

    .line 484
    iput-object p1, p0, Lcom/airbnb/lottie/h$13;->fo:Lcom/airbnb/lottie/h;

    iput p2, p0, Lcom/airbnb/lottie/h$13;->fv:F

    iput p3, p0, Lcom/airbnb/lottie/h$13;->fx:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public c(Lcom/airbnb/lottie/f;)V
    .locals 2

    .line 486
    iget-object p1, p0, Lcom/airbnb/lottie/h$13;->fo:Lcom/airbnb/lottie/h;

    iget v0, p0, Lcom/airbnb/lottie/h$13;->fv:F

    iget v1, p0, Lcom/airbnb/lottie/h$13;->fx:F

    invoke-virtual {p1, v0, v1}, Lcom/airbnb/lottie/h;->setMinAndMaxProgress(FF)V

    return-void
.end method

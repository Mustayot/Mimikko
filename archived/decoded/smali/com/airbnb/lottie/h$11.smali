.class Lcom/airbnb/lottie/h$11;
.super Ljava/lang/Object;
.source "LottieDrawable.java"

# interfaces
.implements Lcom/airbnb/lottie/h$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/airbnb/lottie/h;->setMaxProgress(F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic fo:Lcom/airbnb/lottie/h;

.field final synthetic fx:F


# direct methods
.method constructor <init>(Lcom/airbnb/lottie/h;F)V
    .locals 0

    .line 449
    iput-object p1, p0, Lcom/airbnb/lottie/h$11;->fo:Lcom/airbnb/lottie/h;

    iput p2, p0, Lcom/airbnb/lottie/h$11;->fx:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public c(Lcom/airbnb/lottie/f;)V
    .locals 1

    .line 451
    iget-object p1, p0, Lcom/airbnb/lottie/h$11;->fo:Lcom/airbnb/lottie/h;

    iget v0, p0, Lcom/airbnb/lottie/h$11;->fx:F

    invoke-virtual {p1, v0}, Lcom/airbnb/lottie/h;->setMaxProgress(F)V

    return-void
.end method

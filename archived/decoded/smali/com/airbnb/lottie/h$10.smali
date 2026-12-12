.class Lcom/airbnb/lottie/h$10;
.super Ljava/lang/Object;
.source "LottieDrawable.java"

# interfaces
.implements Lcom/airbnb/lottie/h$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/airbnb/lottie/h;->setMaxFrame(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic fo:Lcom/airbnb/lottie/h;

.field final synthetic fw:I


# direct methods
.method constructor <init>(Lcom/airbnb/lottie/h;I)V
    .locals 0

    .line 426
    iput-object p1, p0, Lcom/airbnb/lottie/h$10;->fo:Lcom/airbnb/lottie/h;

    iput p2, p0, Lcom/airbnb/lottie/h$10;->fw:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public c(Lcom/airbnb/lottie/f;)V
    .locals 1

    .line 429
    iget-object p1, p0, Lcom/airbnb/lottie/h$10;->fo:Lcom/airbnb/lottie/h;

    iget v0, p0, Lcom/airbnb/lottie/h$10;->fw:I

    invoke-virtual {p1, v0}, Lcom/airbnb/lottie/h;->setMaxFrame(I)V

    return-void
.end method

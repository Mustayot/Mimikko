.class final Lcom/airbnb/lottie/g$3;
.super Ljava/lang/Object;
.source "LottieCompositionFactory.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/airbnb/lottie/g;->b(Landroid/content/Context;I)Lcom/airbnb/lottie/n;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lcom/airbnb/lottie/m<",
        "Lcom/airbnb/lottie/f;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic eT:Landroid/content/Context;

.field final synthetic eW:I


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 114
    iput-object p1, p0, Lcom/airbnb/lottie/g$3;->eT:Landroid/content/Context;

    iput p2, p0, Lcom/airbnb/lottie/g$3;->eW:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bx()Lcom/airbnb/lottie/m;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/airbnb/lottie/m<",
            "Lcom/airbnb/lottie/f;",
            ">;"
        }
    .end annotation

    .line 116
    iget-object v0, p0, Lcom/airbnb/lottie/g$3;->eT:Landroid/content/Context;

    iget v1, p0, Lcom/airbnb/lottie/g$3;->eW:I

    invoke-static {v0, v1}, Lcom/airbnb/lottie/g;->c(Landroid/content/Context;I)Lcom/airbnb/lottie/m;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 114
    invoke-virtual {p0}, Lcom/airbnb/lottie/g$3;->bx()Lcom/airbnb/lottie/m;

    move-result-object v0

    return-object v0
.end method

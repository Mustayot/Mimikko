.class final Lcom/airbnb/lottie/g$4;
.super Ljava/lang/Object;
.source "LottieCompositionFactory.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/airbnb/lottie/g;->a(Ljava/io/InputStream;Ljava/lang/String;)Lcom/airbnb/lottie/n;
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
.field final synthetic eV:Ljava/lang/String;

.field final synthetic eX:Ljava/io/InputStream;


# direct methods
.method constructor <init>(Ljava/io/InputStream;Ljava/lang/String;)V
    .locals 0

    .line 145
    iput-object p1, p0, Lcom/airbnb/lottie/g$4;->eX:Ljava/io/InputStream;

    iput-object p2, p0, Lcom/airbnb/lottie/g$4;->eV:Ljava/lang/String;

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

    .line 147
    iget-object v0, p0, Lcom/airbnb/lottie/g$4;->eX:Ljava/io/InputStream;

    iget-object v1, p0, Lcom/airbnb/lottie/g$4;->eV:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/airbnb/lottie/g;->b(Ljava/io/InputStream;Ljava/lang/String;)Lcom/airbnb/lottie/m;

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

    .line 145
    invoke-virtual {p0}, Lcom/airbnb/lottie/g$4;->bx()Lcom/airbnb/lottie/m;

    move-result-object v0

    return-object v0
.end method

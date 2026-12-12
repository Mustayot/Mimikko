.class final Lcom/airbnb/lottie/g$10;
.super Ljava/lang/Object;
.source "LottieCompositionFactory.java"

# interfaces
.implements Lcom/airbnb/lottie/j;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/airbnb/lottie/g;->a(Ljava/lang/String;Ljava/util/concurrent/Callable;)Lcom/airbnb/lottie/n;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/airbnb/lottie/j<",
        "Lcom/airbnb/lottie/f;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic eV:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 340
    iput-object p1, p0, Lcom/airbnb/lottie/g$10;->eV:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/airbnb/lottie/f;)V
    .locals 2

    .line 342
    iget-object v0, p0, Lcom/airbnb/lottie/g$10;->eV:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 343
    invoke-static {}, Ldef/bg;->cA()Ldef/bg;

    move-result-object v0

    iget-object v1, p0, Lcom/airbnb/lottie/g$10;->eV:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Ldef/bg;->a(Ljava/lang/String;Lcom/airbnb/lottie/f;)V

    .line 345
    :cond_0
    invoke-static {}, Lcom/airbnb/lottie/g;->bw()Ljava/util/Map;

    move-result-object p1

    iget-object v0, p0, Lcom/airbnb/lottie/g$10;->eV:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public synthetic onResult(Ljava/lang/Object;)V
    .locals 0

    .line 340
    check-cast p1, Lcom/airbnb/lottie/f;

    invoke-virtual {p0, p1}, Lcom/airbnb/lottie/g$10;->a(Lcom/airbnb/lottie/f;)V

    return-void
.end method

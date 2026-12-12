.class Lcom/airbnb/lottie/LottieAnimationView$3;
.super Ldef/dy;
.source "LottieAnimationView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/airbnb/lottie/LottieAnimationView;->a(Ldef/be;Ljava/lang/Object;Ldef/ea;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/dy<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic eB:Lcom/airbnb/lottie/LottieAnimationView;

.field final synthetic eC:Ldef/ea;


# direct methods
.method constructor <init>(Lcom/airbnb/lottie/LottieAnimationView;Ldef/ea;)V
    .locals 0

    .line 724
    iput-object p1, p0, Lcom/airbnb/lottie/LottieAnimationView$3;->eB:Lcom/airbnb/lottie/LottieAnimationView;

    iput-object p2, p0, Lcom/airbnb/lottie/LottieAnimationView$3;->eC:Ldef/ea;

    invoke-direct {p0}, Ldef/dy;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ldef/dq;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/dq<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 726
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView$3;->eC:Ldef/ea;

    invoke-interface {v0, p1}, Ldef/ea;->a(Ldef/dq;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

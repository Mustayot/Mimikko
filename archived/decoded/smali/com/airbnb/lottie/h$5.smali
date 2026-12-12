.class Lcom/airbnb/lottie/h$5;
.super Ldef/dy;
.source "LottieDrawable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/airbnb/lottie/h;->a(Ldef/be;Ljava/lang/Object;Ldef/ea;)V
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
.field final synthetic eC:Ldef/ea;

.field final synthetic fo:Lcom/airbnb/lottie/h;


# direct methods
.method constructor <init>(Lcom/airbnb/lottie/h;Ldef/ea;)V
    .locals 0

    .line 809
    iput-object p1, p0, Lcom/airbnb/lottie/h$5;->fo:Lcom/airbnb/lottie/h;

    iput-object p2, p0, Lcom/airbnb/lottie/h$5;->eC:Ldef/ea;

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

    .line 811
    iget-object v0, p0, Lcom/airbnb/lottie/h$5;->eC:Ldef/ea;

    invoke-interface {v0, p1}, Ldef/ea;->a(Ldef/dq;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

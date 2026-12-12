.class Ldef/axw$1;
.super Ljava/lang/Object;
.source "ServantBallProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/axw;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic chs:Ldef/axw;


# direct methods
.method constructor <init>(Ldef/axw;)V
    .locals 0

    .line 189
    iput-object p1, p0, Ldef/axw$1;->chs:Ldef/axw;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 192
    iget-object v0, p0, Ldef/axw$1;->chs:Ldef/axw;

    invoke-static {v0}, Ldef/axw;->a(Ldef/axw;)Lcom/airbnb/lottie/LottieAnimationView;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 195
    :cond_0
    invoke-static {}, Lcom/mimikko/mimikkoui/servant_library/utils/d;->asF()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "idle.json"

    goto :goto_0

    :cond_1
    const-string v0, "sleep.json"

    .line 196
    :goto_0
    iget-object v1, p0, Ldef/axw$1;->chs:Ldef/axw;

    invoke-static {v1, v0}, Ldef/axw;->a(Ldef/axw;Ljava/lang/Object;)V

    return-void
.end method

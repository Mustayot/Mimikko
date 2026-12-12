.class public Lcom/airbnb/lottie/s;
.super Ljava/lang/Object;
.source "TextDelegate.java"


# instance fields
.field private final go:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final gp:Lcom/airbnb/lottie/LottieAnimationView;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private final gq:Lcom/airbnb/lottie/h;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private gr:Z


# direct methods
.method constructor <init>()V
    .locals 1
    .annotation build Landroid/support/annotation/VisibleForTesting;
    .end annotation

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/airbnb/lottie/s;->go:Ljava/util/Map;

    const/4 v0, 0x1

    .line 20
    iput-boolean v0, p0, Lcom/airbnb/lottie/s;->gr:Z

    const/4 v0, 0x0

    .line 27
    iput-object v0, p0, Lcom/airbnb/lottie/s;->gp:Lcom/airbnb/lottie/LottieAnimationView;

    .line 28
    iput-object v0, p0, Lcom/airbnb/lottie/s;->gq:Lcom/airbnb/lottie/h;

    return-void
.end method

.method public constructor <init>(Lcom/airbnb/lottie/LottieAnimationView;)V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/airbnb/lottie/s;->go:Ljava/util/Map;

    const/4 v0, 0x1

    .line 20
    iput-boolean v0, p0, Lcom/airbnb/lottie/s;->gr:Z

    .line 33
    iput-object p1, p0, Lcom/airbnb/lottie/s;->gp:Lcom/airbnb/lottie/LottieAnimationView;

    const/4 p1, 0x0

    .line 34
    iput-object p1, p0, Lcom/airbnb/lottie/s;->gq:Lcom/airbnb/lottie/h;

    return-void
.end method

.method public constructor <init>(Lcom/airbnb/lottie/h;)V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/airbnb/lottie/s;->go:Ljava/util/Map;

    const/4 v0, 0x1

    .line 20
    iput-boolean v0, p0, Lcom/airbnb/lottie/s;->gr:Z

    .line 39
    iput-object p1, p0, Lcom/airbnb/lottie/s;->gq:Lcom/airbnb/lottie/h;

    const/4 p1, 0x0

    .line 40
    iput-object p1, p0, Lcom/airbnb/lottie/s;->gp:Lcom/airbnb/lottie/LottieAnimationView;

    return-void
.end method

.method private invalidate()V
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/airbnb/lottie/s;->gp:Lcom/airbnb/lottie/LottieAnimationView;

    if-eqz v0, :cond_0

    .line 96
    iget-object v0, p0, Lcom/airbnb/lottie/s;->gp:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v0}, Lcom/airbnb/lottie/LottieAnimationView;->invalidate()V

    .line 98
    :cond_0
    iget-object v0, p0, Lcom/airbnb/lottie/s;->gq:Lcom/airbnb/lottie/h;

    if-eqz v0, :cond_1

    .line 99
    iget-object v0, p0, Lcom/airbnb/lottie/s;->gq:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->invalidateSelf()V

    :cond_1
    return-void
.end method

.method private t(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    return-object p1
.end method


# virtual methods
.method public bO()V
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/airbnb/lottie/s;->go:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 80
    invoke-direct {p0}, Lcom/airbnb/lottie/s;->invalidate()V

    return-void
.end method

.method public k(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/airbnb/lottie/s;->go:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    invoke-direct {p0}, Lcom/airbnb/lottie/s;->invalidate()V

    return-void
.end method

.method public q(Z)V
    .locals 0

    .line 64
    iput-boolean p1, p0, Lcom/airbnb/lottie/s;->gr:Z

    return-void
.end method

.method public u(Ljava/lang/String;)V
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/airbnb/lottie/s;->go:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    invoke-direct {p0}, Lcom/airbnb/lottie/s;->invalidate()V

    return-void
.end method

.method public final x(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 84
    iget-boolean v0, p0, Lcom/airbnb/lottie/s;->gr:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/airbnb/lottie/s;->go:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 85
    iget-object v0, p0, Lcom/airbnb/lottie/s;->go:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    .line 87
    :cond_0
    invoke-direct {p0, p1}, Lcom/airbnb/lottie/s;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 88
    iget-boolean v1, p0, Lcom/airbnb/lottie/s;->gr:Z

    if-eqz v1, :cond_1

    .line 89
    iget-object v1, p0, Lcom/airbnb/lottie/s;->go:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v0
.end method

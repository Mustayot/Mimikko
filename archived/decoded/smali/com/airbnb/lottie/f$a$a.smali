.class final Lcom/airbnb/lottie/f$a$a;
.super Ljava/lang/Object;
.source "LottieComposition.java"

# interfaces
.implements Lcom/airbnb/lottie/b;
.implements Lcom/airbnb/lottie/j;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/airbnb/lottie/f$a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/airbnb/lottie/b;",
        "Lcom/airbnb/lottie/j<",
        "Lcom/airbnb/lottie/f;",
        ">;"
    }
.end annotation


# instance fields
.field private cancelled:Z

.field private final eR:Lcom/airbnb/lottie/o;


# direct methods
.method private constructor <init>(Lcom/airbnb/lottie/o;)V
    .locals 1

    .line 286
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 284
    iput-boolean v0, p0, Lcom/airbnb/lottie/f$a$a;->cancelled:Z

    .line 287
    iput-object p1, p0, Lcom/airbnb/lottie/f$a$a;->eR:Lcom/airbnb/lottie/o;

    return-void
.end method

.method synthetic constructor <init>(Lcom/airbnb/lottie/o;Lcom/airbnb/lottie/f$1;)V
    .locals 0

    .line 282
    invoke-direct {p0, p1}, Lcom/airbnb/lottie/f$a$a;-><init>(Lcom/airbnb/lottie/o;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/airbnb/lottie/f;)V
    .locals 1

    .line 291
    iget-boolean v0, p0, Lcom/airbnb/lottie/f$a$a;->cancelled:Z

    if-eqz v0, :cond_0

    return-void

    .line 294
    :cond_0
    iget-object v0, p0, Lcom/airbnb/lottie/f$a$a;->eR:Lcom/airbnb/lottie/o;

    invoke-interface {v0, p1}, Lcom/airbnb/lottie/o;->d(Lcom/airbnb/lottie/f;)V

    return-void
.end method

.method public cancel()V
    .locals 1

    const/4 v0, 0x1

    .line 298
    iput-boolean v0, p0, Lcom/airbnb/lottie/f$a$a;->cancelled:Z

    return-void
.end method

.method public synthetic onResult(Ljava/lang/Object;)V
    .locals 0

    .line 282
    check-cast p1, Lcom/airbnb/lottie/f;

    invoke-virtual {p0, p1}, Lcom/airbnb/lottie/f$a$a;->a(Lcom/airbnb/lottie/f;)V

    return-void
.end method

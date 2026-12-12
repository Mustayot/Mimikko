.class public final synthetic Ldef/-$$Lambda$bki$0fUENJD4iCrP6JVJ0V4THkzx_3E;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/airbnb/lottie/j;


# instance fields
.field private final synthetic f$0:Ldef/bki;

.field private final synthetic f$1:Ljava/io/FileInputStream;


# direct methods
.method public synthetic constructor <init>(Ldef/bki;Ljava/io/FileInputStream;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bki$0fUENJD4iCrP6JVJ0V4THkzx_3E;->f$0:Ldef/bki;

    iput-object p2, p0, Ldef/-$$Lambda$bki$0fUENJD4iCrP6JVJ0V4THkzx_3E;->f$1:Ljava/io/FileInputStream;

    return-void
.end method


# virtual methods
.method public final onResult(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Ldef/-$$Lambda$bki$0fUENJD4iCrP6JVJ0V4THkzx_3E;->f$0:Ldef/bki;

    iget-object v1, p0, Ldef/-$$Lambda$bki$0fUENJD4iCrP6JVJ0V4THkzx_3E;->f$1:Ljava/io/FileInputStream;

    check-cast p1, Lcom/airbnb/lottie/f;

    invoke-static {v0, v1, p1}, Ldef/bki;->lambda$0fUENJD4iCrP6JVJ0V4THkzx_3E(Ldef/bki;Ljava/io/FileInputStream;Lcom/airbnb/lottie/f;)V

    return-void
.end method

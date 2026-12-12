.class final Ldef/xj$c;
.super Ljava/lang/Object;
.source "HttpProxyCacheServer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/xj;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "c"
.end annotation


# instance fields
.field final synthetic aQm:Ldef/xj;

.field private final aQn:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method public constructor <init>(Ldef/xj;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0

    .line 319
    iput-object p1, p0, Ldef/xj$c;->aQm:Ldef/xj;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 320
    iput-object p2, p0, Ldef/xj$c;->aQn:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 325
    iget-object v0, p0, Ldef/xj$c;->aQn:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 326
    iget-object v0, p0, Ldef/xj$c;->aQm:Ldef/xj;

    invoke-static {v0}, Ldef/xj;->a(Ldef/xj;)V

    return-void
.end method

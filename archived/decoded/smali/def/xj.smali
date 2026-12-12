.class public Ldef/xj;
.super Ljava/lang/Object;
.source "HttpProxyCacheServer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/xj$a;,
        Ldef/xj$b;,
        Ldef/xj$c;
    }
.end annotation


# static fields
.field private static final aQc:Ldef/ckk;

.field private static final aQd:Ljava/lang/String; = "127.0.0.1"


# instance fields
.field private final aQe:Ljava/lang/Object;

.field private final aQf:Ljava/util/concurrent/ExecutorService;

.field private final aQg:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldef/xk;",
            ">;"
        }
    .end annotation
.end field

.field private final aQh:Ljava/net/ServerSocket;

.field private final aQi:Ljava/lang/Thread;

.field private final aQj:Ldef/xg;

.field private final aQk:Ldef/xo;

.field private final port:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "HttpProxyCacheServer"

    .line 56
    invoke-static {v0}, Ldef/ckl;->pG(Ljava/lang/String;)Ldef/ckk;

    move-result-object v0

    sput-object v0, Ldef/xj;->aQc:Ldef/ckk;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 69
    new-instance v0, Ldef/xj$a;

    invoke-direct {v0, p1}, Ldef/xj$a;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Ldef/xj$a;->a(Ldef/xj$a;)Ldef/xg;

    move-result-object p1

    invoke-direct {p0, p1}, Ldef/xj;-><init>(Ldef/xg;)V

    return-void
.end method

.method private constructor <init>(Ldef/xg;)V
    .locals 3

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ldef/xj;->aQe:Ljava/lang/Object;

    const/16 v0, 0x8

    .line 60
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    iput-object v1, p0, Ldef/xj;->aQf:Ljava/util/concurrent/ExecutorService;

    .line 61
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Ldef/xj;->aQg:Ljava/util/Map;

    .line 73
    invoke-static {p1}, Ldef/xp;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/xg;

    iput-object p1, p0, Ldef/xj;->aQj:Ldef/xg;

    :try_start_0
    const-string p1, "127.0.0.1"

    .line 75
    invoke-static {p1}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object p1

    .line 76
    new-instance v1, Ljava/net/ServerSocket;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v0, p1}, Ljava/net/ServerSocket;-><init>(IILjava/net/InetAddress;)V

    iput-object v1, p0, Ldef/xj;->aQh:Ljava/net/ServerSocket;

    .line 77
    iget-object p1, p0, Ldef/xj;->aQh:Ljava/net/ServerSocket;

    invoke-virtual {p1}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result p1

    iput p1, p0, Ldef/xj;->port:I

    const-string p1, "127.0.0.1"

    .line 78
    iget v0, p0, Ldef/xj;->port:I

    invoke-static {p1, v0}, Ldef/xm;->l(Ljava/lang/String;I)V

    .line 79
    new-instance p1, Ljava/util/concurrent/CountDownLatch;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 80
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Ldef/xj$c;

    invoke-direct {v1, p0, p1}, Ldef/xj$c;-><init>(Ldef/xj;Ljava/util/concurrent/CountDownLatch;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Ldef/xj;->aQi:Ljava/lang/Thread;

    .line 81
    iget-object v0, p0, Ldef/xj;->aQi:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 82
    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->await()V

    .line 83
    new-instance p1, Ldef/xo;

    const-string v0, "127.0.0.1"

    iget v1, p0, Ldef/xj;->port:I

    invoke-direct {p1, v0, v1}, Ldef/xo;-><init>(Ljava/lang/String;I)V

    iput-object p1, p0, Ldef/xj;->aQk:Ldef/xo;

    .line 84
    sget-object p1, Ldef/xj;->aQc:Ldef/ckk;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Proxy cache server started. Is it alive? "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ldef/xj;->isAlive()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ldef/ckk;->info(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 86
    iget-object v0, p0, Ldef/xj;->aQf:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 87
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Error starting local proxy server"

    invoke-direct {v0, v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method synthetic constructor <init>(Ldef/xg;Ldef/xj$1;)V
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Ldef/xj;-><init>(Ldef/xg;)V

    return-void
.end method

.method private Gh()V
    .locals 3

    .line 207
    iget-object v0, p0, Ldef/xj;->aQe:Ljava/lang/Object;

    monitor-enter v0

    .line 208
    :try_start_0
    iget-object v1, p0, Ldef/xj;->aQg:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/xk;

    .line 209
    invoke-virtual {v2}, Ldef/xk;->shutdown()V

    goto :goto_0

    .line 211
    :cond_0
    iget-object v1, p0, Ldef/xj;->aQg:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 212
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private Gi()V
    .locals 4

    .line 217
    :goto_0
    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_0

    .line 218
    iget-object v0, p0, Ldef/xj;->aQh:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v0

    .line 219
    sget-object v1, Ldef/xj;->aQc:Ldef/ckk;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Accept new socket "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ldef/ckk;->debug(Ljava/lang/String;)V

    .line 220
    iget-object v1, p0, Ldef/xj;->aQf:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Ldef/xj$b;

    invoke-direct {v2, p0, v0}, Ldef/xj$b;-><init>(Ldef/xj;Ljava/net/Socket;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 223
    new-instance v1, Ldef/xr;

    const-string v2, "Error during waiting connection"

    invoke-direct {v1, v2, v0}, Ldef/xr;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-direct {p0, v1}, Ldef/xj;->onError(Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method private Gj()I
    .locals 4

    .line 262
    iget-object v0, p0, Ldef/xj;->aQe:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 264
    :try_start_0
    iget-object v2, p0, Ldef/xj;->aQg:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/xk;

    .line 265
    invoke-virtual {v3}, Ldef/xk;->Gj()I

    move-result v3

    add-int/2addr v1, v3

    goto :goto_0

    .line 267
    :cond_0
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 268
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method static synthetic a(Ldef/xj;)V
    .locals 0

    .line 54
    invoke-direct {p0}, Ldef/xj;->Gi()V

    return-void
.end method

.method static synthetic a(Ldef/xj;Ljava/net/Socket;)V
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Ldef/xj;->a(Ljava/net/Socket;)V

    return-void
.end method

.method private a(Ljava/net/Socket;)V
    .locals 4

    .line 229
    :try_start_0
    invoke-virtual {p1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Ldef/xh;->o(Ljava/io/InputStream;)Ldef/xh;

    move-result-object v0

    .line 230
    sget-object v1, Ldef/xj;->aQc:Ldef/ckk;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Request to cache proxy:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ldef/ckk;->debug(Ljava/lang/String;)V

    .line 231
    iget-object v1, v0, Ldef/xh;->aPV:Ljava/lang/String;

    invoke-static {v1}, Ldef/xs;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 232
    iget-object v2, p0, Ldef/xj;->aQk:Ldef/xo;

    invoke-virtual {v2, v1}, Ldef/xo;->bQ(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 233
    iget-object v0, p0, Ldef/xj;->aQk:Ldef/xo;

    invoke-virtual {v0, p1}, Ldef/xo;->f(Ljava/net/Socket;)V

    goto :goto_0

    .line 235
    :cond_0
    invoke-direct {p0, v1}, Ldef/xj;->bP(Ljava/lang/String;)Ldef/xk;

    move-result-object v1

    .line 236
    invoke-virtual {v1, v0, p1}, Ldef/xk;->a(Ldef/xh;Ljava/net/Socket;)V
    :try_end_0
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ldef/xr; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 245
    :goto_0
    invoke-direct {p0, p1}, Ldef/xj;->b(Ljava/net/Socket;)V

    .line 246
    sget-object p1, Ldef/xj;->aQc:Ldef/ckk;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 243
    :try_start_1
    new-instance v1, Ldef/xr;

    const-string v2, "Error processing request"

    invoke-direct {v1, v2, v0}, Ldef/xr;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-direct {p0, v1}, Ldef/xj;->onError(Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 245
    invoke-direct {p0, p1}, Ldef/xj;->b(Ljava/net/Socket;)V

    .line 246
    sget-object p1, Ldef/xj;->aQc:Ldef/ckk;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_1

    .line 241
    :catch_1
    :try_start_2
    sget-object v0, Ldef/xj;->aQc:Ldef/ckk;

    const-string v1, "Closing socket\u2026 Socket is closed by client."

    invoke-interface {v0, v1}, Ldef/ckk;->debug(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 245
    invoke-direct {p0, p1}, Ldef/xj;->b(Ljava/net/Socket;)V

    .line 246
    sget-object p1, Ldef/xj;->aQc:Ldef/ckk;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    :goto_1
    const-string v1, "Opened connections: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ldef/xj;->Gj()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ldef/ckk;->debug(Ljava/lang/String;)V

    return-void

    .line 245
    :goto_2
    invoke-direct {p0, p1}, Ldef/xj;->b(Ljava/net/Socket;)V

    .line 246
    sget-object p1, Ldef/xj;->aQc:Ldef/ckk;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Opened connections: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ldef/xj;->Gj()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ldef/ckk;->debug(Ljava/lang/String;)V

    .line 247
    throw v0
.end method

.method private b(Ljava/net/Socket;)V
    .locals 0

    .line 272
    invoke-direct {p0, p1}, Ldef/xj;->c(Ljava/net/Socket;)V

    .line 273
    invoke-direct {p0, p1}, Ldef/xj;->d(Ljava/net/Socket;)V

    .line 274
    invoke-direct {p0, p1}, Ldef/xj;->e(Ljava/net/Socket;)V

    return-void
.end method

.method private bN(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 189
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "http://%s:%d/%s"

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "127.0.0.1"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    iget v3, p0, Ldef/xj;->port:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    invoke-static {p1}, Ldef/xs;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x2

    aput-object p1, v2, v3

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private bO(Ljava/lang/String;)Ljava/io/File;
    .locals 2

    .line 193
    iget-object v0, p0, Ldef/xj;->aQj:Ldef/xg;

    iget-object v0, v0, Ldef/xg;->aPO:Ljava/io/File;

    .line 194
    iget-object v1, p0, Ldef/xj;->aQj:Ldef/xg;

    iget-object v1, v1, Ldef/xg;->aPP:Ldef/xz;

    invoke-interface {v1, p1}, Ldef/xz;->bT(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 195
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1
.end method

.method private bP(Ljava/lang/String;)Ldef/xk;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/xr;
        }
    .end annotation

    .line 251
    iget-object v0, p0, Ldef/xj;->aQe:Ljava/lang/Object;

    monitor-enter v0

    .line 252
    :try_start_0
    iget-object v1, p0, Ldef/xj;->aQg:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/xk;

    if-nez v1, :cond_0

    .line 254
    new-instance v1, Ldef/xk;

    iget-object v2, p0, Ldef/xj;->aQj:Ldef/xg;

    invoke-direct {v1, p1, v2}, Ldef/xk;-><init>(Ljava/lang/String;Ldef/xg;)V

    .line 255
    iget-object v2, p0, Ldef/xj;->aQg:Ljava/util/Map;

    invoke-interface {v2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 257
    :cond_0
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p1

    .line 258
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private c(Ljava/net/Socket;)V
    .locals 2

    .line 279
    :try_start_0
    invoke-virtual {p1}, Ljava/net/Socket;->isInputShutdown()Z

    move-result v0

    if-nez v0, :cond_0

    .line 280
    invoke-virtual {p1}, Ljava/net/Socket;->shutdownInput()V
    :try_end_0
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 287
    new-instance v0, Ldef/xr;

    const-string v1, "Error closing socket input stream"

    invoke-direct {v0, v1, p1}, Ldef/xr;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-direct {p0, v0}, Ldef/xj;->onError(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 285
    :catch_1
    sget-object p1, Ldef/xj;->aQc:Ldef/ckk;

    const-string v0, "Releasing input stream\u2026 Socket is closed by client."

    invoke-interface {p1, v0}, Ldef/ckk;->debug(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private d(Ljava/net/Socket;)V
    .locals 2

    .line 293
    :try_start_0
    invoke-virtual {p1}, Ljava/net/Socket;->isOutputShutdown()Z

    move-result v0

    if-nez v0, :cond_0

    .line 294
    invoke-virtual {p1}, Ljava/net/Socket;->shutdownOutput()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 297
    sget-object v0, Ldef/xj;->aQc:Ldef/ckk;

    const-string v1, "Failed to close socket on proxy side: {}. It seems client have already closed connection."

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ldef/ckk;->warn(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private e(Ljava/net/Socket;)V
    .locals 2

    .line 303
    :try_start_0
    invoke-virtual {p1}, Ljava/net/Socket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 304
    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 307
    new-instance v0, Ldef/xr;

    const-string v1, "Error closing socket"

    invoke-direct {v0, v1, p1}, Ldef/xr;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-direct {p0, v0}, Ldef/xj;->onError(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private isAlive()Z
    .locals 3

    .line 185
    iget-object v0, p0, Ldef/xj;->aQk:Ldef/xo;

    const/4 v1, 0x3

    const/16 v2, 0x46

    invoke-virtual {v0, v1, v2}, Ldef/xo;->az(II)Z

    move-result v0

    return v0
.end method

.method private onError(Ljava/lang/Throwable;)V
    .locals 2

    .line 312
    sget-object v0, Ldef/xj;->aQc:Ldef/ckk;

    const-string v1, "HttpProxyCacheServer error"

    invoke-interface {v0, v1, p1}, Ldef/ckk;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private s(Ljava/io/File;)V
    .locals 4

    .line 200
    :try_start_0
    iget-object v0, p0, Ldef/xj;->aQj:Ldef/xg;

    iget-object v0, v0, Ldef/xg;->aPQ:Ldef/xx;

    invoke-interface {v0, p1}, Ldef/xx;->u(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 202
    sget-object v1, Ldef/xj;->aQc:Ldef/ckk;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error touching file "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1, v0}, Ldef/ckk;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public a(Ldef/xf;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x2

    .line 126
    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 v1, 0x1

    aput-object p2, v0, v1

    invoke-static {v0}, Ldef/xp;->d([Ljava/lang/Object;)V

    .line 127
    iget-object v0, p0, Ldef/xj;->aQe:Ljava/lang/Object;

    monitor-enter v0

    .line 129
    :try_start_0
    invoke-direct {p0, p2}, Ldef/xj;->bP(Ljava/lang/String;)Ldef/xk;

    move-result-object p2

    invoke-virtual {p2, p1}, Ldef/xk;->a(Ldef/xf;)V
    :try_end_0
    .catch Ldef/xr; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 131
    :try_start_1
    sget-object p2, Ldef/xj;->aQc:Ldef/ckk;

    const-string v1, "Error registering cache listener"

    invoke-interface {p2, v1, p1}, Ldef/ckk;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 133
    :goto_0
    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public b(Ldef/xf;)V
    .locals 3

    .line 148
    invoke-static {p1}, Ldef/xp;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 149
    iget-object v0, p0, Ldef/xj;->aQe:Ljava/lang/Object;

    monitor-enter v0

    .line 150
    :try_start_0
    iget-object v1, p0, Ldef/xj;->aQg:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/xk;

    .line 151
    invoke-virtual {v2, p1}, Ldef/xk;->b(Ldef/xf;)V

    goto :goto_0

    .line 153
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public b(Ldef/xf;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x2

    .line 137
    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 v1, 0x1

    aput-object p2, v0, v1

    invoke-static {v0}, Ldef/xp;->d([Ljava/lang/Object;)V

    .line 138
    iget-object v0, p0, Ldef/xj;->aQe:Ljava/lang/Object;

    monitor-enter v0

    .line 140
    :try_start_0
    invoke-direct {p0, p2}, Ldef/xj;->bP(Ljava/lang/String;)Ldef/xk;

    move-result-object p2

    invoke-virtual {p2, p1}, Ldef/xk;->b(Ldef/xf;)V
    :try_end_0
    .catch Ldef/xr; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 142
    :try_start_1
    sget-object p2, Ldef/xj;->aQc:Ldef/ckk;

    const-string v1, "Error registering cache listener"

    invoke-interface {p2, v1, p1}, Ldef/ckk;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 144
    :goto_0
    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public bL(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    .line 103
    invoke-virtual {p0, p1, v0}, Ldef/xj;->d(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public bM(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "Url can\'t be null!"

    .line 163
    invoke-static {p1, v0}, Ldef/xp;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 164
    invoke-direct {p0, p1}, Ldef/xj;->bO(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    return p1
.end method

.method public d(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 0

    if-eqz p2, :cond_0

    .line 117
    invoke-virtual {p0, p1}, Ldef/xj;->bM(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 118
    invoke-direct {p0, p1}, Ldef/xj;->bO(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 119
    invoke-direct {p0, p1}, Ldef/xj;->s(Ljava/io/File;)V

    .line 120
    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 122
    :cond_0
    invoke-direct {p0}, Ldef/xj;->isAlive()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-direct {p0, p1}, Ldef/xj;->bN(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_1
    return-object p1
.end method

.method public shutdown()V
    .locals 3

    .line 168
    sget-object v0, Ldef/xj;->aQc:Ldef/ckk;

    const-string v1, "Shutdown proxy server"

    invoke-interface {v0, v1}, Ldef/ckk;->info(Ljava/lang/String;)V

    .line 170
    invoke-direct {p0}, Ldef/xj;->Gh()V

    .line 172
    iget-object v0, p0, Ldef/xj;->aQj:Ldef/xg;

    iget-object v0, v0, Ldef/xg;->aPR:Ldef/yk;

    invoke-interface {v0}, Ldef/yk;->release()V

    .line 174
    iget-object v0, p0, Ldef/xj;->aQi:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 176
    :try_start_0
    iget-object v0, p0, Ldef/xj;->aQh:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 177
    iget-object v0, p0, Ldef/xj;->aQh:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 180
    new-instance v1, Ldef/xr;

    const-string v2, "Error shutting down proxy server"

    invoke-direct {v1, v2, v0}, Ldef/xr;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-direct {p0, v1}, Ldef/xj;->onError(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-void
.end method

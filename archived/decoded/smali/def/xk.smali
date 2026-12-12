.class final Ldef/xk;
.super Ljava/lang/Object;
.source "HttpProxyCacheServerClients.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/xk$a;
    }
.end annotation


# instance fields
.field private final aQj:Ldef/xg;

.field private final aQo:Ljava/util/concurrent/atomic/AtomicInteger;

.field private volatile aQp:Ldef/xi;

.field private final aQq:Ldef/xf;

.field private final listeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/xf;",
            ">;"
        }
    .end annotation
.end field

.field private final url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ldef/xg;)V
    .locals 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Ldef/xk;->aQo:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 28
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Ldef/xk;->listeners:Ljava/util/List;

    .line 33
    invoke-static {p1}, Ldef/xp;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Ldef/xk;->url:Ljava/lang/String;

    .line 34
    invoke-static {p2}, Ldef/xp;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldef/xg;

    iput-object p2, p0, Ldef/xk;->aQj:Ldef/xg;

    .line 35
    new-instance p2, Ldef/xk$a;

    iget-object v0, p0, Ldef/xk;->listeners:Ljava/util/List;

    invoke-direct {p2, p1, v0}, Ldef/xk$a;-><init>(Ljava/lang/String;Ljava/util/List;)V

    iput-object p2, p0, Ldef/xk;->aQq:Ldef/xf;

    return-void
.end method

.method private declared-synchronized Gm()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/xr;
        }
    .end annotation

    monitor-enter p0

    .line 49
    :try_start_0
    iget-object v0, p0, Ldef/xk;->aQp:Ldef/xi;

    if-nez v0, :cond_0

    invoke-direct {p0}, Ldef/xk;->Go()Ldef/xi;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/xk;->aQp:Ldef/xi;

    :goto_0
    iput-object v0, p0, Ldef/xk;->aQp:Ldef/xi;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 50
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 48
    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized Gn()V
    .locals 1

    monitor-enter p0

    .line 53
    :try_start_0
    iget-object v0, p0, Ldef/xk;->aQo:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v0

    if-gtz v0, :cond_0

    .line 54
    iget-object v0, p0, Ldef/xk;->aQp:Ldef/xi;

    invoke-virtual {v0}, Ldef/xi;->shutdown()V

    const/4 v0, 0x0

    .line 55
    iput-object v0, p0, Ldef/xk;->aQp:Ldef/xi;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 57
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 52
    monitor-exit p0

    throw v0
.end method

.method private Go()Ldef/xi;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/xr;
        }
    .end annotation

    .line 82
    new-instance v0, Ldef/xl;

    iget-object v1, p0, Ldef/xk;->url:Ljava/lang/String;

    iget-object v2, p0, Ldef/xk;->aQj:Ldef/xg;

    iget-object v2, v2, Ldef/xg;->aPR:Ldef/yk;

    iget-object v3, p0, Ldef/xk;->aQj:Ldef/xg;

    iget-object v3, v3, Ldef/xg;->aPS:Ldef/yh;

    invoke-direct {v0, v1, v2, v3}, Ldef/xl;-><init>(Ljava/lang/String;Ldef/yk;Ldef/yh;)V

    .line 83
    new-instance v1, Ldef/xy;

    iget-object v2, p0, Ldef/xk;->aQj:Ldef/xg;

    iget-object v3, p0, Ldef/xk;->url:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ldef/xg;->bI(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    iget-object v3, p0, Ldef/xk;->aQj:Ldef/xg;

    iget-object v3, v3, Ldef/xg;->aPQ:Ldef/xx;

    invoke-direct {v1, v2, v3}, Ldef/xy;-><init>(Ljava/io/File;Ldef/xx;)V

    .line 84
    new-instance v2, Ldef/xi;

    invoke-direct {v2, v0, v1}, Ldef/xi;-><init>(Ldef/xl;Ldef/xy;)V

    .line 85
    iget-object v0, p0, Ldef/xk;->aQq:Ldef/xf;

    invoke-virtual {v2, v0}, Ldef/xi;->a(Ldef/xf;)V

    return-object v2
.end method


# virtual methods
.method public Gj()I
    .locals 1

    .line 78
    iget-object v0, p0, Ldef/xk;->aQo:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    return v0
.end method

.method public a(Ldef/xf;)V
    .locals 1

    .line 60
    iget-object v0, p0, Ldef/xk;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Ldef/xh;Ljava/net/Socket;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/xr;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Ldef/xk;->Gm()V

    .line 41
    :try_start_0
    iget-object v0, p0, Ldef/xk;->aQo:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 42
    iget-object v0, p0, Ldef/xk;->aQp:Ldef/xi;

    invoke-virtual {v0, p1, p2}, Ldef/xi;->a(Ldef/xh;Ljava/net/Socket;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 44
    invoke-direct {p0}, Ldef/xk;->Gn()V

    return-void

    :catchall_0
    move-exception p1

    invoke-direct {p0}, Ldef/xk;->Gn()V

    .line 45
    throw p1
.end method

.method public b(Ldef/xf;)V
    .locals 1

    .line 64
    iget-object v0, p0, Ldef/xk;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public shutdown()V
    .locals 2

    .line 68
    iget-object v0, p0, Ldef/xk;->listeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 69
    iget-object v0, p0, Ldef/xk;->aQp:Ldef/xi;

    if-eqz v0, :cond_0

    .line 70
    iget-object v0, p0, Ldef/xk;->aQp:Ldef/xi;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldef/xi;->a(Ldef/xf;)V

    .line 71
    iget-object v0, p0, Ldef/xk;->aQp:Ldef/xi;

    invoke-virtual {v0}, Ldef/xi;->shutdown()V

    .line 72
    iput-object v1, p0, Ldef/xk;->aQp:Ldef/xi;

    .line 74
    :cond_0
    iget-object v0, p0, Ldef/xk;->aQo:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void
.end method

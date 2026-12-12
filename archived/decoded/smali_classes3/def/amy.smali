.class public Ldef/amy;
.super Ljava/lang/Object;
.source "FileDownloadMessageStation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/amy$b;,
        Ldef/amy$a;
    }
.end annotation


# static fields
.field static final bvM:I = 0x1

.field static final bvN:I = 0x2

.field public static final bvP:I = 0xa

.field public static final bvQ:I = 0x5

.field static bvR:I = 0xa

.field static bvS:I = 0x5


# instance fields
.field private final bvJ:Ljava/util/concurrent/Executor;

.field private final bvK:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "Ldef/anj;",
            ">;"
        }
    .end annotation
.end field

.field private final bvL:Ljava/lang/Object;

.field private final bvO:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ldef/anj;",
            ">;"
        }
    .end annotation
.end field

.field private final handler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 4

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "BlockCompleted"

    const/4 v1, 0x5

    .line 36
    invoke-static {v1, v0}, Ldef/apa;->p(ILjava/lang/String;)Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v0

    iput-object v0, p0, Ldef/amy;->bvJ:Ljava/util/concurrent/Executor;

    .line 105
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ldef/amy;->bvL:Ljava/lang/Object;

    .line 150
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/amy;->bvO:Ljava/util/ArrayList;

    .line 50
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    new-instance v2, Ldef/amy$b;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Ldef/amy$b;-><init>(Ldef/amy$1;)V

    invoke-direct {v0, v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Ldef/amy;->handler:Landroid/os/Handler;

    .line 51
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Ldef/amy;->bvK:Ljava/util/concurrent/LinkedBlockingQueue;

    return-void
.end method

.method synthetic constructor <init>(Ldef/amy$1;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ldef/amy;-><init>()V

    return-void
.end method

.method public static SD()Ldef/amy;
    .locals 1

    .line 46
    invoke-static {}, Ldef/amy$a;->SF()Ldef/amy;

    move-result-object v0

    return-object v0
.end method

.method public static SE()Z
    .locals 1

    .line 194
    sget v0, Ldef/amy;->bvR:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic a(Ldef/amy;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ldef/amy;->push()V

    return-void
.end method

.method private b(Ldef/anj;)V
    .locals 3

    .line 102
    iget-object v0, p0, Ldef/amy;->handler:Landroid/os/Handler;

    iget-object v1, p0, Ldef/amy;->handler:Landroid/os/Handler;

    const/4 v2, 0x1

    invoke-virtual {v1, v2, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method private c(Ldef/anj;)V
    .locals 2

    .line 108
    iget-object v0, p0, Ldef/amy;->bvL:Ljava/lang/Object;

    monitor-enter v0

    .line 109
    :try_start_0
    iget-object v1, p0, Ldef/amy;->bvK:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->offer(Ljava/lang/Object;)Z

    .line 110
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 112
    invoke-direct {p0}, Ldef/amy;->push()V

    return-void

    :catchall_0
    move-exception p1

    .line 110
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private push()V
    .locals 6

    .line 118
    iget-object v0, p0, Ldef/amy;->bvL:Ljava/lang/Object;

    monitor-enter v0

    .line 119
    :try_start_0
    iget-object v1, p0, Ldef/amy;->bvO:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 121
    monitor-exit v0

    return-void

    .line 124
    :cond_0
    iget-object v1, p0, Ldef/amy;->bvK:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 126
    monitor-exit v0

    return-void

    .line 129
    :cond_1
    invoke-static {}, Ldef/amy;->SE()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_2

    .line 130
    iget-object v1, p0, Ldef/amy;->bvK:Ljava/util/concurrent/LinkedBlockingQueue;

    iget-object v3, p0, Ldef/amy;->bvO:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/util/concurrent/LinkedBlockingQueue;->drainTo(Ljava/util/Collection;)I

    const/4 v1, 0x0

    goto :goto_1

    .line 133
    :cond_2
    sget v1, Ldef/amy;->bvR:I

    .line 134
    iget-object v3, p0, Ldef/amy;->bvK:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v3}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v3

    sget v4, Ldef/amy;->bvS:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    :goto_0
    if-ge v2, v3, :cond_3

    .line 136
    iget-object v4, p0, Ldef/amy;->bvO:Ljava/util/ArrayList;

    iget-object v5, p0, Ldef/amy;->bvK:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v5}, Ljava/util/concurrent/LinkedBlockingQueue;->remove()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 141
    :cond_3
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 143
    iget-object v0, p0, Ldef/amy;->handler:Landroid/os/Handler;

    iget-object v2, p0, Ldef/amy;->handler:Landroid/os/Handler;

    const/4 v3, 0x2

    iget-object v4, p0, Ldef/amy;->bvO:Ljava/util/ArrayList;

    invoke-virtual {v2, v3, v4}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    int-to-long v3, v1

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void

    :catchall_0
    move-exception v1

    .line 141
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method


# virtual methods
.method a(Ldef/anj;)V
    .locals 1

    const/4 v0, 0x0

    .line 55
    invoke-virtual {p0, p1, v0}, Ldef/amy;->a(Ldef/anj;Z)V

    return-void
.end method

.method a(Ldef/anj;Z)V
    .locals 3

    .line 61
    invoke-interface {p1}, Ldef/anj;->SI()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 62
    invoke-interface {p1}, Ldef/anj;->SH()V

    return-void

    .line 66
    :cond_0
    invoke-interface {p1}, Ldef/anj;->SJ()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 67
    iget-object p2, p0, Ldef/amy;->bvJ:Ljava/util/concurrent/Executor;

    new-instance v0, Ldef/amy$1;

    invoke-direct {v0, p0, p1}, Ldef/amy$1;-><init>(Ldef/amy;Ldef/anj;)V

    invoke-interface {p2, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    .line 76
    :cond_1
    invoke-static {}, Ldef/amy;->SE()Z

    move-result v0

    if-nez v0, :cond_3

    .line 79
    iget-object v0, p0, Ldef/amy;->bvK:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 80
    iget-object v0, p0, Ldef/amy;->bvL:Ljava/lang/Object;

    monitor-enter v0

    .line 81
    :try_start_0
    iget-object v1, p0, Ldef/amy;->bvK:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 82
    iget-object v1, p0, Ldef/amy;->bvK:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/anj;

    .line 83
    invoke-direct {p0, v2}, Ldef/amy;->b(Ldef/anj;)V

    goto :goto_0

    .line 86
    :cond_2
    iget-object v1, p0, Ldef/amy;->bvK:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    .line 87
    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    .line 91
    :cond_3
    :goto_1
    invoke-static {}, Ldef/amy;->SE()Z

    move-result v0

    if-eqz v0, :cond_5

    if-eqz p2, :cond_4

    goto :goto_2

    .line 98
    :cond_4
    invoke-direct {p0, p1}, Ldef/amy;->c(Ldef/anj;)V

    return-void

    .line 93
    :cond_5
    :goto_2
    invoke-direct {p0, p1}, Ldef/amy;->b(Ldef/anj;)V

    return-void
.end method

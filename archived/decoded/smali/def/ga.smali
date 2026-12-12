.class public final Ldef/ga;
.super Ljava/lang/Object;
.source "ARouter.java"


# static fields
.field public static final mS:Ljava/lang/String; = "NTeRQWvye18AkPd6G"

.field public static final mT:Ljava/lang/String; = "wmHzgD4lOj5o4241"

.field private static volatile mU:Ldef/ga; = null

.field private static volatile mV:Z = false

.field public static mW:Ldef/ft;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ldef/ft;)V
    .locals 0

    .line 124
    invoke-static {p0}, Ldef/gb;->a(Ldef/ft;)V

    return-void
.end method

.method public static declared-synchronized a(Ljava/util/concurrent/ThreadPoolExecutor;)V
    .locals 1

    const-class v0, Ldef/ga;

    monitor-enter v0

    .line 87
    :try_start_0
    invoke-static {p0}, Ldef/gb;->a(Ljava/util/concurrent/ThreadPoolExecutor;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 88
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    .line 86
    monitor-exit v0

    throw p0
.end method

.method public static b(Landroid/app/Application;)V
    .locals 3

    .line 38
    sget-boolean v0, Ldef/ga;->mV:Z

    if-nez v0, :cond_1

    .line 39
    sget-object v0, Ldef/gb;->mW:Ldef/ft;

    sput-object v0, Ldef/ga;->mW:Ldef/ft;

    .line 40
    sget-object v0, Ldef/gb;->mW:Ldef/ft;

    const-string v1, "ARouter::"

    const-string v2, "ARouter init start."

    invoke-interface {v0, v1, v2}, Ldef/ft;->n(Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    invoke-static {p0}, Ldef/gb;->c(Landroid/app/Application;)Z

    move-result p0

    sput-boolean p0, Ldef/ga;->mV:Z

    .line 43
    sget-boolean p0, Ldef/ga;->mV:Z

    if-eqz p0, :cond_0

    .line 44
    invoke-static {}, Ldef/gb;->fo()V

    .line 47
    :cond_0
    sget-object p0, Ldef/gb;->mW:Ldef/ft;

    const-string v0, "ARouter::"

    const-string v1, "ARouter init over."

    invoke-interface {p0, v0, v1}, Ldef/ft;->n(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public static fd()Z
    .locals 1

    .line 120
    invoke-static {}, Ldef/gb;->fd()Z

    move-result v0

    return v0
.end method

.method public static ff()Ldef/ga;
    .locals 2

    .line 56
    sget-boolean v0, Ldef/ga;->mV:Z

    if-eqz v0, :cond_2

    .line 59
    sget-object v0, Ldef/ga;->mU:Ldef/ga;

    if-nez v0, :cond_1

    .line 60
    const-class v0, Ldef/ga;

    monitor-enter v0

    .line 61
    :try_start_0
    sget-object v1, Ldef/ga;->mU:Ldef/ga;

    if-nez v1, :cond_0

    .line 62
    new-instance v1, Ldef/ga;

    invoke-direct {v1}, Ldef/ga;-><init>()V

    sput-object v1, Ldef/ga;->mU:Ldef/ga;

    .line 64
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 66
    :cond_1
    :goto_0
    sget-object v0, Ldef/ga;->mU:Ldef/ga;

    return-object v0

    .line 57
    :cond_2
    new-instance v0, Ldef/ez;

    const-string v1, "ARouter::Init::Invoke init(context) first!"

    invoke-direct {v0, v1}, Ldef/ez;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static declared-synchronized fg()V
    .locals 2

    const-class v0, Ldef/ga;

    monitor-enter v0

    .line 71
    :try_start_0
    invoke-static {}, Ldef/gb;->fg()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 72
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    .line 70
    monitor-exit v0

    throw v1
.end method

.method public static fh()Z
    .locals 1

    .line 75
    invoke-static {}, Ldef/gb;->fh()Z

    move-result v0

    return v0
.end method

.method public static declared-synchronized fi()V
    .locals 2

    const-class v0, Ldef/ga;

    monitor-enter v0

    .line 79
    :try_start_0
    invoke-static {}, Ldef/gb;->fi()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 80
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    .line 78
    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized fj()V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-class v0, Ldef/ga;

    monitor-enter v0

    .line 100
    :try_start_0
    invoke-static {}, Ldef/gb;->fj()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 101
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    .line 99
    monitor-exit v0

    throw v1
.end method

.method public static fk()Z
    .locals 1

    .line 104
    invoke-static {}, Ldef/gb;->fk()Z

    move-result v0

    return v0
.end method

.method public static fl()V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 112
    invoke-static {}, Ldef/gb;->fl()V

    return-void
.end method

.method public static declared-synchronized fm()V
    .locals 2

    const-class v0, Ldef/ga;

    monitor-enter v0

    .line 116
    :try_start_0
    invoke-static {}, Ldef/gb;->fm()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 117
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    .line 115
    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized printStackTrace()V
    .locals 2

    const-class v0, Ldef/ga;

    monitor-enter v0

    .line 83
    :try_start_0
    invoke-static {}, Ldef/gb;->printStackTrace()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 84
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    .line 82
    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public R(Ljava/lang/String;)Ldef/fb;
    .locals 1

    .line 140
    invoke-static {}, Ldef/gb;->fn()Ldef/gb;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/gb;->R(Ljava/lang/String;)Ldef/fb;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/content/Context;Ldef/fb;ILdef/fi;)Ljava/lang/Object;
    .locals 1

    .line 183
    invoke-static {}, Ldef/gb;->fn()Ldef/gb;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Ldef/gb;->a(Landroid/content/Context;Ldef/fb;ILdef/fi;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public d(Landroid/net/Uri;)Ldef/fb;
    .locals 1

    .line 160
    invoke-static {}, Ldef/gb;->fn()Ldef/gb;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/gb;->d(Landroid/net/Uri;)Ldef/fb;

    move-result-object p1

    return-object p1
.end method

.method public declared-synchronized destroy()V
    .locals 1

    monitor-enter p0

    .line 91
    :try_start_0
    invoke-static {}, Ldef/gb;->destroy()V

    const/4 v0, 0x0

    .line 92
    sput-boolean v0, Ldef/ga;->mV:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 93
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 90
    monitor-exit p0

    throw v0
.end method

.method public inject(Ljava/lang/Object;)V
    .locals 0

    .line 131
    invoke-static {p1}, Ldef/gb;->inject(Ljava/lang/Object;)V

    return-void
.end method

.method public n(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "+TT;>;)TT;"
        }
    .end annotation

    .line 171
    invoke-static {}, Ldef/gb;->fn()Ldef/gb;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/gb;->n(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public q(Ljava/lang/String;Ljava/lang/String;)Ldef/fb;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 151
    invoke-static {}, Ldef/gb;->fn()Ldef/gb;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ldef/gb;->q(Ljava/lang/String;Ljava/lang/String;)Ldef/fb;

    move-result-object p1

    return-object p1
.end method

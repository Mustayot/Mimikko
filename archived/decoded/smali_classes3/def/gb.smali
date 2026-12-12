.class final Ldef/gb;
.super Ljava/lang/Object;
.source "_ARouter.java"


# static fields
.field private static mContext:Landroid/content/Context;

.field private static volatile mV:Z

.field static mW:Ldef/ft;

.field private static volatile mZ:Z

.field private static volatile mu:Ljava/util/concurrent/ThreadPoolExecutor;

.field private static volatile na:Z

.field private static volatile nb:Z

.field private static volatile nc:Ldef/gb;

.field private static nd:Ldef/fo;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 45
    new-instance v0, Ldef/gh;

    const-string v1, "ARouter::"

    invoke-direct {v0, v1}, Ldef/gh;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldef/gb;->mW:Ldef/ft;

    const/4 v0, 0x0

    .line 46
    sput-boolean v0, Ldef/gb;->mZ:Z

    .line 47
    sput-boolean v0, Ldef/gb;->na:Z

    .line 48
    sput-boolean v0, Ldef/gb;->nb:Z

    const/4 v1, 0x0

    .line 49
    sput-object v1, Ldef/gb;->nc:Ldef/gb;

    .line 50
    sput-boolean v0, Ldef/gb;->mV:Z

    .line 51
    invoke-static {}, Ldef/gd;->fp()Ldef/gd;

    move-result-object v0

    sput-object v0, Ldef/gb;->mu:Ljava/util/concurrent/ThreadPoolExecutor;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private S(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 227
    invoke-static {p1}, Ldef/gk;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    :try_start_0
    const-string v0, "/"

    const/4 v1, 0x1

    .line 232
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 233
    invoke-static {p1}, Ldef/gk;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p1

    .line 234
    :cond_0
    new-instance p1, Ldef/ey;

    const-string v0, "ARouter::Extract the default group failed! There\'s nothing between 2 \'/\'!"

    invoke-direct {p1, v0}, Ldef/ey;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    .line 239
    sget-object v0, Ldef/gb;->mW:Ldef/ft;

    const-string v1, "ARouter::"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to extract default group! "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ldef/ft;->o(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    .line 228
    :cond_1
    new-instance p1, Ldef/ey;

    const-string v0, "ARouter::Extract the default group failed, the path must be start with \'/\' and contain more than 2 \'/\'!"

    invoke-direct {p1, v0}, Ldef/ey;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic a(Ldef/gb;Landroid/content/Context;Ldef/fb;ILdef/fi;)Ljava/lang/Object;
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2, p3, p4}, Ldef/gb;->b(Landroid/content/Context;Ldef/fb;ILdef/fi;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static a(Ldef/ft;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 167
    sput-object p0, Ldef/gb;->mW:Ldef/ft;

    :cond_0
    return-void
.end method

.method static declared-synchronized a(Ljava/util/concurrent/ThreadPoolExecutor;)V
    .locals 1

    const-class v0, Ldef/gb;

    monitor-enter v0

    .line 149
    :try_start_0
    sput-object p0, Ldef/gb;->mu:Ljava/util/concurrent/ThreadPoolExecutor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 150
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    .line 148
    monitor-exit v0

    throw p0
.end method

.method private b(Landroid/content/Context;Ldef/fb;ILdef/fi;)Ljava/lang/Object;
    .locals 9

    if-nez p1, :cond_0

    .line 336
    sget-object p1, Ldef/gb;->mContext:Landroid/content/Context;

    :cond_0
    move-object v3, p1

    .line 338
    sget-object p1, Ldef/gb$3;->mw:[I

    invoke-virtual {p2}, Ldef/fb;->eY()Lcom/alibaba/android/arouter/facade/enums/RouteType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/alibaba/android/arouter/facade/enums/RouteType;->ordinal()I

    move-result v0

    aget p1, p1, v0

    const/4 v7, 0x0

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_2

    .line 378
    :pswitch_0
    invoke-virtual {p2}, Ldef/fb;->eZ()Ljava/lang/Class;

    move-result-object p1

    const/4 p3, 0x0

    .line 380
    :try_start_0
    new-array p4, p3, [Ljava/lang/Class;

    invoke-virtual {p1, p4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    new-array p3, p3, [Ljava/lang/Object;

    invoke-virtual {p1, p3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 381
    instance-of p3, p1, Landroid/app/Fragment;

    if-eqz p3, :cond_1

    .line 382
    move-object p3, p1

    check-cast p3, Landroid/app/Fragment;

    invoke-virtual {p2}, Ldef/fb;->getExtras()Landroid/os/Bundle;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/app/Fragment;->setArguments(Landroid/os/Bundle;)V

    goto :goto_0

    .line 383
    :cond_1
    instance-of p3, p1, Landroid/support/v4/app/Fragment;

    if-eqz p3, :cond_2

    .line 384
    move-object p3, p1

    check-cast p3, Landroid/support/v4/app/Fragment;

    invoke-virtual {p2}, Ldef/fb;->getExtras()Landroid/os/Bundle;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/support/v4/app/Fragment;->setArguments(Landroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    :goto_0
    return-object p1

    :catch_0
    move-exception p1

    .line 389
    sget-object p2, Ldef/gb;->mW:Ldef/ft;

    const-string p3, "ARouter::"

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Fetch fragment instance error, "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p1

    invoke-static {p1}, Ldef/gk;->a([Ljava/lang/StackTraceElement;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p3, p1}, Ldef/ft;->p(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 374
    :pswitch_1
    invoke-virtual {p2}, Ldef/fb;->eO()Ldef/fv;

    move-result-object p1

    return-object p1

    .line 341
    :pswitch_2
    new-instance v4, Landroid/content/Intent;

    invoke-virtual {p2}, Ldef/fb;->eZ()Ljava/lang/Class;

    move-result-object p1

    invoke-direct {v4, v3, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 342
    invoke-virtual {p2}, Ldef/fb;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 345
    invoke-virtual {p2}, Ldef/fb;->getFlags()I

    move-result p1

    const/4 v0, -0x1

    if-eq v0, p1, :cond_3

    .line 347
    invoke-virtual {v4, p1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    goto :goto_1

    .line 348
    :cond_3
    instance-of p1, v3, Landroid/app/Activity;

    if-nez p1, :cond_4

    const/high16 p1, 0x10000000

    .line 349
    invoke-virtual {v4, p1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 353
    :cond_4
    :goto_1
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v8, Ldef/gb$2;

    move-object v0, v8

    move-object v1, p0

    move v2, p3

    move-object v5, p2

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Ldef/gb$2;-><init>(Ldef/gb;ILandroid/content/Context;Landroid/content/Intent;Ldef/fb;Ldef/fi;)V

    invoke-virtual {p1, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-object v7

    :goto_2
    return-object v7

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method protected static declared-synchronized c(Landroid/app/Application;)Z
    .locals 3

    const-class v0, Ldef/gb;

    monitor-enter v0

    .line 60
    :try_start_0
    sput-object p0, Ldef/gb;->mContext:Landroid/content/Context;

    .line 61
    sget-object p0, Ldef/gb;->mContext:Landroid/content/Context;

    sget-object v1, Ldef/gb;->mu:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-static {p0, v1}, Ldef/ew;->a(Landroid/content/Context;Ljava/util/concurrent/ThreadPoolExecutor;)V

    .line 62
    sget-object p0, Ldef/gb;->mW:Ldef/ft;

    const-string v1, "ARouter::"

    const-string v2, "ARouter init success!"

    invoke-interface {p0, v1, v2}, Ldef/ft;->n(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 63
    sput-boolean p0, Ldef/gb;->mV:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 69
    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    .line 59
    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized destroy()V
    .locals 4

    const-class v0, Ldef/gb;

    monitor-enter v0

    .line 76
    :try_start_0
    invoke-static {}, Ldef/gb;->fh()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    .line 77
    sput-boolean v1, Ldef/gb;->mV:Z

    .line 78
    invoke-static {}, Ldef/ew;->suspend()V

    .line 79
    sget-object v1, Ldef/gb;->mW:Ldef/ft;

    const-string v2, "ARouter::"

    const-string v3, "ARouter destroy success!"

    invoke-interface {v1, v2, v3}, Ldef/ft;->n(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 81
    :cond_0
    sget-object v1, Ldef/gb;->mW:Ldef/ft;

    const-string v2, "ARouter::"

    const-string v3, "Destroy can be used in debug mode only!"

    invoke-interface {v1, v2, v3}, Ldef/ft;->p(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 83
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    .line 75
    monitor-exit v0

    throw v1
.end method

.method static fd()Z
    .locals 1

    .line 158
    sget-boolean v0, Ldef/gb;->mZ:Z

    return v0
.end method

.method static declared-synchronized fg()V
    .locals 4

    const-class v0, Ldef/gb;

    monitor-enter v0

    const/4 v1, 0x1

    .line 101
    :try_start_0
    sput-boolean v1, Ldef/gb;->na:Z

    .line 102
    sget-object v1, Ldef/gb;->mW:Ldef/ft;

    const-string v2, "ARouter::"

    const-string v3, "ARouter openDebug"

    invoke-interface {v1, v2, v3}, Ldef/ft;->n(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 103
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    .line 100
    monitor-exit v0

    throw v1
.end method

.method static fh()Z
    .locals 1

    .line 162
    sget-boolean v0, Ldef/gb;->na:Z

    return v0
.end method

.method static declared-synchronized fi()V
    .locals 4

    const-class v0, Ldef/gb;

    monitor-enter v0

    .line 106
    :try_start_0
    sget-object v1, Ldef/gb;->mW:Ldef/ft;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Ldef/ft;->x(Z)V

    .line 107
    sget-object v1, Ldef/gb;->mW:Ldef/ft;

    const-string v2, "ARouter::"

    const-string v3, "ARouter openLog"

    invoke-interface {v1, v2, v3}, Ldef/ft;->n(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 108
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    .line 105
    monitor-exit v0

    throw v1
.end method

.method static declared-synchronized fj()V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-class v0, Ldef/gb;

    monitor-enter v0

    const/4 v1, 0x1

    .line 112
    :try_start_0
    sput-boolean v1, Ldef/gb;->nb:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 113
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    .line 111
    monitor-exit v0

    throw v1
.end method

.method static fk()Z
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 117
    sget-boolean v0, Ldef/gb;->nb:Z

    return v0
.end method

.method static fl()V
    .locals 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, "ARouter::"

    const-string v1, "ARouter start attachBaseContext"

    .line 122
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    const-string v0, "android.app.ActivityThread"

    .line 124
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "currentActivityThread"

    const/4 v2, 0x0

    .line 127
    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v3, 0x1

    .line 128
    invoke-virtual {v1, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    const/4 v4, 0x0

    .line 129
    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "mInstrumentation"

    .line 132
    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 133
    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 136
    new-instance v2, Ldef/eu;

    invoke-direct {v2}, Ldef/eu;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v0, "ARouter::"

    const-string v1, "ARouter hook instrumentation success!"

    .line 137
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "ARouter::"

    .line 139
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ARouter hook instrumentation failed! ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method static declared-synchronized fm()V
    .locals 4

    const-class v0, Ldef/gb;

    monitor-enter v0

    const/4 v1, 0x1

    .line 153
    :try_start_0
    sput-boolean v1, Ldef/gb;->mZ:Z

    .line 154
    sget-object v1, Ldef/gb;->mW:Ldef/ft;

    const-string v2, "ARouter::"

    const-string v3, "ARouter monitorMode on"

    invoke-interface {v1, v2, v3}, Ldef/ft;->n(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 155
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    .line 152
    monitor-exit v0

    throw v1
.end method

.method protected static fn()Ldef/gb;
    .locals 2

    .line 86
    sget-boolean v0, Ldef/gb;->mV:Z

    if-eqz v0, :cond_2

    .line 89
    sget-object v0, Ldef/gb;->nc:Ldef/gb;

    if-nez v0, :cond_1

    .line 90
    const-class v0, Ldef/gb;

    monitor-enter v0

    .line 91
    :try_start_0
    sget-object v1, Ldef/gb;->nc:Ldef/gb;

    if-nez v1, :cond_0

    .line 92
    new-instance v1, Ldef/gb;

    invoke-direct {v1}, Ldef/gb;-><init>()V

    sput-object v1, Ldef/gb;->nc:Ldef/gb;

    .line 94
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 96
    :cond_1
    :goto_0
    sget-object v0, Ldef/gb;->nc:Ldef/gb;

    return-object v0

    .line 87
    :cond_2
    new-instance v0, Ldef/ez;

    const-string v1, "ARouterCore::Init::Invoke init(context) first!"

    invoke-direct {v0, v1}, Ldef/ez;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static fo()V
    .locals 2

    .line 246
    invoke-static {}, Ldef/ga;->ff()Ldef/ga;

    move-result-object v0

    const-string v1, "/arouter/service/interceptor"

    invoke-virtual {v0, v1}, Ldef/ga;->R(Ljava/lang/String;)Ldef/fb;

    move-result-object v0

    invoke-virtual {v0}, Ldef/fb;->eQ()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/fo;

    sput-object v0, Ldef/gb;->nd:Ldef/fo;

    return-void
.end method

.method static inject(Ljava/lang/Object;)V
    .locals 2

    .line 172
    invoke-static {}, Ldef/ga;->ff()Ldef/ga;

    move-result-object v0

    const-string v1, "/arouter/service/autowired"

    invoke-virtual {v0, v1}, Ldef/ga;->R(Ljava/lang/String;)Ldef/fb;

    move-result-object v0

    invoke-virtual {v0}, Ldef/fb;->eQ()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/fl;

    if-eqz v0, :cond_0

    .line 174
    invoke-interface {v0, p0}, Ldef/fl;->l(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method static declared-synchronized printStackTrace()V
    .locals 4

    const-class v0, Ldef/gb;

    monitor-enter v0

    .line 144
    :try_start_0
    sget-object v1, Ldef/gb;->mW:Ldef/ft;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Ldef/ft;->y(Z)V

    .line 145
    sget-object v1, Ldef/gb;->mW:Ldef/ft;

    const-string v2, "ARouter::"

    const-string v3, "ARouter printStackTrace"

    invoke-interface {v1, v2, v3}, Ldef/ft;->n(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 146
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    .line 143
    monitor-exit v0

    throw v1
.end method


# virtual methods
.method protected R(Ljava/lang/String;)Ldef/fb;
    .locals 2

    .line 182
    invoke-static {p1}, Ldef/gk;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 185
    invoke-static {}, Ldef/ga;->ff()Ldef/ga;

    move-result-object v0

    const-class v1, Ldef/fp;

    invoke-virtual {v0, v1}, Ldef/ga;->n(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/fp;

    if-eqz v0, :cond_0

    .line 187
    invoke-interface {v0, p1}, Ldef/fp;->P(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 189
    :cond_0
    invoke-direct {p0, p1}, Ldef/gb;->S(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Ldef/gb;->q(Ljava/lang/String;Ljava/lang/String;)Ldef/fb;

    move-result-object p1

    return-object p1

    .line 183
    :cond_1
    new-instance p1, Ldef/ey;

    const-string v0, "ARouter::Parameter is invalid!"

    invoke-direct {p1, v0}, Ldef/ey;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected a(Landroid/content/Context;Ldef/fb;ILdef/fi;)Ljava/lang/Object;
    .locals 9

    const/4 v0, 0x0

    .line 276
    :try_start_0
    invoke-static {p2}, Ldef/ew;->b(Ldef/fb;)V
    :try_end_0
    .catch Ldef/fa; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p4, :cond_0

    .line 299
    invoke-interface {p4, p2}, Ldef/fi;->c(Ldef/fb;)V

    .line 302
    :cond_0
    invoke-virtual {p2}, Ldef/fb;->eP()Z

    move-result v1

    if-nez v1, :cond_1

    .line 303
    sget-object v1, Ldef/gb;->nd:Ldef/fo;

    new-instance v8, Ldef/gb$1;

    move-object v2, v8

    move-object v3, p0

    move-object v4, p1

    move v5, p3

    move-object v6, p4

    move-object v7, p2

    invoke-direct/range {v2 .. v7}, Ldef/gb$1;-><init>(Ldef/gb;Landroid/content/Context;ILdef/fi;Ldef/fb;)V

    invoke-interface {v1, p2, v8}, Ldef/fo;->a(Ldef/fb;Ldef/fg;)V

    return-object v0

    .line 329
    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Ldef/gb;->b(Landroid/content/Context;Ldef/fb;ILdef/fi;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :catch_0
    move-exception p3

    .line 278
    sget-object v1, Ldef/gb;->mW:Ldef/ft;

    const-string v2, "ARouter::"

    invoke-virtual {p3}, Ldef/fa;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-interface {v1, v2, p3}, Ldef/ft;->o(Ljava/lang/String;Ljava/lang/String;)V

    .line 280
    invoke-static {}, Ldef/gb;->fh()Z

    move-result p3

    if-eqz p3, :cond_2

    .line 281
    sget-object p3, Ldef/gb;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "There\'s no route matched!\n Path = ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 282
    invoke-virtual {p2}, Ldef/fb;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "]\n Group = ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 283
    invoke-virtual {p2}, Ldef/fb;->getGroup()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    .line 281
    invoke-static {p3, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p3

    .line 283
    invoke-virtual {p3}, Landroid/widget/Toast;->show()V

    :cond_2
    if-eqz p4, :cond_3

    .line 287
    invoke-interface {p4, p2}, Ldef/fi;->d(Ldef/fb;)V

    goto :goto_0

    .line 289
    :cond_3
    invoke-static {}, Ldef/ga;->ff()Ldef/ga;

    move-result-object p3

    const-class p4, Ldef/fn;

    invoke-virtual {p3, p4}, Ldef/ga;->n(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ldef/fn;

    if-eqz p3, :cond_4

    .line 291
    invoke-interface {p3, p1, p2}, Ldef/fn;->a(Landroid/content/Context;Ldef/fb;)V

    :cond_4
    :goto_0
    return-object v0
.end method

.method protected d(Landroid/net/Uri;)Ldef/fb;
    .locals 4

    if-eqz p1, :cond_1

    .line 197
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/gk;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 200
    invoke-static {}, Ldef/ga;->ff()Ldef/ga;

    move-result-object v0

    const-class v1, Ldef/fp;

    invoke-virtual {v0, v1}, Ldef/ga;->n(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/fp;

    if-eqz v0, :cond_0

    .line 202
    invoke-interface {v0, p1}, Ldef/fp;->c(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object p1

    .line 204
    :cond_0
    new-instance v0, Ldef/fb;

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Ldef/gb;->S(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, p1, v3}, Ldef/fb;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/os/Bundle;)V

    return-object v0

    .line 198
    :cond_1
    new-instance p1, Ldef/ey;

    const-string v0, "ARouter::Parameter invalid!"

    invoke-direct {p1, v0}, Ldef/ey;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected n(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "+TT;>;)TT;"
        }
    .end annotation

    .line 251
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/ew;->M(Ljava/lang/String;)Ldef/fb;

    move-result-object v0

    if-nez v0, :cond_0

    .line 255
    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldef/ew;->M(Ljava/lang/String;)Ldef/fb;

    move-result-object v0

    .line 258
    :cond_0
    invoke-static {v0}, Ldef/ew;->b(Ldef/fb;)V

    .line 259
    invoke-virtual {v0}, Ldef/fb;->eO()Ldef/fv;

    move-result-object p1
    :try_end_0
    .catch Ldef/fa; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 261
    sget-object v0, Ldef/gb;->mW:Ldef/ft;

    const-string v1, "ARouter::"

    invoke-virtual {p1}, Ldef/fa;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ldef/ft;->o(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method protected q(Ljava/lang/String;Ljava/lang/String;)Ldef/fb;
    .locals 2

    .line 212
    invoke-static {p1}, Ldef/gk;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p2}, Ldef/gk;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 215
    invoke-static {}, Ldef/ga;->ff()Ldef/ga;

    move-result-object v0

    const-class v1, Ldef/fp;

    invoke-virtual {v0, v1}, Ldef/ga;->n(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/fp;

    if-eqz v0, :cond_0

    .line 217
    invoke-interface {v0, p1}, Ldef/fp;->P(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 219
    :cond_0
    new-instance v0, Ldef/fb;

    invoke-direct {v0, p1, p2}, Ldef/fb;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 213
    :cond_1
    new-instance p1, Ldef/ey;

    const-string p2, "ARouter::Parameter is invalid!"

    invoke-direct {p1, p2}, Ldef/ey;-><init>(Ljava/lang/String;)V

    throw p1
.end method

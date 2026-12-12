.class public Ldef/b;
.super Ldef/d;
.source "ArchTaskExecutor.java"


# annotations
.annotation build Landroid/support/annotation/RestrictTo;
    value = {
        .enum Landroid/support/annotation/RestrictTo$Scope;->LIBRARY_GROUP:Landroid/support/annotation/RestrictTo$Scope;
    }
.end annotation


# static fields
.field private static volatile aF:Ldef/b;

.field private static final aI:Ljava/util/concurrent/Executor;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end field

.field private static final sMainThreadExecutor:Ljava/util/concurrent/Executor;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end field


# instance fields
.field private aG:Ldef/d;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end field

.field private aH:Ldef/d;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    new-instance v0, Ldef/b$1;

    invoke-direct {v0}, Ldef/b$1;-><init>()V

    sput-object v0, Ldef/b;->sMainThreadExecutor:Ljava/util/concurrent/Executor;

    .line 50
    new-instance v0, Ldef/b$2;

    invoke-direct {v0}, Ldef/b$2;-><init>()V

    sput-object v0, Ldef/b;->aI:Ljava/util/concurrent/Executor;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 57
    invoke-direct {p0}, Ldef/d;-><init>()V

    .line 58
    new-instance v0, Ldef/c;

    invoke-direct {v0}, Ldef/c;-><init>()V

    iput-object v0, p0, Ldef/b;->aH:Ldef/d;

    .line 59
    iget-object v0, p0, Ldef/b;->aH:Ldef/d;

    iput-object v0, p0, Ldef/b;->aG:Ldef/d;

    return-void
.end method

.method public static T()Ldef/b;
    .locals 2
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 69
    sget-object v0, Ldef/b;->aF:Ldef/b;

    if-eqz v0, :cond_0

    .line 70
    sget-object v0, Ldef/b;->aF:Ldef/b;

    return-object v0

    .line 72
    :cond_0
    const-class v0, Ldef/b;

    monitor-enter v0

    .line 73
    :try_start_0
    sget-object v1, Ldef/b;->aF:Ldef/b;

    if-nez v1, :cond_1

    .line 74
    new-instance v1, Ldef/b;

    invoke-direct {v1}, Ldef/b;-><init>()V

    sput-object v1, Ldef/b;->aF:Ldef/b;

    .line 76
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 77
    sget-object v0, Ldef/b;->aF:Ldef/b;

    return-object v0

    :catchall_0
    move-exception v1

    .line 76
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static U()Ljava/util/concurrent/Executor;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 111
    sget-object v0, Ldef/b;->aI:Ljava/util/concurrent/Executor;

    return-object v0
.end method

.method public static getMainThreadExecutor()Ljava/util/concurrent/Executor;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 106
    sget-object v0, Ldef/b;->sMainThreadExecutor:Ljava/util/concurrent/Executor;

    return-object v0
.end method


# virtual methods
.method public V()Z
    .locals 1

    .line 116
    iget-object v0, p0, Ldef/b;->aG:Ldef/d;

    invoke-virtual {v0}, Ldef/d;->V()Z

    move-result v0

    return v0
.end method

.method public a(Ldef/d;)V
    .locals 0
    .param p1    # Ldef/d;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    if-nez p1, :cond_0

    .line 91
    iget-object p1, p0, Ldef/b;->aH:Ldef/d;

    :cond_0
    iput-object p1, p0, Ldef/b;->aG:Ldef/d;

    return-void
.end method

.method public c(Ljava/lang/Runnable;)V
    .locals 1

    .line 96
    iget-object v0, p0, Ldef/b;->aG:Ldef/d;

    invoke-virtual {v0, p1}, Ldef/d;->c(Ljava/lang/Runnable;)V

    return-void
.end method

.method public d(Ljava/lang/Runnable;)V
    .locals 1

    .line 101
    iget-object v0, p0, Ldef/b;->aG:Ldef/d;

    invoke-virtual {v0, p1}, Ldef/d;->d(Ljava/lang/Runnable;)V

    return-void
.end method

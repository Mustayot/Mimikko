.class public Lcom/android/launcher3/util/p;
.super Ljava/lang/Object;
.source "LooperIdleLock.java"

# interfaces
.implements Landroid/os/MessageQueue$IdleHandler;
.implements Ljava/lang/Runnable;


# instance fields
.field private amI:Z

.field private final mLock:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/os/Looper;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/android/launcher3/util/p;->mLock:Ljava/lang/Object;

    const/4 p1, 0x1

    .line 35
    iput-boolean p1, p0, Lcom/android/launcher3/util/p;->amI:Z

    .line 36
    sget-boolean p1, Lcom/android/launcher3/bf;->Jt:Z

    if-eqz p1, :cond_0

    .line 37
    invoke-virtual {p2}, Landroid/os/Looper;->getQueue()Landroid/os/MessageQueue;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/os/MessageQueue;->addIdleHandler(Landroid/os/MessageQueue$IdleHandler;)V

    goto :goto_0

    .line 41
    :cond_0
    new-instance p1, Lcom/android/launcher3/util/o;

    invoke-direct {p1, p2}, Lcom/android/launcher3/util/o;-><init>(Landroid/os/Looper;)V

    invoke-virtual {p1, p0}, Lcom/android/launcher3/util/o;->execute(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public D(J)Z
    .locals 1

    .line 60
    iget-boolean v0, p0, Lcom/android/launcher3/util/p;->amI:Z

    if-eqz v0, :cond_0

    .line 64
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/util/p;->mLock:Ljava/lang/Object;

    invoke-virtual {v0, p1, p2}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 69
    :catch_0
    :cond_0
    iget-boolean p1, p0, Lcom/android/launcher3/util/p;->amI:Z

    return p1
.end method

.method public queueIdle()Z
    .locals 3

    .line 52
    iget-object v0, p0, Lcom/android/launcher3/util/p;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 53
    :try_start_0
    iput-boolean v1, p0, Lcom/android/launcher3/util/p;->amI:Z

    .line 54
    iget-object v2, p0, Lcom/android/launcher3/util/p;->mLock:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->notify()V

    .line 55
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public run()V
    .locals 1

    .line 47
    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/os/MessageQueue;->addIdleHandler(Landroid/os/MessageQueue$IdleHandler;)V

    return-void
.end method

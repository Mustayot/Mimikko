.class public Lcom/android/launcher3/LauncherModel$c;
.super Ljava/lang/Object;
.source "LauncherModel.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/LauncherModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation


# instance fields
.field final synthetic CQ:Lcom/android/launcher3/LauncherModel;

.field private final Df:Lcom/android/launcher3/model/i;


# direct methods
.method private constructor <init>(Lcom/android/launcher3/LauncherModel;Lcom/android/launcher3/model/i;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/concurrent/CancellationException;
        }
    .end annotation

    .line 646
    iput-object p1, p0, Lcom/android/launcher3/LauncherModel$c;->CQ:Lcom/android/launcher3/LauncherModel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 647
    iget-object v0, p1, Lcom/android/launcher3/LauncherModel;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 648
    :try_start_0
    iget-object v1, p1, Lcom/android/launcher3/LauncherModel;->CH:Lcom/android/launcher3/model/i;

    if-ne v1, p2, :cond_0

    .line 651
    iput-object p2, p0, Lcom/android/launcher3/LauncherModel$c;->Df:Lcom/android/launcher3/model/i;

    const/4 p2, 0x1

    .line 652
    iput-boolean p2, p1, Lcom/android/launcher3/LauncherModel;->CI:Z

    const/4 p2, 0x0

    .line 653
    invoke-static {p1, p2}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/LauncherModel;Z)Z

    .line 654
    monitor-exit v0

    return-void

    .line 649
    :cond_0
    new-instance p1, Ljava/util/concurrent/CancellationException;

    const-string p2, "Loader already stopped"

    invoke-direct {p1, p2}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_0
    move-exception p1

    .line 654
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method synthetic constructor <init>(Lcom/android/launcher3/LauncherModel;Lcom/android/launcher3/model/i;Lcom/android/launcher3/LauncherModel$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/concurrent/CancellationException;
        }
    .end annotation

    .line 642
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/LauncherModel$c;-><init>(Lcom/android/launcher3/LauncherModel;Lcom/android/launcher3/model/i;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 3

    .line 666
    iget-object v0, p0, Lcom/android/launcher3/LauncherModel$c;->CQ:Lcom/android/launcher3/LauncherModel;

    iget-object v0, v0, Lcom/android/launcher3/LauncherModel;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 668
    :try_start_0
    iget-object v1, p0, Lcom/android/launcher3/LauncherModel$c;->CQ:Lcom/android/launcher3/LauncherModel;

    iget-object v1, v1, Lcom/android/launcher3/LauncherModel;->CH:Lcom/android/launcher3/model/i;

    iget-object v2, p0, Lcom/android/launcher3/LauncherModel$c;->Df:Lcom/android/launcher3/model/i;

    if-ne v1, v2, :cond_0

    .line 669
    iget-object v1, p0, Lcom/android/launcher3/LauncherModel$c;->CQ:Lcom/android/launcher3/LauncherModel;

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/android/launcher3/LauncherModel;->CH:Lcom/android/launcher3/model/i;

    .line 671
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/LauncherModel$c;->CQ:Lcom/android/launcher3/LauncherModel;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/android/launcher3/LauncherModel;->CI:Z

    .line 672
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public commit()V
    .locals 3

    .line 658
    iget-object v0, p0, Lcom/android/launcher3/LauncherModel$c;->CQ:Lcom/android/launcher3/LauncherModel;

    iget-object v0, v0, Lcom/android/launcher3/LauncherModel;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 660
    :try_start_0
    iget-object v1, p0, Lcom/android/launcher3/LauncherModel$c;->CQ:Lcom/android/launcher3/LauncherModel;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/LauncherModel;Z)Z

    .line 661
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

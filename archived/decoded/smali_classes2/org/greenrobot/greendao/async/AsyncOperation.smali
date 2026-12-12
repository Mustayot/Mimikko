.class public Lorg/greenrobot/greendao/async/AsyncOperation;
.super Ljava/lang/Object;
.source "AsyncOperation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/greenrobot/greendao/async/AsyncOperation$OperationType;
    }
.end annotation


# static fields
.field public static final ecA:I = 0x2

.field public static final ecB:I = 0x4

.field public static final ecz:I = 0x1


# instance fields
.field private volatile completed:Z

.field final ecC:Lorg/greenrobot/greendao/async/AsyncOperation$OperationType;

.field private final ecD:Ldef/cid;

.field final ecE:Ljava/lang/Object;

.field volatile ecF:J

.field volatile ecG:J

.field final ecH:Ljava/lang/Exception;

.field volatile ecI:I

.field ecJ:I

.field final ecv:Ldef/chq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/chq<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final flags:I

.field volatile result:Ljava/lang/Object;

.field volatile throwable:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lorg/greenrobot/greendao/async/AsyncOperation$OperationType;Ldef/chq;Ldef/cid;Ljava/lang/Object;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/greenrobot/greendao/async/AsyncOperation$OperationType;",
            "Ldef/chq<",
            "**>;",
            "Ldef/cid;",
            "Ljava/lang/Object;",
            "I)V"
        }
    .end annotation

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    iput-object p1, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->ecC:Lorg/greenrobot/greendao/async/AsyncOperation$OperationType;

    .line 70
    iput p5, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->flags:I

    .line 71
    iput-object p2, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->ecv:Ldef/chq;

    .line 72
    iput-object p3, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->ecD:Ldef/cid;

    .line 73
    iput-object p4, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->ecE:Ljava/lang/Object;

    and-int/lit8 p1, p5, 0x4

    if-eqz p1, :cond_0

    .line 74
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "AsyncOperation was created here"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->ecH:Ljava/lang/Exception;

    return-void
.end method


# virtual methods
.method public T(Ljava/lang/Throwable;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->throwable:Ljava/lang/Throwable;

    return-void
.end method

.method a(Lorg/greenrobot/greendao/async/AsyncOperation;)Z
    .locals 1

    if-eqz p1, :cond_0

    .line 124
    invoke-virtual {p0}, Lorg/greenrobot/greendao/async/AsyncOperation;->aXU()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lorg/greenrobot/greendao/async/AsyncOperation;->aXU()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/greenrobot/greendao/async/AsyncOperation;->aXB()Ldef/cid;

    move-result-object v0

    invoke-virtual {p1}, Lorg/greenrobot/greendao/async/AsyncOperation;->aXB()Ldef/cid;

    move-result-object p1

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method aXB()Ldef/cid;
    .locals 1

    .line 116
    iget-object v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->ecD:Ldef/cid;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->ecD:Ldef/cid;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXB()Ldef/cid;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public aXS()Lorg/greenrobot/greendao/async/AsyncOperation$OperationType;
    .locals 1

    .line 86
    iget-object v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->ecC:Lorg/greenrobot/greendao/async/AsyncOperation$OperationType;

    return-object v0
.end method

.method public aXT()Ljava/lang/Object;
    .locals 1

    .line 90
    iget-object v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->ecE:Ljava/lang/Object;

    return-object v0
.end method

.method public aXU()Z
    .locals 2

    .line 112
    iget v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->flags:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public aXV()J
    .locals 2

    .line 128
    iget-wide v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->ecF:J

    return-wide v0
.end method

.method public aXW()J
    .locals 2

    .line 132
    iget-wide v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->ecG:J

    return-wide v0
.end method

.method public declared-synchronized aXX()Ljava/lang/Object;
    .locals 3

    monitor-enter p0

    .line 158
    :goto_0
    :try_start_0
    iget-boolean v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->completed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 160
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 162
    :try_start_2
    new-instance v1, Ldef/cht;

    const-string v2, "Interrupted while waiting for operation to complete"

    invoke-direct {v1, v2, v0}, Ldef/cht;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 165
    :cond_0
    iget-object v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->result:Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 157
    monitor-exit p0

    throw v0
.end method

.method declared-synchronized aXY()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x1

    .line 187
    :try_start_0
    iput-boolean v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->completed:Z

    .line 188
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 189
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 186
    monitor-exit p0

    throw v0
.end method

.method public aXZ()Z
    .locals 1

    .line 192
    iget-boolean v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->completed:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->throwable:Ljava/lang/Throwable;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public aYa()I
    .locals 1

    .line 200
    iget v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->ecI:I

    return v0
.end method

.method public aYb()Ljava/lang/Exception;
    .locals 1

    .line 226
    iget-object v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->ecH:Ljava/lang/Exception;

    return-object v0
.end method

.method public getDuration()J
    .locals 5

    .line 136
    iget-wide v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->ecG:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 139
    iget-wide v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->ecG:J

    iget-wide v2, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->ecF:J

    sub-long/2addr v0, v2

    return-wide v0

    .line 137
    :cond_0
    new-instance v0, Ldef/cht;

    const-string v1, "This operation did not yet complete"

    invoke-direct {v0, v1}, Ldef/cht;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public declared-synchronized getResult()Ljava/lang/Object;
    .locals 2

    monitor-enter p0

    .line 101
    :try_start_0
    iget-boolean v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->completed:Z

    if-nez v0, :cond_0

    .line 102
    invoke-virtual {p0}, Lorg/greenrobot/greendao/async/AsyncOperation;->aXX()Ljava/lang/Object;

    .line 104
    :cond_0
    iget-object v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->throwable:Ljava/lang/Throwable;

    if-nez v0, :cond_1

    .line 107
    iget-object v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->result:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 105
    :cond_1
    :try_start_1
    new-instance v0, Lorg/greenrobot/greendao/async/a;

    iget-object v1, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->throwable:Ljava/lang/Throwable;

    invoke-direct {v0, p0, v1}, Lorg/greenrobot/greendao/async/a;-><init>(Lorg/greenrobot/greendao/async/AsyncOperation;Ljava/lang/Throwable;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    .line 100
    monitor-exit p0

    throw v0
.end method

.method public getSequenceNumber()I
    .locals 1

    .line 208
    iget v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->ecJ:I

    return v0
.end method

.method public getThrowable()Ljava/lang/Throwable;
    .locals 1

    .line 78
    iget-object v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->throwable:Ljava/lang/Throwable;

    return-object v0
.end method

.method public isCompleted()Z
    .locals 1

    .line 148
    iget-boolean v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->completed:Z

    return v0
.end method

.method public isFailed()Z
    .locals 1

    .line 144
    iget-object v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->throwable:Ljava/lang/Throwable;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method reset()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 213
    iput-wide v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->ecF:J

    .line 214
    iput-wide v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->ecG:J

    const/4 v0, 0x0

    .line 215
    iput-boolean v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->completed:Z

    const/4 v1, 0x0

    .line 216
    iput-object v1, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->throwable:Ljava/lang/Throwable;

    .line 217
    iput-object v1, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->result:Ljava/lang/Object;

    .line 218
    iput v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->ecI:I

    return-void
.end method

.method public declared-synchronized sT(I)Z
    .locals 2

    monitor-enter p0

    .line 175
    :try_start_0
    iget-boolean v0, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->completed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    int-to-long v0, p1

    .line 177
    :try_start_1
    invoke-virtual {p0, v0, v1}, Ljava/lang/Object;->wait(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 179
    :try_start_2
    new-instance v0, Ldef/cht;

    const-string v1, "Interrupted while waiting for operation to complete"

    invoke-direct {v0, v1, p1}, Ldef/cht;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 182
    :cond_0
    :goto_0
    iget-boolean p1, p0, Lorg/greenrobot/greendao/async/AsyncOperation;->completed:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    .line 174
    monitor-exit p0

    throw p1
.end method

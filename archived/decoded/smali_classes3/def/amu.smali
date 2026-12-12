.class public Ldef/amu;
.super Ljava/lang/Object;
.source "FileDownloadLine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/amu$b;,
        Ldef/amu$a;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a(Ldef/amu$b;)V
    .locals 3

    .line 145
    new-instance v0, Ldef/amu$a;

    invoke-direct {v0, p1}, Ldef/amu$a;-><init>(Ldef/amu$b;)V

    .line 148
    monitor-enter v0

    .line 149
    :try_start_0
    invoke-static {}, Ldef/anh;->Tc()Ldef/anh;

    move-result-object p1

    invoke-virtual {p1, v0}, Ldef/anh;->s(Ljava/lang/Runnable;)V

    .line 151
    invoke-virtual {v0}, Ldef/amu$a;->isFinished()Z

    move-result p1

    if-nez p1, :cond_1

    .line 153
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eq p1, v1, :cond_0

    const-wide/32 v1, 0x30d40

    .line 160
    :try_start_1
    invoke-virtual {v0, v1, v2}, Ljava/lang/Object;->wait(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 162
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 154
    :cond_0
    new-instance p1, Ljava/lang/IllegalThreadStateException;

    const-string v1, "Sorry, FileDownloader can not block the main thread, because the system is also  callbacks ServiceConnection#onServiceConnected method in the main thread."

    invoke-direct {p1, v1}, Ljava/lang/IllegalThreadStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 165
    :cond_1
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method


# virtual methods
.method public hP(I)J
    .locals 2

    .line 63
    invoke-static {}, Ldef/anh;->Tc()Ldef/anh;

    move-result-object v0

    invoke-virtual {v0}, Ldef/anh;->Tk()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 64
    invoke-static {}, Ldef/anh;->Tc()Ldef/anh;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/anh;->hP(I)J

    move-result-wide v0

    return-wide v0

    .line 67
    :cond_0
    new-instance v0, Ldef/amu$2;

    invoke-direct {v0, p0, p1}, Ldef/amu$2;-><init>(Ldef/amu;I)V

    .line 81
    invoke-direct {p0, v0}, Ldef/amu;->a(Ldef/amu$b;)V

    .line 83
    invoke-interface {v0}, Ldef/amu$b;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public hQ(I)J
    .locals 2

    .line 90
    invoke-static {}, Ldef/anh;->Tc()Ldef/anh;

    move-result-object v0

    invoke-virtual {v0}, Ldef/anh;->Tk()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 91
    invoke-static {}, Ldef/anh;->Tc()Ldef/anh;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/anh;->hQ(I)J

    move-result-wide v0

    return-wide v0

    .line 94
    :cond_0
    new-instance v0, Ldef/amu$3;

    invoke-direct {v0, p0, p1}, Ldef/amu$3;-><init>(Ldef/amu;I)V

    .line 108
    invoke-direct {p0, v0}, Ldef/amu;->a(Ldef/amu$b;)V

    .line 110
    invoke-interface {v0}, Ldef/amu$b;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public n(ILjava/lang/String;)B
    .locals 1

    .line 117
    invoke-static {}, Ldef/anh;->Tc()Ldef/anh;

    move-result-object v0

    invoke-virtual {v0}, Ldef/anh;->Tk()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 118
    invoke-static {}, Ldef/anh;->Tc()Ldef/anh;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ldef/anh;->n(ILjava/lang/String;)B

    move-result p1

    return p1

    :cond_0
    if-eqz p2, :cond_1

    .line 121
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p1, -0x3

    return p1

    .line 125
    :cond_1
    new-instance v0, Ldef/amu$4;

    invoke-direct {v0, p0, p1, p2}, Ldef/amu$4;-><init>(Ldef/amu;ILjava/lang/String;)V

    .line 139
    invoke-direct {p0, v0}, Ldef/amu;->a(Ldef/amu$b;)V

    .line 141
    invoke-interface {v0}, Ldef/amu$b;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Byte;

    invoke-virtual {p1}, Ljava/lang/Byte;->byteValue()B

    move-result p1

    return p1
.end method

.method public startForeground(ILandroid/app/Notification;)V
    .locals 1

    .line 39
    invoke-static {}, Ldef/anh;->Tc()Ldef/anh;

    move-result-object v0

    invoke-virtual {v0}, Ldef/anh;->Tk()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 40
    invoke-static {}, Ldef/anh;->Tc()Ldef/anh;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ldef/anh;->startForeground(ILandroid/app/Notification;)V

    return-void

    .line 44
    :cond_0
    new-instance v0, Ldef/amu$1;

    invoke-direct {v0, p0, p1, p2}, Ldef/amu$1;-><init>(Ldef/amu;ILandroid/app/Notification;)V

    .line 56
    invoke-direct {p0, v0}, Ldef/amu;->a(Ldef/amu$b;)V

    return-void
.end method

.class Ldef/ang;
.super Ljava/lang/Object;
.source "FileDownloadTaskLauncher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/ang$c;,
        Ldef/ang$b;,
        Ldef/ang$a;
    }
.end annotation


# instance fields
.field private final bws:Ldef/ang$b;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Ldef/ang$b;

    invoke-direct {v0}, Ldef/ang$b;-><init>()V

    iput-object v0, p0, Ldef/ang;->bws:Ldef/ang$b;

    return-void
.end method

.method public static SY()Ldef/ang;
    .locals 1

    .line 44
    invoke-static {}, Ldef/ang$a;->Ta()Ldef/ang;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method declared-synchronized SZ()V
    .locals 1

    monitor-enter p0

    .line 54
    :try_start_0
    iget-object v0, p0, Ldef/ang;->bws:Ldef/ang$b;

    invoke-virtual {v0}, Ldef/ang$b;->SZ()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 55
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 53
    monitor-exit p0

    throw v0
.end method

.method declared-synchronized a(Ldef/ann$b;)V
    .locals 1

    monitor-enter p0

    .line 50
    :try_start_0
    iget-object v0, p0, Ldef/ang;->bws:Ldef/ang$b;

    invoke-virtual {v0, p1}, Ldef/ang$b;->c(Ldef/ann$b;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 51
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 49
    monitor-exit p0

    throw p1
.end method

.method declared-synchronized b(Ldef/ann$b;)V
    .locals 1

    monitor-enter p0

    .line 58
    :try_start_0
    iget-object v0, p0, Ldef/ang;->bws:Ldef/ang$b;

    invoke-virtual {v0, p1}, Ldef/ang$b;->b(Ldef/ann$b;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 57
    monitor-exit p0

    throw p1
.end method

.method declared-synchronized e(Ldef/amx;)V
    .locals 1

    monitor-enter p0

    .line 62
    :try_start_0
    iget-object v0, p0, Ldef/ang;->bws:Ldef/ang$b;

    invoke-virtual {v0, p1}, Ldef/ang$b;->e(Ldef/amx;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 63
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 61
    monitor-exit p0

    throw p1
.end method

.class public Ldef/nj;
.super Ljava/lang/Object;
.source "SafeKeyGenerator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/nj$a;
    }
.end annotation


# instance fields
.field private final aCr:Ldef/ru;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/ru<",
            "Lcom/bumptech/glide/load/d;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final aCs:Landroid/support/v4/util/Pools$Pool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/support/v4/util/Pools$Pool<",
            "Ldef/nj$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Ldef/ru;

    const-wide/16 v1, 0x3e8

    invoke-direct {v0, v1, v2}, Ldef/ru;-><init>(J)V

    iput-object v0, p0, Ldef/nj;->aCr:Ldef/ru;

    .line 23
    new-instance v0, Ldef/nj$1;

    invoke-direct {v0, p0}, Ldef/nj$1;-><init>(Ldef/nj;)V

    const/16 v1, 0xa

    invoke-static {v1, v0}, Ldef/sb;->b(ILdef/sb$a;)Landroid/support/v4/util/Pools$Pool;

    move-result-object v0

    iput-object v0, p0, Ldef/nj;->aCs:Landroid/support/v4/util/Pools$Pool;

    return-void
.end method

.method private i(Lcom/bumptech/glide/load/d;)Ljava/lang/String;
    .locals 2

    .line 50
    iget-object v0, p0, Ldef/nj;->aCs:Landroid/support/v4/util/Pools$Pool;

    invoke-interface {v0}, Landroid/support/v4/util/Pools$Pool;->acquire()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/nj$a;

    .line 52
    :try_start_0
    iget-object v1, v0, Ldef/nj$a;->aCu:Ljava/security/MessageDigest;

    invoke-interface {p1, v1}, Lcom/bumptech/glide/load/d;->a(Ljava/security/MessageDigest;)V

    .line 54
    iget-object p1, v0, Ldef/nj$a;->aCu:Ljava/security/MessageDigest;

    invoke-virtual {p1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    invoke-static {p1}, Ldef/rz;->x([B)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 56
    iget-object v1, p0, Ldef/nj;->aCs:Landroid/support/v4/util/Pools$Pool;

    invoke-interface {v1, v0}, Landroid/support/v4/util/Pools$Pool;->release(Ljava/lang/Object;)Z

    return-object p1

    :catchall_0
    move-exception p1

    iget-object v1, p0, Ldef/nj;->aCs:Landroid/support/v4/util/Pools$Pool;

    invoke-interface {v1, v0}, Landroid/support/v4/util/Pools$Pool;->release(Ljava/lang/Object;)Z

    throw p1
.end method


# virtual methods
.method public h(Lcom/bumptech/glide/load/d;)Ljava/lang/String;
    .locals 3

    .line 37
    iget-object v0, p0, Ldef/nj;->aCr:Ldef/ru;

    monitor-enter v0

    .line 38
    :try_start_0
    iget-object v1, p0, Ldef/nj;->aCr:Ldef/ru;

    invoke-virtual {v1, p1}, Ldef/ru;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 39
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_0

    .line 41
    invoke-direct {p0, p1}, Ldef/nj;->i(Lcom/bumptech/glide/load/d;)Ljava/lang/String;

    move-result-object v1

    .line 43
    :cond_0
    iget-object v2, p0, Ldef/nj;->aCr:Ldef/ru;

    monitor-enter v2

    .line 44
    :try_start_1
    iget-object v0, p0, Ldef/nj;->aCr:Ldef/ru;

    invoke-virtual {v0, p1, v1}, Ldef/ru;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    monitor-exit v2

    return-object v1

    :catchall_0
    move-exception p1

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :catchall_1
    move-exception p1

    .line 39
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1
.end method

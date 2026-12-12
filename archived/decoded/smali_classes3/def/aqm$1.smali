.class final Ldef/aqm$1;
.super Ljava/lang/Object;
.source "DiskLruCache.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/aqm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field private synthetic bCY:Ldef/aqm;


# direct methods
.method constructor <init>(Ldef/aqm;)V
    .locals 0

    iput-object p1, p0, Ldef/aqm$1;->bCY:Ldef/aqm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a()Ljava/lang/Void;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    iget-object v0, p0, Ldef/aqm$1;->bCY:Ldef/aqm;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Ldef/aqm$1;->bCY:Ldef/aqm;

    invoke-static {v1}, Ldef/aqm;->a(Ldef/aqm;)Ljava/io/Writer;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    monitor-exit v0

    return-object v2

    :cond_0
    iget-object v1, p0, Ldef/aqm$1;->bCY:Ldef/aqm;

    invoke-static {v1}, Ldef/aqm;->b(Ldef/aqm;)V

    iget-object v1, p0, Ldef/aqm$1;->bCY:Ldef/aqm;

    invoke-static {v1}, Ldef/aqm;->c(Ldef/aqm;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Ldef/aqm$1;->bCY:Ldef/aqm;

    invoke-static {v1}, Ldef/aqm;->d(Ldef/aqm;)V

    iget-object v1, p0, Ldef/aqm$1;->bCY:Ldef/aqm;

    const/4 v3, 0x0

    invoke-static {v1, v3}, Ldef/aqm;->a(Ldef/aqm;I)I

    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public final synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-direct {p0}, Ldef/aqm$1;->a()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

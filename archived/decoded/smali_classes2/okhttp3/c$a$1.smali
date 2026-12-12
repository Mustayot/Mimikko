.class Lokhttp3/c$a$1;
.super Ldef/cdk;
.source "Cache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lokhttp3/c$a;-><init>(Lokhttp3/c;Lokhttp3/internal/cache/DiskLruCache$Editor;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dTk:Lokhttp3/c;

.field final synthetic dTl:Lokhttp3/internal/cache/DiskLruCache$Editor;

.field final synthetic dTm:Lokhttp3/c$a;


# direct methods
.method constructor <init>(Lokhttp3/c$a;Ldef/cea;Lokhttp3/c;Lokhttp3/internal/cache/DiskLruCache$Editor;)V
    .locals 0

    .line 439
    iput-object p1, p0, Lokhttp3/c$a$1;->dTm:Lokhttp3/c$a;

    iput-object p3, p0, Lokhttp3/c$a$1;->dTk:Lokhttp3/c;

    iput-object p4, p0, Lokhttp3/c$a$1;->dTl:Lokhttp3/internal/cache/DiskLruCache$Editor;

    invoke-direct {p0, p2}, Ldef/cdk;-><init>(Ldef/cea;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 441
    iget-object v0, p0, Lokhttp3/c$a$1;->dTm:Lokhttp3/c$a;

    iget-object v0, v0, Lokhttp3/c$a;->dTe:Lokhttp3/c;

    monitor-enter v0

    .line 442
    :try_start_0
    iget-object v1, p0, Lokhttp3/c$a$1;->dTm:Lokhttp3/c$a;

    iget-boolean v1, v1, Lokhttp3/c$a;->done:Z

    if-eqz v1, :cond_0

    .line 443
    monitor-exit v0

    return-void

    .line 445
    :cond_0
    iget-object v1, p0, Lokhttp3/c$a$1;->dTm:Lokhttp3/c$a;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lokhttp3/c$a;->done:Z

    .line 446
    iget-object v1, p0, Lokhttp3/c$a$1;->dTm:Lokhttp3/c$a;

    iget-object v1, v1, Lokhttp3/c$a;->dTe:Lokhttp3/c;

    iget v3, v1, Lokhttp3/c;->dTa:I

    add-int/2addr v3, v2

    iput v3, v1, Lokhttp3/c;->dTa:I

    .line 447
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 448
    invoke-super {p0}, Ldef/cdk;->close()V

    .line 449
    iget-object v0, p0, Lokhttp3/c$a$1;->dTl:Lokhttp3/internal/cache/DiskLruCache$Editor;

    invoke-virtual {v0}, Lokhttp3/internal/cache/DiskLruCache$Editor;->commit()V

    return-void

    :catchall_0
    move-exception v1

    .line 447
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

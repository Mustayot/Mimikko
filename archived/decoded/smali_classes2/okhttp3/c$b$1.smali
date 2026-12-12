.class Lokhttp3/c$b$1;
.super Ldef/cdl;
.source "Cache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lokhttp3/c$b;-><init>(Lokhttp3/internal/cache/DiskLruCache$Snapshot;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dTq:Lokhttp3/internal/cache/DiskLruCache$Snapshot;

.field final synthetic dTr:Lokhttp3/c$b;


# direct methods
.method constructor <init>(Lokhttp3/c$b;Ldef/ceb;Lokhttp3/internal/cache/DiskLruCache$Snapshot;)V
    .locals 0

    .line 746
    iput-object p1, p0, Lokhttp3/c$b$1;->dTr:Lokhttp3/c$b;

    iput-object p3, p0, Lokhttp3/c$b$1;->dTq:Lokhttp3/internal/cache/DiskLruCache$Snapshot;

    invoke-direct {p0, p2}, Ldef/cdl;-><init>(Ldef/ceb;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 748
    iget-object v0, p0, Lokhttp3/c$b$1;->dTq:Lokhttp3/internal/cache/DiskLruCache$Snapshot;

    invoke-virtual {v0}, Lokhttp3/internal/cache/DiskLruCache$Snapshot;->close()V

    .line 749
    invoke-super {p0}, Ldef/cdl;->close()V

    return-void
.end method

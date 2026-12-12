.class Lokhttp3/c$1;
.super Ljava/lang/Object;
.source "Cache.java"

# interfaces
.implements Lokhttp3/internal/cache/InternalCache;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lokhttp3/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dTe:Lokhttp3/c;


# direct methods
.method constructor <init>(Lokhttp3/c;)V
    .locals 0

    .line 143
    iput-object p1, p0, Lokhttp3/c$1;->dTe:Lokhttp3/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(Lokhttp3/ab;)Lokhttp3/ad;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 145
    iget-object v0, p0, Lokhttp3/c$1;->dTe:Lokhttp3/c;

    invoke-virtual {v0, p1}, Lokhttp3/c;->get(Lokhttp3/ab;)Lokhttp3/ad;

    move-result-object p1

    return-object p1
.end method

.method public put(Lokhttp3/ad;)Lokhttp3/internal/cache/CacheRequest;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 149
    iget-object v0, p0, Lokhttp3/c$1;->dTe:Lokhttp3/c;

    invoke-virtual {v0, p1}, Lokhttp3/c;->put(Lokhttp3/ad;)Lokhttp3/internal/cache/CacheRequest;

    move-result-object p1

    return-object p1
.end method

.method public remove(Lokhttp3/ab;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 153
    iget-object v0, p0, Lokhttp3/c$1;->dTe:Lokhttp3/c;

    invoke-virtual {v0, p1}, Lokhttp3/c;->remove(Lokhttp3/ab;)V

    return-void
.end method

.method public trackConditionalCacheHit()V
    .locals 1

    .line 161
    iget-object v0, p0, Lokhttp3/c$1;->dTe:Lokhttp3/c;

    invoke-virtual {v0}, Lokhttp3/c;->trackConditionalCacheHit()V

    return-void
.end method

.method public trackResponse(Lokhttp3/internal/cache/CacheStrategy;)V
    .locals 1

    .line 165
    iget-object v0, p0, Lokhttp3/c$1;->dTe:Lokhttp3/c;

    invoke-virtual {v0, p1}, Lokhttp3/c;->trackResponse(Lokhttp3/internal/cache/CacheStrategy;)V

    return-void
.end method

.method public update(Lokhttp3/ad;Lokhttp3/ad;)V
    .locals 1

    .line 157
    iget-object v0, p0, Lokhttp3/c$1;->dTe:Lokhttp3/c;

    invoke-virtual {v0, p1, p2}, Lokhttp3/c;->update(Lokhttp3/ad;Lokhttp3/ad;)V

    return-void
.end method

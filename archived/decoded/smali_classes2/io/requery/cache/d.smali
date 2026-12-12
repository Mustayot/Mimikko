.class public Lio/requery/cache/d;
.super Ljava/lang/Object;
.source "SerializableEntityCache.java"

# interfaces
.implements Lio/requery/f;


# instance fields
.field private final dEj:Ljavax/cache/CacheManager;

.field private final dEl:Lio/requery/util/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/util/b<",
            "Ljavax/cache/Cache<",
            "**>;>;"
        }
    .end annotation
.end field

.field private final dEm:Ljavax/cache/configuration/Factory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/cache/configuration/Factory<",
            "Ljavax/cache/expiry/ExpiryPolicy;",
            ">;"
        }
    .end annotation
.end field

.field private final model:Lio/requery/meta/f;


# direct methods
.method public constructor <init>(Lio/requery/meta/f;Ljavax/cache/CacheManager;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p2, :cond_0

    .line 53
    iput-object p1, p0, Lio/requery/cache/d;->model:Lio/requery/meta/f;

    .line 54
    iput-object p2, p0, Lio/requery/cache/d;->dEj:Ljavax/cache/CacheManager;

    .line 55
    invoke-static {}, Ljavax/cache/expiry/EternalExpiryPolicy;->factoryOf()Ljavax/cache/configuration/Factory;

    move-result-object p1

    iput-object p1, p0, Lio/requery/cache/d;->dEm:Ljavax/cache/configuration/Factory;

    .line 56
    new-instance p1, Lio/requery/util/b;

    invoke-direct {p1}, Lio/requery/util/b;-><init>()V

    iput-object p1, p0, Lio/requery/cache/d;->dEl:Lio/requery/util/b;

    return-void

    .line 51
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method private al(Ljava/lang/Class;)Ljavax/cache/Cache;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Ljavax/cache/Cache<",
            "TK;",
            "Lio/requery/cache/SerializedEntity<",
            "TT;>;>;"
        }
    .end annotation

    .line 107
    iget-object v0, p0, Lio/requery/cache/d;->model:Lio/requery/meta/f;

    invoke-interface {v0, p1}, Lio/requery/meta/f;->ap(Ljava/lang/Class;)Lio/requery/meta/r;

    move-result-object p1

    .line 108
    invoke-virtual {p0, p1}, Lio/requery/cache/d;->a(Lio/requery/meta/r;)Ljava/lang/String;

    move-result-object v0

    .line 109
    iget-object v1, p0, Lio/requery/cache/d;->dEj:Ljavax/cache/CacheManager;

    invoke-interface {v1, v0}, Ljavax/cache/CacheManager;->getCache(Ljava/lang/String;)Ljavax/cache/Cache;

    move-result-object v1

    if-nez v1, :cond_1

    .line 113
    :try_start_0
    invoke-virtual {p0, v0, p1}, Lio/requery/cache/d;->a(Ljava/lang/String;Lio/requery/meta/r;)Ljavax/cache/Cache;

    move-result-object v1
    :try_end_0
    .catch Ljavax/cache/CacheException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 115
    iget-object v1, p0, Lio/requery/cache/d;->dEj:Ljavax/cache/CacheManager;

    invoke-interface {v1, v0}, Ljavax/cache/CacheManager;->getCache(Ljava/lang/String;)Ljavax/cache/Cache;

    move-result-object v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 117
    :cond_0
    throw p1

    :cond_1
    :goto_0
    return-object v1
.end method

.method private am(Ljava/lang/Class;)Ljavax/cache/Cache;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljavax/cache/Cache;"
        }
    .end annotation

    .line 126
    iget-object v0, p0, Lio/requery/cache/d;->dEl:Lio/requery/util/b;

    monitor-enter v0

    .line 127
    :try_start_0
    iget-object v1, p0, Lio/requery/cache/d;->dEl:Lio/requery/util/b;

    invoke-virtual {v1, p1}, Lio/requery/util/b;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljavax/cache/Cache;

    if-nez v1, :cond_0

    .line 129
    iget-object v1, p0, Lio/requery/cache/d;->model:Lio/requery/meta/f;

    invoke-interface {v1, p1}, Lio/requery/meta/f;->ap(Ljava/lang/Class;)Lio/requery/meta/r;

    move-result-object p1

    .line 130
    invoke-virtual {p0, p1}, Lio/requery/cache/d;->a(Lio/requery/meta/r;)Ljava/lang/String;

    move-result-object v1

    .line 131
    invoke-direct {p0, p1}, Lio/requery/cache/d;->b(Lio/requery/meta/r;)Ljava/lang/Class;

    move-result-object p1

    .line 132
    iget-object v2, p0, Lio/requery/cache/d;->dEj:Ljavax/cache/CacheManager;

    const-class v3, Lio/requery/cache/SerializedEntity;

    invoke-interface {v2, v1, p1, v3}, Ljavax/cache/CacheManager;->getCache(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)Ljavax/cache/Cache;

    move-result-object v1

    .line 134
    :cond_0
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private b(Lio/requery/meta/r;)Ljava/lang/Class;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/meta/r<",
            "TT;>;)",
            "Ljava/lang/Class;"
        }
    .end annotation

    .line 68
    invoke-interface {p1}, Lio/requery/meta/r;->aHe()Ljava/util/Set;

    move-result-object p1

    .line 70
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 72
    const-class p1, Ljava/lang/Integer;

    return-object p1

    .line 74
    :cond_0
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    .line 75
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/meta/a;

    .line 76
    invoke-interface {p1}, Lio/requery/meta/a;->aGO()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 77
    invoke-interface {p1}, Lio/requery/meta/a;->aGL()Ldef/btu;

    move-result-object p1

    invoke-interface {p1}, Ldef/btu;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/meta/a;

    .line 79
    :cond_1
    invoke-interface {p1}, Lio/requery/meta/a;->aGr()Ljava/lang/Class;

    move-result-object p1

    .line 80
    invoke-virtual {p1}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 81
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne p1, v0, :cond_2

    .line 82
    const-class p1, Ljava/lang/Integer;

    goto :goto_0

    .line 83
    :cond_2
    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne p1, v0, :cond_4

    .line 84
    const-class p1, Ljava/lang/Long;

    goto :goto_0

    .line 88
    :cond_3
    const-class p1, Lio/requery/proxy/f;

    :cond_4
    :goto_0
    return-object p1
.end method


# virtual methods
.method protected a(Lio/requery/meta/r;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/r<",
            "*>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 60
    invoke-interface {p1}, Lio/requery/meta/r;->getName()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected a(Ljava/lang/String;Lio/requery/meta/r;)Ljavax/cache/Cache;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Lio/requery/meta/r<",
            "TT;>;)",
            "Ljavax/cache/Cache<",
            "TK;",
            "Lio/requery/cache/SerializedEntity<",
            "TT;>;>;"
        }
    .end annotation

    .line 94
    invoke-direct {p0, p2}, Lio/requery/cache/d;->b(Lio/requery/meta/r;)Ljava/lang/Class;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 98
    new-instance v0, Ljavax/cache/configuration/MutableConfiguration;

    invoke-direct {v0}, Ljavax/cache/configuration/MutableConfiguration;-><init>()V

    .line 101
    const-class v1, Lio/requery/cache/SerializedEntity;

    invoke-virtual {v0, p2, v1}, Ljavax/cache/configuration/MutableConfiguration;->setTypes(Ljava/lang/Class;Ljava/lang/Class;)Ljavax/cache/configuration/MutableConfiguration;

    .line 102
    invoke-virtual {p0, v0}, Lio/requery/cache/d;->a(Ljavax/cache/configuration/MutableConfiguration;)V

    .line 103
    iget-object p2, p0, Lio/requery/cache/d;->dEj:Ljavax/cache/CacheManager;

    invoke-interface {p2, p1, v0}, Ljavax/cache/CacheManager;->createCache(Ljava/lang/String;Ljavax/cache/configuration/Configuration;)Ljavax/cache/Cache;

    move-result-object p1

    return-object p1

    .line 96
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method

.method public a(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Ljava/lang/Object;",
            "TT;)V"
        }
    .end annotation

    .line 156
    iget-object v0, p0, Lio/requery/cache/d;->dEl:Lio/requery/util/b;

    monitor-enter v0

    .line 157
    :try_start_0
    invoke-direct {p0, p1}, Lio/requery/cache/d;->am(Ljava/lang/Class;)Ljavax/cache/Cache;

    move-result-object v1

    if-nez v1, :cond_0

    .line 159
    invoke-direct {p0, p1}, Lio/requery/cache/d;->al(Ljava/lang/Class;)Ljavax/cache/Cache;

    move-result-object v1

    .line 161
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 162
    new-instance v0, Lio/requery/cache/SerializedEntity;

    invoke-direct {v0, p1, p3}, Lio/requery/cache/SerializedEntity;-><init>(Ljava/lang/Class;Ljava/lang/Object;)V

    invoke-interface {v1, p2, v0}, Ljavax/cache/Cache;->put(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :catchall_0
    move-exception p1

    .line 161
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method protected a(Ljavax/cache/configuration/MutableConfiguration;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljavax/cache/configuration/MutableConfiguration<",
            "TK;TV;>;)V"
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lio/requery/cache/d;->dEm:Ljavax/cache/configuration/Factory;

    invoke-virtual {p1, v0}, Ljavax/cache/configuration/MutableConfiguration;->setExpiryPolicyFactory(Ljavax/cache/configuration/Factory;)Ljavax/cache/configuration/MutableConfiguration;

    return-void
.end method

.method public ag(Ljava/lang/Class;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 173
    invoke-direct {p0, p1}, Lio/requery/cache/d;->am(Ljava/lang/Class;)Ljavax/cache/Cache;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 175
    invoke-interface {v0}, Ljavax/cache/Cache;->clear()V

    .line 176
    iget-object v1, p0, Lio/requery/cache/d;->model:Lio/requery/meta/f;

    invoke-interface {v1, p1}, Lio/requery/meta/f;->ap(Ljava/lang/Class;)Lio/requery/meta/r;

    move-result-object v1

    invoke-virtual {p0, v1}, Lio/requery/cache/d;->a(Lio/requery/meta/r;)Ljava/lang/String;

    move-result-object v1

    .line 177
    iget-object v2, p0, Lio/requery/cache/d;->dEj:Ljavax/cache/CacheManager;

    invoke-interface {v2, v1}, Ljavax/cache/CacheManager;->destroyCache(Ljava/lang/String;)V

    .line 178
    iget-object v1, p0, Lio/requery/cache/d;->dEl:Lio/requery/util/b;

    monitor-enter v1

    .line 179
    :try_start_0
    iget-object v2, p0, Lio/requery/cache/d;->dEl:Lio/requery/util/b;

    invoke-virtual {v2, p1}, Lio/requery/util/b;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 180
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 181
    invoke-interface {v0}, Ljavax/cache/Cache;->close()V

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 180
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :cond_0
    :goto_0
    return-void
.end method

.method public clear()V
    .locals 3

    .line 195
    iget-object v0, p0, Lio/requery/cache/d;->dEl:Lio/requery/util/b;

    monitor-enter v0

    .line 196
    :try_start_0
    iget-object v1, p0, Lio/requery/cache/d;->dEl:Lio/requery/util/b;

    invoke-virtual {v1}, Lio/requery/util/b;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 197
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Class;

    invoke-virtual {p0, v2}, Lio/requery/cache/d;->ag(Ljava/lang/Class;)V

    goto :goto_0

    .line 199
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public e(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Ljava/lang/Object;",
            ")TT;"
        }
    .end annotation

    .line 140
    invoke-direct {p0, p1}, Lio/requery/cache/d;->am(Ljava/lang/Class;)Ljavax/cache/Cache;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 141
    invoke-interface {v0}, Ljavax/cache/Cache;->isClosed()Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v0, v1

    :cond_0
    if-eqz v0, :cond_1

    .line 145
    invoke-interface {v0, p2}, Ljavax/cache/Cache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/requery/cache/SerializedEntity;

    if-eqz p2, :cond_1

    .line 147
    invoke-virtual {p2}, Lio/requery/cache/SerializedEntity;->getEntity()Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_1
    return-object v1
.end method

.method public f(Ljava/lang/Class;Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            ")Z"
        }
    .end annotation

    .line 167
    invoke-direct {p0, p1}, Lio/requery/cache/d;->am(Ljava/lang/Class;)Ljavax/cache/Cache;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 168
    invoke-interface {p1}, Ljavax/cache/Cache;->isClosed()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p1, p2}, Ljavax/cache/Cache;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public g(Ljava/lang/Class;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 187
    invoke-direct {p0, p1}, Lio/requery/cache/d;->am(Ljava/lang/Class;)Ljavax/cache/Cache;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 188
    invoke-interface {p1}, Ljavax/cache/Cache;->isClosed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 189
    invoke-interface {p1, p2}, Ljavax/cache/Cache;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

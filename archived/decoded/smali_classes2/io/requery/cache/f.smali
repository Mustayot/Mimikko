.class public Lio/requery/cache/f;
.super Ljava/lang/Object;
.source "WeakEntityCache.java"

# interfaces
.implements Lio/requery/f;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/requery/cache/f$b;,
        Lio/requery/cache/f$a;
    }
.end annotation


# instance fields
.field private final dEo:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Lio/requery/cache/f$b<",
            "*>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/requery/cache/f;->dEo:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 4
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

    .line 98
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    iget-object v0, p0, Lio/requery/cache/f;->dEo:Ljava/util/Map;

    monitor-enter v0

    .line 101
    :try_start_0
    iget-object v1, p0, Lio/requery/cache/f;->dEo:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/cache/f$b;

    if-nez v1, :cond_0

    .line 103
    iget-object v1, p0, Lio/requery/cache/f;->dEo:Ljava/util/Map;

    new-instance v2, Lio/requery/cache/f$b;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lio/requery/cache/f$b;-><init>(Lio/requery/cache/f$1;)V

    invoke-interface {v1, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v1, v2

    .line 105
    :cond_0
    invoke-virtual {v1, p2, p3}, Lio/requery/cache/f$b;->putValue(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 106
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public ag(Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 129
    iget-object v0, p0, Lio/requery/cache/f;->dEo:Ljava/util/Map;

    monitor-enter v0

    .line 130
    :try_start_0
    iget-object v1, p0, Lio/requery/cache/f;->dEo:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/cache/f$b;

    if-eqz p1, :cond_0

    .line 132
    invoke-virtual {p1}, Lio/requery/cache/f$b;->clear()V

    .line 134
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public clear()V
    .locals 2

    .line 139
    iget-object v0, p0, Lio/requery/cache/f;->dEo:Ljava/util/Map;

    monitor-enter v0

    .line 140
    :try_start_0
    iget-object v1, p0, Lio/requery/cache/f;->dEo:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 141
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
    .locals 2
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

    .line 86
    iget-object v0, p0, Lio/requery/cache/f;->dEo:Ljava/util/Map;

    monitor-enter v0

    .line 87
    :try_start_0
    iget-object v1, p0, Lio/requery/cache/f;->dEo:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/cache/f$b;

    if-nez v1, :cond_0

    const/4 p1, 0x0

    .line 89
    monitor-exit v0

    return-object p1

    .line 91
    :cond_0
    invoke-virtual {v1, p2}, Lio/requery/cache/f$b;->getValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 92
    invoke-virtual {p1, p2}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p1

    .line 93
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public f(Ljava/lang/Class;Ljava/lang/Object;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            ")Z"
        }
    .end annotation

    .line 111
    iget-object v0, p0, Lio/requery/cache/f;->dEo:Ljava/util/Map;

    monitor-enter v0

    .line 112
    :try_start_0
    iget-object v1, p0, Lio/requery/cache/f;->dEo:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/cache/f$b;

    if-eqz p1, :cond_0

    .line 113
    invoke-virtual {p1, p2}, Lio/requery/cache/f$b;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    monitor-exit v0

    return p1

    :catchall_0
    move-exception p1

    .line 114
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public g(Ljava/lang/Class;Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 119
    iget-object v0, p0, Lio/requery/cache/f;->dEo:Ljava/util/Map;

    monitor-enter v0

    .line 120
    :try_start_0
    iget-object v1, p0, Lio/requery/cache/f;->dEo:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/cache/f$b;

    if-eqz p1, :cond_0

    .line 122
    invoke-virtual {p1, p2}, Lio/requery/cache/f$b;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.class public abstract Lio/requery/query/d;
.super Ljava/lang/Object;
.source "BaseResult.java"

# interfaces
.implements Lio/requery/query/aj;
.implements Lio/requery/util/c;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/query/aj<",
        "TE;>;",
        "Lio/requery/util/c<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private final dFM:Ljava/lang/Integer;

.field private final dFN:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lio/requery/util/d<",
            "TE;>;>;"
        }
    .end annotation
.end field

.field private final dFO:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method protected constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 55
    invoke-direct {p0, v0}, Lio/requery/query/d;-><init>(Ljava/lang/Integer;)V

    return-void
.end method

.method protected constructor <init>(Ljava/lang/Integer;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Lio/requery/query/d;->dFM:Ljava/lang/Integer;

    .line 60
    new-instance p1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object p1, p0, Lio/requery/query/d;->dFN:Ljava/util/Queue;

    .line 61
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object p1, p0, Lio/requery/query/d;->dFO:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method


# virtual methods
.method public a(Lio/requery/query/l;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/query/l<",
            "TK;>;)",
            "Ljava/util/Map<",
            "TK;TE;>;"
        }
    .end annotation

    .line 151
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {p0, p1, v0}, Lio/requery/query/d;->a(Lio/requery/query/l;Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method

.method public a(Lio/requery/query/l;Ljava/util/Map;)Ljava/util/Map;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/query/l<",
            "TK;>;",
            "Ljava/util/Map<",
            "TK;TE;>;)",
            "Ljava/util/Map<",
            "TK;TE;>;"
        }
    .end annotation

    .line 157
    invoke-virtual {p0}, Lio/requery/query/d;->aHJ()Lio/requery/util/d;

    move-result-object v0

    :goto_0
    const/4 v1, 0x0

    .line 158
    :try_start_0
    invoke-interface {v0}, Lio/requery/util/d;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 159
    invoke-interface {v0}, Lio/requery/util/d;->next()Ljava/lang/Object;

    move-result-object v2

    .line 161
    instance-of v3, p1, Lio/requery/meta/a;

    if-eqz v3, :cond_0

    .line 162
    move-object v3, p1

    check-cast v3, Lio/requery/meta/a;

    .line 163
    invoke-interface {v3}, Lio/requery/meta/a;->aGw()Lio/requery/meta/r;

    move-result-object v3

    goto :goto_1

    :cond_0
    move-object v3, v1

    :goto_1
    if-eqz v3, :cond_1

    .line 166
    invoke-interface {v3}, Lio/requery/meta/r;->aHj()Ldef/bts;

    move-result-object v3

    invoke-interface {v3, v2}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/requery/proxy/i;

    .line 167
    move-object v4, p1

    check-cast v4, Lio/requery/meta/a;

    invoke-virtual {v3, v4}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p2, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 168
    :cond_1
    instance-of v3, v2, Lio/requery/query/au;

    if-eqz v3, :cond_2

    .line 169
    move-object v3, v2

    check-cast v3, Lio/requery/query/au;

    invoke-interface {v3, p1}, Lio/requery/query/au;->get(Lio/requery/query/l;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p2, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 171
    :cond_2
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    if-eqz v0, :cond_4

    .line 174
    invoke-interface {v0}, Lio/requery/util/d;->close()V

    :cond_4
    return-object p2

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    move-object v1, p1

    .line 157
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_2
    if-eqz v0, :cond_6

    if-eqz v1, :cond_5

    .line 174
    :try_start_2
    invoke-interface {v0}, Lio/requery/util/d;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_3

    :catch_1
    move-exception p2

    invoke-virtual {v1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_3

    :cond_5
    invoke-interface {v0}, Lio/requery/util/d;->close()V

    :cond_6
    :goto_3
    throw p1
.end method

.method public a(Ldef/btr;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/btr<",
            "-TE;>;)V"
        }
    .end annotation

    .line 142
    invoke-virtual {p0}, Lio/requery/query/d;->aHJ()Lio/requery/util/d;

    move-result-object v0

    :goto_0
    const/4 v1, 0x0

    .line 143
    :try_start_0
    invoke-interface {v0}, Lio/requery/util/d;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 144
    invoke-interface {v0}, Lio/requery/util/d;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p1, v2}, Ldef/btr;->accept(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    if-eqz v0, :cond_1

    .line 146
    invoke-interface {v0}, Lio/requery/util/d;->close()V

    :cond_1
    return-void

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    move-object v1, p1

    .line 142
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_1
    if-eqz v0, :cond_3

    if-eqz v1, :cond_2

    .line 146
    :try_start_2
    invoke-interface {v0}, Lio/requery/util/d;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_2
    invoke-interface {v0}, Lio/requery/util/d;->close()V

    :cond_3
    :goto_2
    throw p1
.end method

.method public aHI()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 112
    invoke-virtual {p0, v0}, Lio/requery/query/d;->bR(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public aHJ()Lio/requery/util/d;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/util/d<",
            "TE;>;"
        }
    .end annotation

    .line 118
    iget-object v0, p0, Lio/requery/query/d;->dFO:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    const v1, 0x7fffffff

    .line 121
    invoke-virtual {p0, v0, v1}, Lio/requery/query/d;->cl(II)Lio/requery/util/d;

    move-result-object v0

    .line 122
    iget-object v1, p0, Lio/requery/query/d;->dFN:Ljava/util/Queue;

    invoke-interface {v1, v0}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 119
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public bR(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)TE;"
        }
    .end annotation

    .line 92
    invoke-virtual {p0}, Lio/requery/query/d;->aHJ()Lio/requery/util/d;

    move-result-object v0

    const/4 v1, 0x0

    .line 93
    :try_start_0
    invoke-interface {v0}, Lio/requery/util/d;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 94
    invoke-interface {v0}, Lio/requery/util/d;->next()Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 96
    invoke-interface {v0}, Lio/requery/util/d;->close()V

    :cond_0
    return-object p1

    :cond_1
    if-eqz v0, :cond_2

    invoke-interface {v0}, Lio/requery/util/d;->close()V

    :cond_2
    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    move-object v1, p1

    .line 92
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    if-eqz v0, :cond_4

    if-eqz v1, :cond_3

    .line 96
    :try_start_2
    invoke-interface {v0}, Lio/requery/util/d;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_3
    invoke-interface {v0}, Lio/requery/util/d;->close()V

    :cond_4
    :goto_1
    throw p1
.end method

.method public abstract cl(II)Lio/requery/util/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Lio/requery/util/d<",
            "TE;>;"
        }
    .end annotation
.end method

.method public close()V
    .locals 3

    .line 180
    iget-object v0, p0, Lio/requery/query/d;->dFO:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 181
    iget-object v0, p0, Lio/requery/query/d;->dFN:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/util/d;

    :goto_0
    if-eqz v0, :cond_0

    .line 183
    invoke-interface {v0}, Lio/requery/util/d;->close()V

    .line 184
    iget-object v0, p0, Lio/requery/query/d;->dFN:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/util/d;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public f(Ljava/util/Collection;)Ljava/util/Collection;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<C::",
            "Ljava/util/Collection<",
            "TE;>;>(TC;)TC;"
        }
    .end annotation

    .line 75
    invoke-virtual {p0}, Lio/requery/query/d;->aHJ()Lio/requery/util/d;

    move-result-object v0

    :goto_0
    const/4 v1, 0x0

    .line 76
    :try_start_0
    invoke-interface {v0}, Lio/requery/util/d;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 77
    invoke-interface {v0}, Lio/requery/util/d;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    if-eqz v0, :cond_1

    .line 79
    invoke-interface {v0}, Lio/requery/util/d;->close()V

    :cond_1
    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    move-object v1, p1

    .line 75
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_1
    if-eqz v0, :cond_3

    if-eqz v1, :cond_2

    .line 79
    :try_start_2
    invoke-interface {v0}, Lio/requery/util/d;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_2
    invoke-interface {v0}, Lio/requery/util/d;->close()V

    :cond_3
    :goto_2
    throw p1
.end method

.method public first()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 85
    invoke-virtual {p0}, Lio/requery/query/d;->aHJ()Lio/requery/util/d;

    move-result-object v0

    .line 86
    :try_start_0
    invoke-interface {v0}, Lio/requery/util/d;->next()Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 87
    invoke-interface {v0}, Lio/requery/util/d;->close()V

    :cond_0
    return-object v1

    :catchall_0
    move-exception v1

    const/4 v2, 0x0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 85
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v1

    :goto_0
    if-eqz v0, :cond_2

    if-eqz v2, :cond_1

    .line 87
    :try_start_2
    invoke-interface {v0}, Lio/requery/util/d;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_1
    invoke-interface {v0}, Lio/requery/util/d;->close()V

    :cond_2
    :goto_1
    throw v1
.end method

.method public g(Ldef/btu;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/btu<",
            "TE;>;)TE;"
        }
    .end annotation

    .line 102
    invoke-virtual {p0}, Lio/requery/query/d;->aHJ()Lio/requery/util/d;

    move-result-object v0

    const/4 v1, 0x0

    .line 103
    :try_start_0
    invoke-interface {v0}, Lio/requery/util/d;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 104
    invoke-interface {v0}, Lio/requery/util/d;->next()Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 106
    invoke-interface {v0}, Lio/requery/util/d;->close()V

    :cond_0
    return-object p1

    :cond_1
    if-eqz v0, :cond_2

    invoke-interface {v0}, Lio/requery/util/d;->close()V

    .line 107
    :cond_2
    invoke-interface {p1}, Ldef/btu;->get()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    move-object v1, p1

    .line 102
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    if-eqz v0, :cond_4

    if-eqz v1, :cond_3

    .line 106
    :try_start_2
    invoke-interface {v0}, Lio/requery/util/d;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_3
    invoke-interface {v0}, Lio/requery/util/d;->close()V

    :cond_4
    :goto_1
    throw p1
.end method

.method public synthetic iterator()Ljava/util/Iterator;
    .locals 1

    .line 48
    invoke-virtual {p0}, Lio/requery/query/d;->aHJ()Lio/requery/util/d;

    move-result-object v0

    return-object v0
.end method

.method public stream()Ljava/util/stream/Stream;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Stream<",
            "TE;>;"
        }
    .end annotation

    .line 128
    invoke-virtual {p0}, Lio/requery/query/d;->aHJ()Lio/requery/util/d;

    move-result-object v0

    .line 129
    iget-object v1, p0, Lio/requery/query/d;->dFM:Ljava/lang/Integer;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 130
    invoke-static {v0, v2}, Ljava/util/Spliterators;->spliteratorUnknownSize(Ljava/util/Iterator;I)Ljava/util/Spliterator;

    move-result-object v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lio/requery/query/d;->dFM:Ljava/lang/Integer;

    .line 131
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-long v3, v1

    invoke-static {v0, v3, v4, v2}, Ljava/util/Spliterators;->spliterator(Ljava/util/Iterator;JI)Ljava/util/Spliterator;

    move-result-object v1

    .line 132
    :goto_0
    invoke-static {v1, v2}, Ljava/util/stream/StreamSupport;->stream(Ljava/util/Spliterator;Z)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lio/requery/query/d$1;

    invoke-direct {v2, p0, v0}, Lio/requery/query/d$1;-><init>(Lio/requery/query/d;Lio/requery/util/d;)V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->onClose(Ljava/lang/Runnable;)Ljava/util/stream/BaseStream;

    move-result-object v0

    check-cast v0, Ljava/util/stream/Stream;

    return-object v0
.end method

.method public ve()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TE;>;"
        }
    .end annotation

    .line 68
    iget-object v0, p0, Lio/requery/query/d;->dFM:Ljava/lang/Integer;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lio/requery/query/d;->dFM:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 69
    :goto_0
    invoke-virtual {p0, v0}, Lio/requery/query/d;->f(Ljava/util/Collection;)Ljava/util/Collection;

    .line 70
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

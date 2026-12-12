.class public Lio/requery/query/aa;
.super Ljava/lang/Object;
.source "ModifiableResult.java"

# interfaces
.implements Lio/requery/query/ab;
.implements Lio/requery/util/j;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/query/ab<",
        "TE;>;",
        "Lio/requery/util/j<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private final dDf:Lio/requery/query/aj;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/query/aj<",
            "TE;>;"
        }
    .end annotation
.end field

.field private final dGa:Lio/requery/proxy/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/proxy/c<",
            "*TE;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lio/requery/query/aj;Lio/requery/proxy/c;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/aj<",
            "TE;>;",
            "Lio/requery/proxy/c<",
            "*TE;>;)V"
        }
    .end annotation

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lio/requery/query/aa;->dDf:Lio/requery/query/aj;

    .line 46
    iput-object p2, p0, Lio/requery/query/aa;->dGa:Lio/requery/proxy/c;

    return-void
.end method

.method static synthetic a(Lio/requery/query/aa;)Lio/requery/proxy/c;
    .locals 0

    .line 39
    iget-object p0, p0, Lio/requery/query/aa;->dGa:Lio/requery/proxy/c;

    return-object p0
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

    .line 170
    iget-object v0, p0, Lio/requery/query/aa;->dDf:Lio/requery/query/aj;

    if-nez v0, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object p1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/requery/query/aa;->dDf:Lio/requery/query/aj;

    invoke-interface {v0, p1}, Lio/requery/query/aj;->a(Lio/requery/query/l;)Ljava/util/Map;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public a(Lio/requery/query/l;Ljava/util/Map;)Ljava/util/Map;
    .locals 1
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

    .line 175
    iget-object v0, p0, Lio/requery/query/aa;->dDf:Lio/requery/query/aj;

    if-eqz v0, :cond_0

    .line 176
    iget-object v0, p0, Lio/requery/query/aa;->dDf:Lio/requery/query/aj;

    invoke-interface {v0, p1, p2}, Lio/requery/query/aj;->a(Lio/requery/query/l;Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :cond_0
    return-object p2
.end method

.method public a(Ldef/btr;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/btr<",
            "-TE;>;)V"
        }
    .end annotation

    .line 157
    iget-object v0, p0, Lio/requery/query/aa;->dDf:Lio/requery/query/aj;

    if-eqz v0, :cond_0

    .line 158
    iget-object v0, p0, Lio/requery/query/aa;->dDf:Lio/requery/query/aj;

    invoke-interface {v0, p1}, Lio/requery/query/aj;->a(Ldef/btr;)V

    :cond_0
    return-void
.end method

.method public aHI()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 144
    invoke-virtual {p0, v0}, Lio/requery/query/aa;->bR(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public aHJ()Lio/requery/util/d;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/util/d<",
            "TE;>;"
        }
    .end annotation

    .line 68
    iget-object v0, p0, Lio/requery/query/aa;->dDf:Lio/requery/query/aj;

    if-nez v0, :cond_0

    .line 69
    invoke-static {}, Ljava/util/Collections;->emptyIterator()Ljava/util/Iterator;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/requery/query/aa;->dDf:Lio/requery/query/aj;

    invoke-interface {v0}, Lio/requery/query/aj;->aHJ()Lio/requery/util/d;

    move-result-object v0

    .line 70
    :goto_0
    iget-object v1, p0, Lio/requery/query/aa;->dGa:Lio/requery/proxy/c;

    invoke-virtual {v1}, Lio/requery/proxy/c;->aHp()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 71
    new-instance v2, Lio/requery/util/f;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/util/Iterator;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v4, 0x1

    aput-object v1, v3, v4

    invoke-direct {v2, v3}, Lio/requery/util/f;-><init>([Ljava/util/Iterator;)V

    .line 72
    new-instance v1, Lio/requery/util/g;

    new-instance v3, Lio/requery/query/aa$1;

    invoke-direct {v3, p0}, Lio/requery/query/aa$1;-><init>(Lio/requery/query/aa;)V

    invoke-direct {v1, v2, v3}, Lio/requery/util/g;-><init>(Ljava/util/Iterator;Ldef/btt;)V

    .line 78
    new-instance v2, Lio/requery/query/aa$2;

    invoke-direct {v2, p0, v0, v1}, Lio/requery/query/aa$2;-><init>(Lio/requery/query/aa;Ljava/util/Iterator;Ljava/util/Iterator;)V

    return-object v2
.end method

.method public aIm()Lio/requery/util/e;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/util/e<",
            "TE;>;"
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lio/requery/query/aa;->dGa:Lio/requery/proxy/c;

    return-object v0
.end method

.method public add(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lio/requery/query/aa;->dGa:Lio/requery/proxy/c;

    invoke-virtual {v0, p1}, Lio/requery/proxy/c;->bP(Ljava/lang/Object;)V

    return-void
.end method

.method public bR(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)TE;"
        }
    .end annotation

    .line 139
    iget-object v0, p0, Lio/requery/query/aa;->dDf:Lio/requery/query/aj;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/requery/query/aa;->dDf:Lio/requery/query/aj;

    invoke-interface {v0, p1}, Lio/requery/query/aj;->bR(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public cl(II)Lio/requery/util/d;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Lio/requery/util/d<",
            "TE;>;"
        }
    .end annotation

    .line 106
    invoke-virtual {p0}, Lio/requery/query/aa;->aHJ()Lio/requery/util/d;

    move-result-object p1

    return-object p1
.end method

.method public close()V
    .locals 1

    .line 111
    iget-object v0, p0, Lio/requery/query/aa;->dDf:Lio/requery/query/aj;

    if-eqz v0, :cond_0

    .line 112
    iget-object v0, p0, Lio/requery/query/aa;->dDf:Lio/requery/query/aj;

    invoke-interface {v0}, Lio/requery/query/aj;->close()V

    :cond_0
    return-void
.end method

.method public f(Ljava/util/Collection;)Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<C::",
            "Ljava/util/Collection<",
            "TE;>;>(TC;)TC;"
        }
    .end annotation

    .line 123
    iget-object v0, p0, Lio/requery/query/aa;->dDf:Lio/requery/query/aj;

    if-eqz v0, :cond_0

    .line 124
    iget-object v0, p0, Lio/requery/query/aa;->dDf:Lio/requery/query/aj;

    invoke-interface {v0, p1}, Lio/requery/query/aj;->f(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object p1

    return-object p1

    :cond_0
    return-object p1
.end method

.method public first()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/NoSuchElementException;
        }
    .end annotation

    .line 131
    iget-object v0, p0, Lio/requery/query/aa;->dDf:Lio/requery/query/aj;

    if-eqz v0, :cond_0

    .line 134
    iget-object v0, p0, Lio/requery/query/aa;->dDf:Lio/requery/query/aj;

    invoke-interface {v0}, Lio/requery/query/aj;->first()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 132
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public g(Ldef/btu;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/btu<",
            "TE;>;)TE;"
        }
    .end annotation

    .line 149
    iget-object v0, p0, Lio/requery/query/aa;->dDf:Lio/requery/query/aj;

    if-eqz v0, :cond_0

    .line 150
    iget-object v0, p0, Lio/requery/query/aa;->dDf:Lio/requery/query/aj;

    invoke-interface {v0, p1}, Lio/requery/query/aj;->g(Ldef/btu;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 152
    :cond_0
    invoke-interface {p1}, Ldef/btu;->get()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public synthetic iterator()Ljava/util/Iterator;
    .locals 1

    .line 39
    invoke-virtual {p0}, Lio/requery/query/aa;->aHJ()Lio/requery/util/d;

    move-result-object v0

    return-object v0
.end method

.method public remove(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 61
    iget-object v0, p0, Lio/requery/query/aa;->dGa:Lio/requery/proxy/c;

    invoke-virtual {v0, p1}, Lio/requery/proxy/c;->bQ(Ljava/lang/Object;)V

    return-void
.end method

.method public stream()Ljava/util/stream/Stream;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Stream<",
            "TE;>;"
        }
    .end annotation

    .line 164
    iget-object v0, p0, Lio/requery/query/aa;->dDf:Lio/requery/query/aj;

    if-nez v0, :cond_0

    .line 165
    invoke-static {}, Ljava/util/Spliterators;->emptySpliterator()Ljava/util/Spliterator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/stream/StreamSupport;->stream(Ljava/util/Spliterator;Z)Ljava/util/stream/Stream;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/requery/query/aa;->dDf:Lio/requery/query/aj;

    invoke-interface {v0}, Lio/requery/query/aj;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public ve()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TE;>;"
        }
    .end annotation

    .line 118
    iget-object v0, p0, Lio/requery/query/aa;->dDf:Lio/requery/query/aj;

    if-nez v0, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/requery/query/aa;->dDf:Lio/requery/query/aj;

    invoke-interface {v0}, Lio/requery/query/aj;->ve()Ljava/util/List;

    move-result-object v0

    :goto_0
    return-object v0
.end method

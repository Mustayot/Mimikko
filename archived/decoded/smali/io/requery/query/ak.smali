.class public Lio/requery/query/ak;
.super Ljava/lang/Object;
.source "ResultDelegate.java"

# interfaces
.implements Lio/requery/query/aj;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/query/aj<",
        "TE;>;"
    }
.end annotation


# instance fields
.field protected final dGi:Lio/requery/query/aj;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/query/aj<",
            "TE;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lio/requery/query/aj;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/aj<",
            "TE;>;)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lio/requery/query/ak;->dGi:Lio/requery/query/aj;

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

    .line 94
    iget-object v0, p0, Lio/requery/query/ak;->dGi:Lio/requery/query/aj;

    invoke-interface {v0, p1}, Lio/requery/query/aj;->a(Lio/requery/query/l;)Ljava/util/Map;

    move-result-object p1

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

    .line 99
    iget-object v0, p0, Lio/requery/query/ak;->dGi:Lio/requery/query/aj;

    invoke-interface {v0, p1, p2}, Lio/requery/query/aj;->a(Lio/requery/query/l;Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    return-object p1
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

    .line 84
    iget-object v0, p0, Lio/requery/query/ak;->dGi:Lio/requery/query/aj;

    invoke-interface {v0, p1}, Lio/requery/query/aj;->a(Ldef/btr;)V

    return-void
.end method

.method public aHI()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 79
    iget-object v0, p0, Lio/requery/query/ak;->dGi:Lio/requery/query/aj;

    invoke-interface {v0}, Lio/requery/query/aj;->aHI()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public aHJ()Lio/requery/util/d;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/util/d<",
            "TE;>;"
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lio/requery/query/ak;->dGi:Lio/requery/query/aj;

    invoke-interface {v0}, Lio/requery/query/aj;->aHJ()Lio/requery/util/d;

    move-result-object v0

    return-object v0
.end method

.method public bR(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)TE;"
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lio/requery/query/ak;->dGi:Lio/requery/query/aj;

    invoke-interface {v0, p1}, Lio/requery/query/aj;->bR(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public cl(II)Lio/requery/util/d;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Lio/requery/util/d<",
            "TE;>;"
        }
    .end annotation

    .line 44
    iget-object v0, p0, Lio/requery/query/ak;->dGi:Lio/requery/query/aj;

    invoke-interface {v0, p1, p2}, Lio/requery/query/aj;->cl(II)Lio/requery/util/d;

    move-result-object p1

    return-object p1
.end method

.method public close()V
    .locals 1

    .line 49
    iget-object v0, p0, Lio/requery/query/ak;->dGi:Lio/requery/query/aj;

    invoke-interface {v0}, Lio/requery/query/aj;->close()V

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

    .line 59
    iget-object v0, p0, Lio/requery/query/ak;->dGi:Lio/requery/query/aj;

    invoke-interface {v0, p1}, Lio/requery/query/aj;->f(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object p1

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

    .line 64
    iget-object v0, p0, Lio/requery/query/ak;->dGi:Lio/requery/query/aj;

    invoke-interface {v0}, Lio/requery/query/aj;->first()Ljava/lang/Object;

    move-result-object v0

    return-object v0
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

    .line 74
    iget-object v0, p0, Lio/requery/query/ak;->dGi:Lio/requery/query/aj;

    invoke-interface {v0, p1}, Lio/requery/query/aj;->g(Ldef/btu;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public synthetic iterator()Ljava/util/Iterator;
    .locals 1

    .line 29
    invoke-virtual {p0}, Lio/requery/query/ak;->aHJ()Lio/requery/util/d;

    move-result-object v0

    return-object v0
.end method

.method public stream()Ljava/util/stream/Stream;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Stream<",
            "TE;>;"
        }
    .end annotation

    .line 54
    iget-object v0, p0, Lio/requery/query/ak;->dGi:Lio/requery/query/aj;

    invoke-interface {v0}, Lio/requery/query/aj;->stream()Ljava/util/stream/Stream;

    move-result-object v0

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

    .line 89
    iget-object v0, p0, Lio/requery/query/ak;->dGi:Lio/requery/query/aj;

    invoke-interface {v0}, Lio/requery/query/aj;->ve()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

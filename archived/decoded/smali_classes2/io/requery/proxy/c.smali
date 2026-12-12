.class public Lio/requery/proxy/c;
.super Ljava/lang/Object;
.source "CollectionChanges.java"

# interfaces
.implements Lio/requery/util/e;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/util/e<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private final dFu:Lio/requery/meta/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/a<",
            "TT;*>;"
        }
    .end annotation
.end field

.field private final dFv:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "TE;>;"
        }
    .end annotation
.end field

.field private final dFw:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "TE;>;"
        }
    .end annotation
.end field

.field private final proxy:Lio/requery/proxy/i;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/proxy/i<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lio/requery/proxy/i;Lio/requery/meta/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/i<",
            "TT;>;",
            "Lio/requery/meta/a<",
            "TT;*>;)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lio/requery/proxy/c;->proxy:Lio/requery/proxy/i;

    .line 35
    iput-object p2, p0, Lio/requery/proxy/c;->dFu:Lio/requery/meta/a;

    .line 36
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lio/requery/proxy/c;->dFv:Ljava/util/Collection;

    .line 37
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lio/requery/proxy/c;->dFw:Ljava/util/Collection;

    return-void
.end method


# virtual methods
.method public aHp()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "TE;>;"
        }
    .end annotation

    .line 41
    iget-object v0, p0, Lio/requery/proxy/c;->dFv:Ljava/util/Collection;

    return-object v0
.end method

.method public aHq()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "TE;>;"
        }
    .end annotation

    .line 45
    iget-object v0, p0, Lio/requery/proxy/c;->dFw:Ljava/util/Collection;

    return-object v0
.end method

.method public bP(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 50
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    iget-object v0, p0, Lio/requery/proxy/c;->dFw:Ljava/util/Collection;

    invoke-interface {v0, p1}, Ljava/util/Collection;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 52
    iget-object v0, p0, Lio/requery/proxy/c;->dFv:Ljava/util/Collection;

    invoke-interface {v0, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 53
    iget-object p1, p0, Lio/requery/proxy/c;->proxy:Lio/requery/proxy/i;

    iget-object v0, p0, Lio/requery/proxy/c;->dFu:Lio/requery/meta/a;

    sget-object v1, Lio/requery/proxy/PropertyState;->MODIFIED:Lio/requery/proxy/PropertyState;

    invoke-virtual {p1, v0, v1}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Lio/requery/proxy/PropertyState;)V

    :cond_0
    return-void
.end method

.method public bQ(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 59
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    iget-object v0, p0, Lio/requery/proxy/c;->dFv:Ljava/util/Collection;

    invoke-interface {v0, p1}, Ljava/util/Collection;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 61
    iget-object v0, p0, Lio/requery/proxy/c;->dFw:Ljava/util/Collection;

    invoke-interface {v0, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 62
    iget-object p1, p0, Lio/requery/proxy/c;->proxy:Lio/requery/proxy/i;

    iget-object v0, p0, Lio/requery/proxy/c;->dFu:Lio/requery/meta/a;

    sget-object v1, Lio/requery/proxy/PropertyState;->MODIFIED:Lio/requery/proxy/PropertyState;

    invoke-virtual {p1, v0, v1}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Lio/requery/proxy/PropertyState;)V

    :cond_0
    return-void
.end method

.method public clear()V
    .locals 1

    .line 68
    iget-object v0, p0, Lio/requery/proxy/c;->dFv:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->clear()V

    .line 69
    iget-object v0, p0, Lio/requery/proxy/c;->dFw:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->clear()V

    return-void
.end method

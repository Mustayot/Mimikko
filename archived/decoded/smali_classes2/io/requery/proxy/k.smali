.class public Lio/requery/proxy/k;
.super Ljava/lang/Object;
.source "EntityStateEventListeners.java"

# interfaces
.implements Lio/requery/proxy/j;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/proxy/j<",
        "TT;>;"
    }
.end annotation


# instance fields
.field protected final dFB:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lio/requery/proxy/w<",
            "TT;>;>;"
        }
    .end annotation
.end field

.field protected final dFC:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lio/requery/proxy/v<",
            "TT;>;>;"
        }
    .end annotation
.end field

.field protected final dFD:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lio/requery/proxy/x<",
            "TT;>;>;"
        }
    .end annotation
.end field

.field protected final dFE:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lio/requery/proxy/s<",
            "TT;>;>;"
        }
    .end annotation
.end field

.field protected final dFF:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lio/requery/proxy/r<",
            "TT;>;>;"
        }
    .end annotation
.end field

.field protected final dFG:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lio/requery/proxy/u<",
            "TT;>;>;"
        }
    .end annotation
.end field

.field protected final dFH:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lio/requery/proxy/t<",
            "TT;>;>;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lio/requery/proxy/k;->dFB:Ljava/util/Set;

    .line 34
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lio/requery/proxy/k;->dFC:Ljava/util/Set;

    .line 35
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lio/requery/proxy/k;->dFD:Ljava/util/Set;

    .line 36
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lio/requery/proxy/k;->dFE:Ljava/util/Set;

    .line 37
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lio/requery/proxy/k;->dFF:Ljava/util/Set;

    .line 38
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lio/requery/proxy/k;->dFG:Ljava/util/Set;

    .line 39
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lio/requery/proxy/k;->dFH:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public a(Lio/requery/proxy/r;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/r<",
            "TT;>;)V"
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lio/requery/proxy/k;->dFF:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Lio/requery/proxy/s;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/s<",
            "TT;>;)V"
        }
    .end annotation

    .line 59
    iget-object v0, p0, Lio/requery/proxy/k;->dFE:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Lio/requery/proxy/t;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/t<",
            "TT;>;)V"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lio/requery/proxy/k;->dFH:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Lio/requery/proxy/u;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/u<",
            "TT;>;)V"
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lio/requery/proxy/k;->dFG:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Lio/requery/proxy/v;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/v<",
            "TT;>;)V"
        }
    .end annotation

    .line 49
    iget-object v0, p0, Lio/requery/proxy/k;->dFC:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Lio/requery/proxy/w;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/w<",
            "TT;>;)V"
        }
    .end annotation

    .line 44
    iget-object v0, p0, Lio/requery/proxy/k;->dFB:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Lio/requery/proxy/x;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/x<",
            "TT;>;)V"
        }
    .end annotation

    .line 54
    iget-object v0, p0, Lio/requery/proxy/k;->dFD:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Lio/requery/proxy/r;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/r<",
            "TT;>;)V"
        }
    .end annotation

    .line 99
    iget-object v0, p0, Lio/requery/proxy/k;->dFF:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Lio/requery/proxy/s;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/s<",
            "TT;>;)V"
        }
    .end annotation

    .line 94
    iget-object v0, p0, Lio/requery/proxy/k;->dFE:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Lio/requery/proxy/t;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/t<",
            "TT;>;)V"
        }
    .end annotation

    .line 109
    iget-object v0, p0, Lio/requery/proxy/k;->dFH:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Lio/requery/proxy/u;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/u<",
            "TT;>;)V"
        }
    .end annotation

    .line 104
    iget-object v0, p0, Lio/requery/proxy/k;->dFG:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Lio/requery/proxy/v;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/v<",
            "TT;>;)V"
        }
    .end annotation

    .line 84
    iget-object v0, p0, Lio/requery/proxy/k;->dFC:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Lio/requery/proxy/w;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/w<",
            "TT;>;)V"
        }
    .end annotation

    .line 79
    iget-object v0, p0, Lio/requery/proxy/k;->dFB:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Lio/requery/proxy/x;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/x<",
            "TT;>;)V"
        }
    .end annotation

    .line 89
    iget-object v0, p0, Lio/requery/proxy/k;->dFD:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

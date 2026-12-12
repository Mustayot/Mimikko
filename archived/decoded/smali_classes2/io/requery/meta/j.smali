.class final Lio/requery/meta/j;
.super Lio/requery/meta/d;
.source "ImmutableType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lio/requery/meta/d<",
        "TT;>;"
    }
.end annotation


# direct methods
.method constructor <init>(Lio/requery/meta/s;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/s<",
            "TT;>;)V"
        }
    .end annotation

    .line 26
    invoke-direct {p0}, Lio/requery/meta/d;-><init>()V

    .line 27
    invoke-virtual {p1}, Lio/requery/meta/s;->aGr()Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/j;->dEX:Ljava/lang/Class;

    .line 28
    invoke-virtual {p1}, Lio/requery/meta/s;->aGZ()Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/j;->dEY:Ljava/lang/Class;

    .line 29
    invoke-virtual {p1}, Lio/requery/meta/s;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/j;->name:Ljava/lang/String;

    .line 30
    invoke-virtual {p1}, Lio/requery/meta/s;->xU()Z

    move-result v0

    iput-boolean v0, p0, Lio/requery/meta/j;->dFa:Z

    .line 31
    invoke-virtual {p1}, Lio/requery/meta/s;->isReadOnly()Z

    move-result v0

    iput-boolean v0, p0, Lio/requery/meta/j;->dFc:Z

    .line 32
    invoke-virtual {p1}, Lio/requery/meta/s;->isImmutable()Z

    move-result v0

    iput-boolean v0, p0, Lio/requery/meta/j;->dFd:Z

    .line 33
    invoke-virtual {p1}, Lio/requery/meta/s;->aHd()Z

    move-result v0

    iput-boolean v0, p0, Lio/requery/meta/j;->dFe:Z

    .line 34
    invoke-virtual {p1}, Lio/requery/meta/s;->aHc()Z

    move-result v0

    iput-boolean v0, p0, Lio/requery/meta/j;->dFb:Z

    .line 35
    invoke-virtual {p1}, Lio/requery/meta/s;->aHi()Ldef/btu;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/j;->dFh:Ldef/btu;

    .line 36
    invoke-virtual {p1}, Lio/requery/meta/s;->aHj()Ldef/bts;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/j;->dCX:Ldef/bts;

    .line 37
    invoke-virtual {p1}, Lio/requery/meta/s;->aHk()[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/j;->dFj:[Ljava/lang/String;

    .line 38
    invoke-virtual {p1}, Lio/requery/meta/s;->aHl()[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/j;->dFk:[Ljava/lang/String;

    .line 39
    invoke-virtual {p1}, Lio/requery/meta/s;->aHg()Ldef/btu;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/j;->dFl:Ldef/btu;

    .line 40
    invoke-virtual {p1}, Lio/requery/meta/s;->aHh()Ldef/bts;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/j;->dFm:Ldef/bts;

    .line 42
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 43
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 44
    invoke-virtual {p1}, Lio/requery/meta/s;->getAttributes()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/requery/meta/a;

    .line 45
    invoke-direct {p0, v3}, Lio/requery/meta/j;->bO(Ljava/lang/Object;)V

    .line 46
    invoke-virtual {v0, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 47
    invoke-interface {v3}, Lio/requery/meta/a;->aGS()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 48
    invoke-virtual {v1, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 51
    :cond_1
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/j;->dFf:Ljava/util/Set;

    .line 52
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/j;->dFn:Ljava/util/Set;

    .line 53
    invoke-virtual {v1}, Ljava/util/LinkedHashSet;->size()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_2

    .line 54
    invoke-virtual {v1}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/meta/a;

    iput-object v0, p0, Lio/requery/meta/j;->dFo:Lio/requery/meta/a;

    .line 56
    :cond_2
    iget-object p1, p1, Lio/requery/meta/s;->dFg:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/meta/o;

    .line 57
    invoke-direct {p0, v0}, Lio/requery/meta/j;->bO(Ljava/lang/Object;)V

    goto :goto_1

    .line 59
    :cond_3
    iget-object p1, p0, Lio/requery/meta/j;->dFh:Ldef/btu;

    if-nez p1, :cond_4

    .line 61
    new-instance p1, Lio/requery/meta/j$1;

    invoke-direct {p1, p0}, Lio/requery/meta/j$1;-><init>(Lio/requery/meta/j;)V

    iput-object p1, p0, Lio/requery/meta/j;->dFh:Ldef/btu;

    :cond_4
    return-void
.end method

.method private bO(Ljava/lang/Object;)V
    .locals 1

    .line 75
    instance-of v0, p1, Lio/requery/meta/t;

    if-eqz v0, :cond_0

    .line 79
    check-cast p1, Lio/requery/meta/t;

    .line 80
    invoke-interface {p1, p0}, Lio/requery/meta/t;->c(Lio/requery/meta/r;)V

    return-void

    .line 82
    :cond_0
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.class public Lio/requery/meta/s;
.super Lio/requery/meta/d;
.source "TypeBuilder.java"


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
.method public constructor <init>(Ljava/lang/Class;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 30
    invoke-direct {p0}, Lio/requery/meta/d;-><init>()V

    .line 31
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    iput-object p1, p0, Lio/requery/meta/s;->dEX:Ljava/lang/Class;

    .line 34
    new-instance p1, Ljava/util/TreeSet;

    new-instance v0, Lio/requery/meta/s$1;

    invoke-direct {v0, p0}, Lio/requery/meta/s$1;-><init>(Lio/requery/meta/s;)V

    invoke-direct {p1, v0}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    iput-object p1, p0, Lio/requery/meta/s;->dFf:Ljava/util/Set;

    .line 46
    iput-object p2, p0, Lio/requery/meta/s;->name:Ljava/lang/String;

    .line 47
    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object p1, p0, Lio/requery/meta/s;->dFi:Ljava/util/Set;

    .line 48
    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object p1, p0, Lio/requery/meta/s;->dFg:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public a(Ldef/bts;)Lio/requery/meta/s;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bts<",
            "TT;",
            "Lio/requery/proxy/i<",
            "TT;>;>;)",
            "Lio/requery/meta/s<",
            "TT;>;"
        }
    .end annotation

    .line 87
    iput-object p1, p0, Lio/requery/meta/s;->dCX:Ldef/bts;

    return-object p0
.end method

.method public a(Lio/requery/meta/a;)Lio/requery/meta/s;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TT;*>;)",
            "Lio/requery/meta/s<",
            "TT;>;"
        }
    .end annotation

    .line 112
    iget-object v0, p0, Lio/requery/meta/s;->dFf:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public a(Lio/requery/meta/o;)Lio/requery/meta/s;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/o<",
            "*>;)",
            "Lio/requery/meta/s<",
            "TT;>;"
        }
    .end annotation

    .line 117
    iget-object v0, p0, Lio/requery/meta/s;->dFg:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public bridge synthetic aGY()Lio/requery/query/ExpressionType;
    .locals 1

    .line 28
    invoke-super {p0}, Lio/requery/meta/d;->aGY()Lio/requery/query/ExpressionType;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aGZ()Ljava/lang/Class;
    .locals 1

    .line 28
    invoke-super {p0}, Lio/requery/meta/d;->aGZ()Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aGr()Ljava/lang/Class;
    .locals 1

    .line 28
    invoke-super {p0}, Lio/requery/meta/d;->aGr()Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aHa()Lio/requery/query/l;
    .locals 1

    .line 28
    invoke-super {p0}, Lio/requery/meta/d;->aHa()Lio/requery/query/l;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aHb()Z
    .locals 1

    .line 28
    invoke-super {p0}, Lio/requery/meta/d;->aHb()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic aHc()Z
    .locals 1

    .line 28
    invoke-super {p0}, Lio/requery/meta/d;->aHc()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic aHd()Z
    .locals 1

    .line 28
    invoke-super {p0}, Lio/requery/meta/d;->aHd()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic aHe()Ljava/util/Set;
    .locals 1

    .line 28
    invoke-super {p0}, Lio/requery/meta/d;->aHe()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aHf()Lio/requery/meta/a;
    .locals 1

    .line 28
    invoke-super {p0}, Lio/requery/meta/d;->aHf()Lio/requery/meta/a;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aHg()Ldef/btu;
    .locals 1

    .line 28
    invoke-super {p0}, Lio/requery/meta/d;->aHg()Ldef/btu;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aHh()Ldef/bts;
    .locals 1

    .line 28
    invoke-super {p0}, Lio/requery/meta/d;->aHh()Ldef/bts;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aHi()Ldef/btu;
    .locals 1

    .line 28
    invoke-super {p0}, Lio/requery/meta/d;->aHi()Ldef/btu;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aHj()Ldef/bts;
    .locals 1

    .line 28
    invoke-super {p0}, Lio/requery/meta/d;->aHj()Ldef/bts;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aHk()[Ljava/lang/String;
    .locals 1

    .line 28
    invoke-super {p0}, Lio/requery/meta/d;->aHk()[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aHl()[Ljava/lang/String;
    .locals 1

    .line 28
    invoke-super {p0}, Lio/requery/meta/d;->aHl()[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public aHo()Lio/requery/meta/r;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/meta/r<",
            "TT;>;"
        }
    .end annotation

    .line 122
    new-instance v0, Lio/requery/meta/j;

    invoke-direct {v0, p0}, Lio/requery/meta/j;-><init>(Lio/requery/meta/s;)V

    return-object v0
.end method

.method public ar(Ljava/lang/Class;)Lio/requery/meta/s;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "-TT;>;)",
            "Lio/requery/meta/s<",
            "TT;>;"
        }
    .end annotation

    .line 52
    iput-object p1, p0, Lio/requery/meta/s;->dEY:Ljava/lang/Class;

    return-object p0
.end method

.method public b(Ldef/bts;)Lio/requery/meta/s;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<B:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/bts<",
            "TB;TT;>;)",
            "Lio/requery/meta/s<",
            "TT;>;"
        }
    .end annotation

    .line 97
    iput-object p1, p0, Lio/requery/meta/s;->dFm:Ldef/bts;

    return-object p0
.end method

.method public e(Ldef/btu;)Lio/requery/meta/s;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/btu<",
            "TT;>;)",
            "Lio/requery/meta/s<",
            "TT;>;"
        }
    .end annotation

    .line 82
    iput-object p1, p0, Lio/requery/meta/s;->dFh:Ldef/btu;

    return-object p0
.end method

.method public bridge synthetic equals(Ljava/lang/Object;)Z
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lio/requery/meta/d;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public f(Ldef/btu;)Lio/requery/meta/s;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<B:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/btu<",
            "TB;>;)",
            "Lio/requery/meta/s<",
            "TT;>;"
        }
    .end annotation

    .line 92
    iput-object p1, p0, Lio/requery/meta/s;->dFl:Ldef/btu;

    return-object p0
.end method

.method public bridge synthetic getAttributes()Ljava/util/Set;
    .locals 1

    .line 28
    invoke-super {p0}, Lio/requery/meta/d;->getAttributes()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getName()Ljava/lang/String;
    .locals 1

    .line 28
    invoke-super {p0}, Lio/requery/meta/d;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public gj(Z)Lio/requery/meta/s;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Lio/requery/meta/s<",
            "TT;>;"
        }
    .end annotation

    .line 57
    iput-boolean p1, p0, Lio/requery/meta/s;->dFa:Z

    return-object p0
.end method

.method public gk(Z)Lio/requery/meta/s;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Lio/requery/meta/s<",
            "TT;>;"
        }
    .end annotation

    .line 62
    iput-boolean p1, p0, Lio/requery/meta/s;->dFd:Z

    return-object p0
.end method

.method public gl(Z)Lio/requery/meta/s;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Lio/requery/meta/s<",
            "TT;>;"
        }
    .end annotation

    .line 67
    iput-boolean p1, p0, Lio/requery/meta/s;->dFc:Z

    return-object p0
.end method

.method public gm(Z)Lio/requery/meta/s;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Lio/requery/meta/s<",
            "TT;>;"
        }
    .end annotation

    .line 72
    iput-boolean p1, p0, Lio/requery/meta/s;->dFb:Z

    return-object p0
.end method

.method public gn(Z)Lio/requery/meta/s;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Lio/requery/meta/s<",
            "TT;>;"
        }
    .end annotation

    .line 77
    iput-boolean p1, p0, Lio/requery/meta/s;->dFe:Z

    return-object p0
.end method

.method public bridge synthetic hashCode()I
    .locals 1

    .line 28
    invoke-super {p0}, Lio/requery/meta/d;->hashCode()I

    move-result v0

    return v0
.end method

.method public bridge synthetic isImmutable()Z
    .locals 1

    .line 28
    invoke-super {p0}, Lio/requery/meta/d;->isImmutable()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic isReadOnly()Z
    .locals 1

    .line 28
    invoke-super {p0}, Lio/requery/meta/d;->isReadOnly()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic toString()Ljava/lang/String;
    .locals 1

    .line 28
    invoke-super {p0}, Lio/requery/meta/d;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public x([Ljava/lang/String;)Lio/requery/meta/s;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Lio/requery/meta/s<",
            "TT;>;"
        }
    .end annotation

    .line 102
    iput-object p1, p0, Lio/requery/meta/s;->dFj:[Ljava/lang/String;

    return-object p0
.end method

.method public bridge synthetic xU()Z
    .locals 1

    .line 28
    invoke-super {p0}, Lio/requery/meta/d;->xU()Z

    move-result v0

    return v0
.end method

.method public y([Ljava/lang/String;)Lio/requery/meta/s;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Lio/requery/meta/s<",
            "TT;>;"
        }
    .end annotation

    .line 107
    iput-object p1, p0, Lio/requery/meta/s;->dFk:[Ljava/lang/String;

    return-object p0
.end method

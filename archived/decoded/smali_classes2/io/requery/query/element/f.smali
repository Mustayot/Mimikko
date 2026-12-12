.class public Lio/requery/query/element/f;
.super Lio/requery/query/element/a;
.source "JoinConditionElement.java"

# interfaces
.implements Lio/requery/query/element/i;
.implements Lio/requery/query/element/m;
.implements Lio/requery/query/v;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lio/requery/query/element/a<",
        "Lio/requery/query/element/f<",
        "TE;>;",
        "Lio/requery/query/v<",
        "TE;>;>;",
        "Lio/requery/query/element/i;",
        "Lio/requery/query/element/m<",
        "TE;>;",
        "Lio/requery/query/v<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private final dGt:Lio/requery/query/element/k;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/query/element/k<",
            "TE;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lio/requery/query/element/k;Ljava/util/Set;Lio/requery/query/f;Lio/requery/query/element/LogicalOperator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/element/k<",
            "TE;>;",
            "Ljava/util/Set<",
            "Lio/requery/query/element/f<",
            "TE;>;>;",
            "Lio/requery/query/f<",
            "**>;",
            "Lio/requery/query/element/LogicalOperator;",
            ")V"
        }
    .end annotation

    .line 43
    invoke-direct {p0, p2, p3, p4}, Lio/requery/query/element/a;-><init>(Ljava/util/Set;Lio/requery/query/f;Lio/requery/query/element/LogicalOperator;)V

    .line 44
    iput-object p1, p0, Lio/requery/query/element/f;->dGt:Lio/requery/query/element/k;

    return-void
.end method


# virtual methods
.method public synthetic B(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 34
    invoke-virtual {p0, p1}, Lio/requery/query/element/f;->C(Lio/requery/query/l;)Lio/requery/query/y;

    move-result-object p1

    return-object p1
.end method

.method public C(Lio/requery/query/l;)Lio/requery/query/y;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/query/l<",
            "TV;>;)",
            "Lio/requery/query/y<",
            "TE;>;"
        }
    .end annotation

    .line 105
    iget-object v0, p0, Lio/requery/query/element/f;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0, p1}, Lio/requery/query/element/k;->C(Lio/requery/query/l;)Lio/requery/query/y;

    move-result-object p1

    return-object p1
.end method

.method public D(Lio/requery/query/l;)Lio/requery/query/as;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/query/l<",
            "TV;>;)",
            "Lio/requery/query/as<",
            "TE;>;"
        }
    .end annotation

    .line 70
    iget-object v0, p0, Lio/requery/query/element/f;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0, p1}, Lio/requery/query/element/k;->D(Lio/requery/query/l;)Lio/requery/query/as;

    move-result-object p1

    return-object p1
.end method

.method synthetic a(Ljava/util/Set;Lio/requery/query/f;Lio/requery/query/element/LogicalOperator;)Ljava/lang/Object;
    .locals 0

    .line 34
    invoke-virtual {p0, p1, p2, p3}, Lio/requery/query/element/f;->c(Ljava/util/Set;Lio/requery/query/f;Lio/requery/query/element/LogicalOperator;)Lio/requery/query/element/f;

    move-result-object p1

    return-object p1
.end method

.method public aHH()Ljava/lang/String;
    .locals 1

    .line 155
    iget-object v0, p0, Lio/requery/query/element/f;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0}, Lio/requery/query/element/k;->aHH()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public aIA()Lio/requery/query/ap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/ap<",
            "TE;>;"
        }
    .end annotation

    .line 130
    iget-object v0, p0, Lio/requery/query/element/f;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0}, Lio/requery/query/element/k;->aIA()Lio/requery/query/ap;

    move-result-object v0

    return-object v0
.end method

.method public aIB()Lio/requery/query/ap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/ap<",
            "TE;>;"
        }
    .end annotation

    .line 135
    iget-object v0, p0, Lio/requery/query/element/f;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0}, Lio/requery/query/element/k;->aIB()Lio/requery/query/ap;

    move-result-object v0

    return-object v0
.end method

.method public aIC()Lio/requery/query/ap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/ap<",
            "TE;>;"
        }
    .end annotation

    .line 140
    iget-object v0, p0, Lio/requery/query/element/f;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0}, Lio/requery/query/element/k;->aIC()Lio/requery/query/ap;

    move-result-object v0

    return-object v0
.end method

.method public aID()Lio/requery/query/ap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/ap<",
            "TE;>;"
        }
    .end annotation

    .line 145
    iget-object v0, p0, Lio/requery/query/element/f;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0}, Lio/requery/query/element/k;->aID()Lio/requery/query/ap;

    move-result-object v0

    return-object v0
.end method

.method public synthetic aIo()Ljava/lang/Object;
    .locals 1

    .line 34
    invoke-virtual {p0}, Lio/requery/query/element/f;->aIA()Lio/requery/query/ap;

    move-result-object v0

    return-object v0
.end method

.method public synthetic aIp()Ljava/lang/Object;
    .locals 1

    .line 34
    invoke-virtual {p0}, Lio/requery/query/element/f;->aIB()Lio/requery/query/ap;

    move-result-object v0

    return-object v0
.end method

.method public synthetic aIq()Ljava/lang/Object;
    .locals 1

    .line 34
    invoke-virtual {p0}, Lio/requery/query/element/f;->aIC()Lio/requery/query/ap;

    move-result-object v0

    return-object v0
.end method

.method public synthetic aIr()Ljava/lang/Object;
    .locals 1

    .line 34
    invoke-virtual {p0}, Lio/requery/query/element/f;->aID()Lio/requery/query/ap;

    move-result-object v0

    return-object v0
.end method

.method public aIs()Lio/requery/query/k;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/k<",
            "Lio/requery/query/ar<",
            "TE;>;>;"
        }
    .end annotation

    .line 120
    iget-object v0, p0, Lio/requery/query/element/f;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0}, Lio/requery/query/element/k;->aIs()Lio/requery/query/k;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aIt()Lio/requery/query/f;
    .locals 1

    .line 34
    invoke-super {p0}, Lio/requery/query/element/a;->aIt()Lio/requery/query/f;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aIu()Lio/requery/query/element/LogicalOperator;
    .locals 1

    .line 34
    invoke-super {p0}, Lio/requery/query/element/a;->aIu()Lio/requery/query/element/LogicalOperator;

    move-result-object v0

    return-object v0
.end method

.method public aIz()Lio/requery/query/element/k;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/element/k<",
            "TE;>;"
        }
    .end annotation

    .line 55
    iget-object v0, p0, Lio/requery/query/element/f;->dGt:Lio/requery/query/element/k;

    return-object v0
.end method

.method public as(Ljava/lang/Class;)Lio/requery/query/w;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<J:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TJ;>;)",
            "Lio/requery/query/w<",
            "TE;>;"
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lio/requery/query/element/f;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0, p1}, Lio/requery/query/element/k;->as(Ljava/lang/Class;)Lio/requery/query/w;

    move-result-object p1

    return-object p1
.end method

.method public at(Ljava/lang/Class;)Lio/requery/query/w;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<J:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TJ;>;)",
            "Lio/requery/query/w<",
            "TE;>;"
        }
    .end annotation

    .line 80
    iget-object v0, p0, Lio/requery/query/element/f;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0, p1}, Lio/requery/query/element/k;->at(Ljava/lang/Class;)Lio/requery/query/w;

    move-result-object p1

    return-object p1
.end method

.method public au(Ljava/lang/Class;)Lio/requery/query/w;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<J:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TJ;>;)",
            "Lio/requery/query/w<",
            "TE;>;"
        }
    .end annotation

    .line 85
    iget-object v0, p0, Lio/requery/query/element/f;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0, p1}, Lio/requery/query/element/k;->au(Ljava/lang/Class;)Lio/requery/query/w;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b([Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 34
    invoke-virtual {p0, p1}, Lio/requery/query/element/f;->e([Lio/requery/query/l;)Lio/requery/query/as;

    move-result-object p1

    return-object p1
.end method

.method c(Ljava/util/Set;Lio/requery/query/f;Lio/requery/query/element/LogicalOperator;)Lio/requery/query/element/f;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lio/requery/query/element/f<",
            "TE;>;>;",
            "Lio/requery/query/f<",
            "**>;",
            "Lio/requery/query/element/LogicalOperator;",
            ")",
            "Lio/requery/query/element/f<",
            "TE;>;"
        }
    .end annotation

    .line 50
    new-instance v0, Lio/requery/query/element/f;

    iget-object v1, p0, Lio/requery/query/element/f;->dGt:Lio/requery/query/element/k;

    invoke-direct {v0, v1, p1, p2, p3}, Lio/requery/query/element/f;-><init>(Lio/requery/query/element/k;Ljava/util/Set;Lio/requery/query/f;Lio/requery/query/element/LogicalOperator;)V

    return-object v0
.end method

.method public synthetic c([Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 34
    invoke-virtual {p0, p1}, Lio/requery/query/element/f;->d([Lio/requery/query/l;)Lio/requery/query/y;

    move-result-object p1

    return-object p1
.end method

.method public varargs d([Lio/requery/query/l;)Lio/requery/query/y;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lio/requery/query/l<",
            "*>;)",
            "Lio/requery/query/y<",
            "TE;>;"
        }
    .end annotation

    .line 110
    iget-object v0, p0, Lio/requery/query/element/f;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0, p1}, Lio/requery/query/element/k;->d([Lio/requery/query/l;)Lio/requery/query/y;

    move-result-object p1

    return-object p1
.end method

.method public varargs e([Lio/requery/query/l;)Lio/requery/query/as;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lio/requery/query/l<",
            "*>;)",
            "Lio/requery/query/as<",
            "TE;>;"
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lio/requery/query/element/f;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0, p1}, Lio/requery/query/element/k;->e([Lio/requery/query/l;)Lio/requery/query/as;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic equals(Ljava/lang/Object;)Z
    .locals 0

    .line 34
    invoke-super {p0, p1}, Lio/requery/query/element/a;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public g(Lio/requery/query/f;)Lio/requery/query/ay;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/query/f<",
            "TV;*>;)",
            "Lio/requery/query/ay<",
            "TE;>;"
        }
    .end annotation

    .line 115
    iget-object v0, p0, Lio/requery/query/element/f;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0, p1}, Lio/requery/query/element/k;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object p1

    return-object p1
.end method

.method public get()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 60
    iget-object v0, p0, Lio/requery/query/element/f;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0}, Lio/requery/query/element/k;->get()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public h(Lio/requery/query/al;)Lio/requery/query/w;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<J:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/query/al<",
            "TJ;>;)",
            "Lio/requery/query/w<",
            "TE;>;"
        }
    .end annotation

    .line 90
    iget-object v0, p0, Lio/requery/query/element/f;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0, p1}, Lio/requery/query/element/k;->h(Lio/requery/query/al;)Lio/requery/query/w;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic hashCode()I
    .locals 1

    .line 34
    invoke-super {p0}, Lio/requery/query/element/a;->hashCode()I

    move-result v0

    return v0
.end method

.method public i(Lio/requery/query/al;)Lio/requery/query/w;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<J:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/query/al<",
            "TJ;>;)",
            "Lio/requery/query/w<",
            "TE;>;"
        }
    .end annotation

    .line 95
    iget-object v0, p0, Lio/requery/query/element/f;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0, p1}, Lio/requery/query/element/k;->i(Lio/requery/query/al;)Lio/requery/query/w;

    move-result-object p1

    return-object p1
.end method

.method public j(Lio/requery/query/al;)Lio/requery/query/w;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<J:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/query/al<",
            "TJ;>;)",
            "Lio/requery/query/w<",
            "TE;>;"
        }
    .end annotation

    .line 100
    iget-object v0, p0, Lio/requery/query/element/f;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0, p1}, Lio/requery/query/element/k;->j(Lio/requery/query/al;)Lio/requery/query/w;

    move-result-object p1

    return-object p1
.end method

.method public synthetic mp(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 34
    invoke-virtual {p0, p1}, Lio/requery/query/element/f;->mz(Ljava/lang/String;)Lio/requery/query/al;

    move-result-object p1

    return-object p1
.end method

.method public mz(Ljava/lang/String;)Lio/requery/query/al;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/requery/query/al<",
            "TE;>;"
        }
    .end annotation

    .line 150
    iget-object v0, p0, Lio/requery/query/element/f;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0, p1}, Lio/requery/query/element/k;->mz(Ljava/lang/String;)Lio/requery/query/al;

    move-result-object p1

    return-object p1
.end method

.method public qG(I)Lio/requery/query/ag;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lio/requery/query/ag<",
            "TE;>;"
        }
    .end annotation

    .line 125
    iget-object v0, p0, Lio/requery/query/element/f;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0, p1}, Lio/requery/query/element/k;->qG(I)Lio/requery/query/ag;

    move-result-object p1

    return-object p1
.end method

.method public synthetic z(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 34
    invoke-virtual {p0, p1}, Lio/requery/query/element/f;->D(Lio/requery/query/l;)Lio/requery/query/as;

    move-result-object p1

    return-object p1
.end method

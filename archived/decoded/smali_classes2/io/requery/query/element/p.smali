.class public Lio/requery/query/element/p;
.super Lio/requery/query/element/a;
.source "WhereConditionElement.java"

# interfaces
.implements Lio/requery/query/ay;
.implements Lio/requery/query/element/i;
.implements Lio/requery/query/element/m;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lio/requery/query/element/a<",
        "Lio/requery/query/element/p<",
        "TE;>;",
        "Lio/requery/query/ay<",
        "TE;>;>;",
        "Lio/requery/query/ay<",
        "TE;>;",
        "Lio/requery/query/element/i;",
        "Lio/requery/query/element/m<",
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
            "Lio/requery/query/element/p<",
            "TE;>;>;",
            "Lio/requery/query/f<",
            "**>;",
            "Lio/requery/query/element/LogicalOperator;",
            ")V"
        }
    .end annotation

    .line 45
    invoke-direct {p0, p2, p3, p4}, Lio/requery/query/element/a;-><init>(Ljava/util/Set;Lio/requery/query/f;Lio/requery/query/element/LogicalOperator;)V

    .line 46
    iput-object p1, p0, Lio/requery/query/element/p;->dGt:Lio/requery/query/element/k;

    return-void
.end method


# virtual methods
.method public synthetic B(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 36
    invoke-virtual {p0, p1}, Lio/requery/query/element/p;->C(Lio/requery/query/l;)Lio/requery/query/y;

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

    .line 77
    iget-object v0, p0, Lio/requery/query/element/p;->dGt:Lio/requery/query/element/k;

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

    .line 62
    iget-object v0, p0, Lio/requery/query/element/p;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0, p1}, Lio/requery/query/element/k;->D(Lio/requery/query/l;)Lio/requery/query/as;

    move-result-object p1

    return-object p1
.end method

.method synthetic a(Ljava/util/Set;Lio/requery/query/f;Lio/requery/query/element/LogicalOperator;)Ljava/lang/Object;
    .locals 0

    .line 36
    invoke-virtual {p0, p1, p2, p3}, Lio/requery/query/element/p;->d(Ljava/util/Set;Lio/requery/query/f;Lio/requery/query/element/LogicalOperator;)Lio/requery/query/element/p;

    move-result-object p1

    return-object p1
.end method

.method public aHH()Ljava/lang/String;
    .locals 1

    .line 117
    iget-object v0, p0, Lio/requery/query/element/p;->dGt:Lio/requery/query/element/k;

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

    .line 92
    iget-object v0, p0, Lio/requery/query/element/p;->dGt:Lio/requery/query/element/k;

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

    .line 97
    iget-object v0, p0, Lio/requery/query/element/p;->dGt:Lio/requery/query/element/k;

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

    .line 102
    iget-object v0, p0, Lio/requery/query/element/p;->dGt:Lio/requery/query/element/k;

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

    .line 107
    iget-object v0, p0, Lio/requery/query/element/p;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0}, Lio/requery/query/element/k;->aID()Lio/requery/query/ap;

    move-result-object v0

    return-object v0
.end method

.method public synthetic aIo()Ljava/lang/Object;
    .locals 1

    .line 36
    invoke-virtual {p0}, Lio/requery/query/element/p;->aIA()Lio/requery/query/ap;

    move-result-object v0

    return-object v0
.end method

.method public synthetic aIp()Ljava/lang/Object;
    .locals 1

    .line 36
    invoke-virtual {p0}, Lio/requery/query/element/p;->aIB()Lio/requery/query/ap;

    move-result-object v0

    return-object v0
.end method

.method public synthetic aIq()Ljava/lang/Object;
    .locals 1

    .line 36
    invoke-virtual {p0}, Lio/requery/query/element/p;->aIC()Lio/requery/query/ap;

    move-result-object v0

    return-object v0
.end method

.method public synthetic aIr()Ljava/lang/Object;
    .locals 1

    .line 36
    invoke-virtual {p0}, Lio/requery/query/element/p;->aID()Lio/requery/query/ap;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aIt()Lio/requery/query/f;
    .locals 1

    .line 36
    invoke-super {p0}, Lio/requery/query/element/a;->aIt()Lio/requery/query/f;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aIu()Lio/requery/query/element/LogicalOperator;
    .locals 1

    .line 36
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

    .line 87
    iget-object v0, p0, Lio/requery/query/element/p;->dGt:Lio/requery/query/element/k;

    return-object v0
.end method

.method public synthetic b([Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 36
    invoke-virtual {p0, p1}, Lio/requery/query/element/p;->e([Lio/requery/query/l;)Lio/requery/query/as;

    move-result-object p1

    return-object p1
.end method

.method public synthetic c([Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 36
    invoke-virtual {p0, p1}, Lio/requery/query/element/p;->d([Lio/requery/query/l;)Lio/requery/query/y;

    move-result-object p1

    return-object p1
.end method

.method d(Ljava/util/Set;Lio/requery/query/f;Lio/requery/query/element/LogicalOperator;)Lio/requery/query/element/p;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lio/requery/query/element/p<",
            "TE;>;>;",
            "Lio/requery/query/f<",
            "**>;",
            "Lio/requery/query/element/LogicalOperator;",
            ")",
            "Lio/requery/query/element/p<",
            "TE;>;"
        }
    .end annotation

    .line 52
    new-instance v0, Lio/requery/query/element/p;

    iget-object v1, p0, Lio/requery/query/element/p;->dGt:Lio/requery/query/element/k;

    invoke-direct {v0, v1, p1, p2, p3}, Lio/requery/query/element/p;-><init>(Lio/requery/query/element/k;Ljava/util/Set;Lio/requery/query/f;Lio/requery/query/element/LogicalOperator;)V

    return-object v0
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

    .line 82
    iget-object v0, p0, Lio/requery/query/element/p;->dGt:Lio/requery/query/element/k;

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

    .line 57
    iget-object v0, p0, Lio/requery/query/element/p;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0, p1}, Lio/requery/query/element/k;->e([Lio/requery/query/l;)Lio/requery/query/as;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic equals(Ljava/lang/Object;)Z
    .locals 0

    .line 36
    invoke-super {p0, p1}, Lio/requery/query/element/a;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public get()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 72
    iget-object v0, p0, Lio/requery/query/element/p;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0}, Lio/requery/query/element/k;->get()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic hashCode()I
    .locals 1

    .line 36
    invoke-super {p0}, Lio/requery/query/element/a;->hashCode()I

    move-result v0

    return v0
.end method

.method public synthetic mp(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 36
    invoke-virtual {p0, p1}, Lio/requery/query/element/p;->mz(Ljava/lang/String;)Lio/requery/query/al;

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

    .line 112
    iget-object v0, p0, Lio/requery/query/element/p;->dGt:Lio/requery/query/element/k;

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

    .line 67
    iget-object v0, p0, Lio/requery/query/element/p;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0, p1}, Lio/requery/query/element/k;->qG(I)Lio/requery/query/ag;

    move-result-object p1

    return-object p1
.end method

.method public synthetic z(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 36
    invoke-virtual {p0, p1}, Lio/requery/query/element/p;->D(Lio/requery/query/l;)Lio/requery/query/as;

    move-result-object p1

    return-object p1
.end method

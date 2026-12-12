.class abstract Lio/requery/query/element/a;
.super Ljava/lang/Object;
.source "BaseLogicalElement.java"

# interfaces
.implements Lio/requery/query/c;
.implements Lio/requery/query/element/i;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:TS;S:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/query/c<",
        "TS;>;",
        "Lio/requery/query/element/i;"
    }
.end annotation


# instance fields
.field private final dGl:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "TE;>;"
        }
    .end annotation
.end field

.field private final dGm:Lio/requery/query/element/LogicalOperator;

.field private final dGn:Lio/requery/query/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/query/f<",
            "**>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/Set;Lio/requery/query/f;Lio/requery/query/element/LogicalOperator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "TE;>;",
            "Lio/requery/query/f<",
            "**>;",
            "Lio/requery/query/element/LogicalOperator;",
            ")V"
        }
    .end annotation

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lio/requery/query/element/a;->dGl:Ljava/util/Set;

    .line 35
    iput-object p2, p0, Lio/requery/query/element/a;->dGn:Lio/requery/query/f;

    .line 36
    iput-object p3, p0, Lio/requery/query/element/a;->dGm:Lio/requery/query/element/LogicalOperator;

    return-void
.end method


# virtual methods
.method public a(Lio/requery/query/f;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/query/f<",
            "TV;*>;)TS;"
        }
    .end annotation

    .line 43
    iget-object v0, p0, Lio/requery/query/element/a;->dGl:Ljava/util/Set;

    sget-object v1, Lio/requery/query/element/LogicalOperator;->AND:Lio/requery/query/element/LogicalOperator;

    invoke-virtual {p0, v0, p1, v1}, Lio/requery/query/element/a;->a(Ljava/util/Set;Lio/requery/query/f;Lio/requery/query/element/LogicalOperator;)Ljava/lang/Object;

    move-result-object p1

    .line 44
    iget-object v0, p0, Lio/requery/query/element/a;->dGl:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p1
.end method

.method abstract a(Ljava/util/Set;Lio/requery/query/f;Lio/requery/query/element/LogicalOperator;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "TE;>;",
            "Lio/requery/query/f<",
            "**>;",
            "Lio/requery/query/element/LogicalOperator;",
            ")TE;"
        }
    .end annotation
.end method

.method public aIh()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TS;"
        }
    .end annotation

    .line 57
    iget-object v0, p0, Lio/requery/query/element/a;->dGl:Ljava/util/Set;

    iget-object v1, p0, Lio/requery/query/element/a;->dGn:Lio/requery/query/f;

    sget-object v2, Lio/requery/query/element/LogicalOperator;->NOT:Lio/requery/query/element/LogicalOperator;

    invoke-virtual {p0, v0, v1, v2}, Lio/requery/query/element/a;->a(Ljava/util/Set;Lio/requery/query/f;Lio/requery/query/element/LogicalOperator;)Ljava/lang/Object;

    move-result-object v0

    .line 58
    iget-object v1, p0, Lio/requery/query/element/a;->dGl:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public aIt()Lio/requery/query/f;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/f<",
            "**>;"
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lio/requery/query/element/a;->dGn:Lio/requery/query/f;

    return-object v0
.end method

.method public aIu()Lio/requery/query/element/LogicalOperator;
    .locals 1

    .line 69
    iget-object v0, p0, Lio/requery/query/element/a;->dGm:Lio/requery/query/element/LogicalOperator;

    return-object v0
.end method

.method public b(Lio/requery/query/f;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/query/f<",
            "TV;*>;)TS;"
        }
    .end annotation

    .line 50
    iget-object v0, p0, Lio/requery/query/element/a;->dGl:Ljava/util/Set;

    sget-object v1, Lio/requery/query/element/LogicalOperator;->OR:Lio/requery/query/element/LogicalOperator;

    invoke-virtual {p0, v0, p1, v1}, Lio/requery/query/element/a;->a(Ljava/util/Set;Lio/requery/query/f;Lio/requery/query/element/LogicalOperator;)Ljava/lang/Object;

    move-result-object p1

    .line 51
    iget-object v0, p0, Lio/requery/query/element/a;->dGl:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 74
    instance-of v0, p1, Lio/requery/query/element/a;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 75
    check-cast p1, Lio/requery/query/element/a;

    .line 76
    iget-object v0, p0, Lio/requery/query/element/a;->dGm:Lio/requery/query/element/LogicalOperator;

    iget-object v2, p1, Lio/requery/query/element/a;->dGm:Lio/requery/query/element/LogicalOperator;

    invoke-static {v0, v2}, Lio/requery/util/i;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/requery/query/element/a;->dGn:Lio/requery/query/f;

    iget-object p1, p1, Lio/requery/query/element/a;->dGn:Lio/requery/query/f;

    .line 77
    invoke-static {v0, p1}, Lio/requery/util/i;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1

    :cond_1
    return v1
.end method

.method public hashCode()I
    .locals 3

    const/4 v0, 0x2

    .line 84
    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Lio/requery/query/element/a;->dGm:Lio/requery/query/element/LogicalOperator;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lio/requery/query/element/a;->dGn:Lio/requery/query/f;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {v0}, Lio/requery/util/i;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.class public Lio/requery/query/element/g;
.super Ljava/lang/Object;
.source "JoinOnElement.java"

# interfaces
.implements Lio/requery/query/w;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/query/w<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private final Dx:Ljava/lang/String;

.field private final dGp:Lio/requery/query/al;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/query/al<",
            "*>;"
        }
    .end annotation
.end field

.field private final dGt:Lio/requery/query/element/k;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/query/element/k<",
            "TE;>;"
        }
    .end annotation
.end field

.field private final dGv:Lio/requery/query/element/JoinType;

.field private final dGw:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lio/requery/query/element/f<",
            "TE;>;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lio/requery/query/element/k;Lio/requery/query/al;Lio/requery/query/element/JoinType;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/element/k<",
            "TE;>;",
            "Lio/requery/query/al;",
            "Lio/requery/query/element/JoinType;",
            ")V"
        }
    .end annotation

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lio/requery/query/element/g;->dGt:Lio/requery/query/element/k;

    .line 46
    iput-object p2, p0, Lio/requery/query/element/g;->dGp:Lio/requery/query/al;

    .line 47
    iput-object p3, p0, Lio/requery/query/element/g;->dGv:Lio/requery/query/element/JoinType;

    const/4 p1, 0x0

    .line 48
    iput-object p1, p0, Lio/requery/query/element/g;->Dx:Ljava/lang/String;

    .line 49
    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object p1, p0, Lio/requery/query/element/g;->dGw:Ljava/util/Set;

    return-void
.end method

.method constructor <init>(Lio/requery/query/element/k;Ljava/lang/String;Lio/requery/query/element/JoinType;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/element/k<",
            "TE;>;",
            "Ljava/lang/String;",
            "Lio/requery/query/element/JoinType;",
            ")V"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lio/requery/query/element/g;->dGt:Lio/requery/query/element/k;

    .line 38
    iput-object p2, p0, Lio/requery/query/element/g;->Dx:Ljava/lang/String;

    const/4 p1, 0x0

    .line 39
    iput-object p1, p0, Lio/requery/query/element/g;->dGp:Lio/requery/query/al;

    .line 40
    iput-object p3, p0, Lio/requery/query/element/g;->dGv:Lio/requery/query/element/JoinType;

    .line 41
    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object p1, p0, Lio/requery/query/element/g;->dGw:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public aIE()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lio/requery/query/element/g;->Dx:Ljava/lang/String;

    return-object v0
.end method

.method public aIF()Lio/requery/query/al;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/al<",
            "*>;"
        }
    .end annotation

    .line 57
    iget-object v0, p0, Lio/requery/query/element/g;->dGp:Lio/requery/query/al;

    return-object v0
.end method

.method public aIG()Lio/requery/query/element/JoinType;
    .locals 1

    .line 61
    iget-object v0, p0, Lio/requery/query/element/g;->dGv:Lio/requery/query/element/JoinType;

    return-object v0
.end method

.method public aIH()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lio/requery/query/element/f<",
            "TE;>;>;"
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lio/requery/query/element/g;->dGw:Ljava/util/Set;

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 77
    instance-of v0, p1, Lio/requery/query/element/g;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 78
    check-cast p1, Lio/requery/query/element/g;

    .line 79
    iget-object v0, p0, Lio/requery/query/element/g;->Dx:Ljava/lang/String;

    iget-object v2, p1, Lio/requery/query/element/g;->Dx:Ljava/lang/String;

    invoke-static {v0, v2}, Lio/requery/util/i;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/requery/query/element/g;->dGv:Lio/requery/query/element/JoinType;

    iget-object v2, p1, Lio/requery/query/element/g;->dGv:Lio/requery/query/element/JoinType;

    .line 80
    invoke-static {v0, v2}, Lio/requery/util/i;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/requery/query/element/g;->dGw:Ljava/util/Set;

    iget-object p1, p1, Lio/requery/query/element/g;->dGw:Ljava/util/Set;

    .line 81
    invoke-static {v0, p1}, Lio/requery/util/i;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1

    :cond_1
    return v1
.end method

.method public f(Lio/requery/query/f;)Lio/requery/query/v;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/query/f<",
            "TV;*>;)",
            "Lio/requery/query/v<",
            "TE;>;"
        }
    .end annotation

    .line 70
    new-instance v0, Lio/requery/query/element/f;

    iget-object v1, p0, Lio/requery/query/element/g;->dGt:Lio/requery/query/element/k;

    iget-object v2, p0, Lio/requery/query/element/g;->dGw:Ljava/util/Set;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, p1, v3}, Lio/requery/query/element/f;-><init>(Lio/requery/query/element/k;Ljava/util/Set;Lio/requery/query/f;Lio/requery/query/element/LogicalOperator;)V

    .line 71
    iget-object p1, p0, Lio/requery/query/element/g;->dGw:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    const/4 v0, 0x3

    .line 88
    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Lio/requery/query/element/g;->Dx:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lio/requery/query/element/g;->dGv:Lio/requery/query/element/JoinType;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget-object v1, p0, Lio/requery/query/element/g;->dGw:Ljava/util/Set;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    invoke-static {v0}, Lio/requery/util/i;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

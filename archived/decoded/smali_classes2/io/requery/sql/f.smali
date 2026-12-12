.class public Lio/requery/sql/f;
.super Ljava/lang/Object;
.source "BoundParameters.java"


# instance fields
.field private final dHG:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/requery/query/l<",
            "*>;>;"
        }
    .end annotation
.end field

.field private final dHH:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/requery/sql/f;->dHG:Ljava/util/ArrayList;

    .line 37
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/requery/sql/f;->dHH:Ljava/util/ArrayList;

    return-void
.end method

.method public varargs constructor <init>([Ljava/lang/Object;)V
    .locals 6

    .line 41
    invoke-direct {p0}, Lio/requery/sql/f;-><init>()V

    .line 43
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v3, p1, v1

    if-nez v3, :cond_0

    .line 44
    const-class v4, Ljava/lang/Object;

    goto :goto_1

    :cond_0
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    :goto_1
    add-int/lit8 v5, v2, 0x1

    .line 45
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v4}, Lio/requery/query/ad;->l(Ljava/lang/String;Ljava/lang/Class;)Lio/requery/query/ad;

    move-result-object v2

    .line 46
    invoke-virtual {p0, v2, v3}, Lio/requery/sql/f;->c(Lio/requery/query/l;Ljava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    move v2, v5

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public a(Lio/requery/sql/f;)V
    .locals 2

    .line 72
    iget-object v0, p0, Lio/requery/sql/f;->dHG:Ljava/util/ArrayList;

    iget-object v1, p1, Lio/requery/sql/f;->dHG:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 73
    iget-object v0, p0, Lio/requery/sql/f;->dHH:Ljava/util/ArrayList;

    iget-object p1, p1, Lio/requery/sql/f;->dHH:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public c(Lio/requery/query/l;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/query/l<",
            "TV;>;TV;)V"
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lio/requery/sql/f;->dHG:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 52
    iget-object p1, p0, Lio/requery/sql/f;->dHH:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public clear()V
    .locals 1

    .line 77
    iget-object v0, p0, Lio/requery/sql/f;->dHG:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 78
    iget-object v0, p0, Lio/requery/sql/f;->dHH:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public count()I
    .locals 1

    .line 64
    iget-object v0, p0, Lio/requery/sql/f;->dHG:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 83
    instance-of v0, p1, Lio/requery/sql/f;

    if-eqz v0, :cond_0

    .line 84
    check-cast p1, Lio/requery/sql/f;

    .line 85
    iget-object v0, p0, Lio/requery/sql/f;->dHH:Ljava/util/ArrayList;

    iget-object p1, p1, Lio/requery/sql/f;->dHH:Ljava/util/ArrayList;

    invoke-static {v0, p1}, Lio/requery/util/i;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public hashCode()I
    .locals 3

    const/4 v0, 0x1

    .line 92
    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Lio/requery/sql/f;->dHH:Ljava/util/ArrayList;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-static {v0}, Lio/requery/util/i;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 68
    invoke-virtual {p0}, Lio/requery/sql/f;->count()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method qK(I)Lio/requery/query/l;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lio/requery/query/l<",
            "*>;"
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lio/requery/sql/f;->dHG:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/query/l;

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 98
    :goto_0
    iget-object v2, p0, Lio/requery/sql/f;->dHH:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 99
    invoke-virtual {p0, v1}, Lio/requery/sql/f;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    if-lez v1, :cond_0

    const-string v3, ", "

    .line 101
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    :cond_0
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const-string v1, "]"

    .line 105
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method valueAt(I)Ljava/lang/Object;
    .locals 1

    .line 60
    iget-object v0, p0, Lio/requery/sql/f;->dHH:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

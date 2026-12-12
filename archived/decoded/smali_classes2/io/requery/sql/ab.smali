.class Lio/requery/sql/ab;
.super Lio/requery/query/d;
.source "GeneratedKeyResult.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/requery/query/d<",
        "Lio/requery/query/au;",
        ">;"
    }
.end annotation


# instance fields
.field private final dGK:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "+",
            "Lio/requery/query/l<",
            "*>;>;"
        }
    .end annotation
.end field

.field private final dIb:Ljava/sql/Connection;

.field private final dJh:Lio/requery/sql/ay;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/sql/ay<",
            "Lio/requery/query/au;",
            ">;"
        }
    .end annotation
.end field

.field private final dJi:Ljava/sql/ResultSet;


# direct methods
.method constructor <init>(Lio/requery/sql/bb;Ljava/util/Set;Ljava/sql/Connection;Ljava/sql/ResultSet;Ljava/lang/Integer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/bb;",
            "Ljava/util/Set<",
            "+",
            "Lio/requery/query/l<",
            "*>;>;",
            "Ljava/sql/Connection;",
            "Ljava/sql/ResultSet;",
            "Ljava/lang/Integer;",
            ")V"
        }
    .end annotation

    .line 41
    invoke-direct {p0, p5}, Lio/requery/query/d;-><init>(Ljava/lang/Integer;)V

    .line 42
    iput-object p4, p0, Lio/requery/sql/ab;->dJi:Ljava/sql/ResultSet;

    .line 43
    iput-object p3, p0, Lio/requery/sql/ab;->dIb:Ljava/sql/Connection;

    .line 44
    iput-object p2, p0, Lio/requery/sql/ab;->dGK:Ljava/util/Set;

    .line 45
    new-instance p2, Lio/requery/sql/bp;

    invoke-direct {p2, p1}, Lio/requery/sql/bp;-><init>(Lio/requery/sql/bb;)V

    iput-object p2, p0, Lio/requery/sql/ab;->dJh:Lio/requery/sql/ay;

    return-void
.end method


# virtual methods
.method public cl(II)Lio/requery/util/d;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Lio/requery/util/d<",
            "Lio/requery/query/au;",
            ">;"
        }
    .end annotation

    .line 50
    new-instance p1, Lio/requery/sql/az;

    iget-object v1, p0, Lio/requery/sql/ab;->dJh:Lio/requery/sql/ay;

    iget-object v2, p0, Lio/requery/sql/ab;->dJi:Ljava/sql/ResultSet;

    iget-object v3, p0, Lio/requery/sql/ab;->dGK:Ljava/util/Set;

    const/4 v4, 0x1

    const/4 v5, 0x1

    move-object v0, p1

    invoke-direct/range {v0 .. v5}, Lio/requery/sql/az;-><init>(Lio/requery/sql/ay;Ljava/sql/ResultSet;Ljava/util/Set;ZZ)V

    return-object p1
.end method

.method public close()V
    .locals 1

    .line 55
    invoke-super {p0}, Lio/requery/query/d;->close()V

    .line 57
    :try_start_0
    iget-object v0, p0, Lio/requery/sql/ab;->dIb:Ljava/sql/Connection;

    invoke-interface {v0}, Ljava/sql/Connection;->close()V
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

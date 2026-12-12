.class public Ldef/bsq;
.super Ldef/bsi;
.source "SQLServer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bsq$a;,
        Ldef/bsq$d;,
        Ldef/bsq$b;,
        Ldef/bsq$e;,
        Ldef/bsq$c;
    }
.end annotation


# instance fields
.field private final dKP:Lio/requery/sql/aa;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 53
    invoke-direct {p0}, Ldef/bsi;-><init>()V

    .line 54
    new-instance v0, Ldef/bsq$b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/bsq$b;-><init>(Ldef/bsq$1;)V

    iput-object v0, p0, Ldef/bsq;->dKP:Lio/requery/sql/aa;

    return-void
.end method


# virtual methods
.method public aKE()Lio/requery/sql/aa;
    .locals 1

    .line 71
    iget-object v0, p0, Ldef/bsq;->dKP:Lio/requery/sql/aa;

    return-object v0
.end method

.method public aKF()Ldef/bru;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bru<",
            "Lio/requery/query/element/h;",
            ">;"
        }
    .end annotation

    .line 76
    new-instance v0, Ldef/bsq$d;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/bsq$d;-><init>(Ldef/bsq$1;)V

    return-object v0
.end method

.method public aKG()Ldef/bru;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bru<",
            "Ljava/util/Map<",
            "Lio/requery/query/l<",
            "*>;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .line 81
    new-instance v0, Ldef/bsq$c;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/bsq$c;-><init>(Ldef/bsq$1;)V

    return-object v0
.end method

.method public aKH()Ldef/bru;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bru<",
            "Lio/requery/query/element/j;",
            ">;"
        }
    .end annotation

    .line 86
    new-instance v0, Ldef/bsq$e;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ldef/bsq$e;-><init>(Ldef/bsq;Ldef/bsq$1;)V

    return-object v0
.end method

.method public aKz()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public b(Lio/requery/sql/ak;)V
    .locals 2

    .line 59
    invoke-super {p0, p1}, Ldef/bsi;->b(Lio/requery/sql/ak;)V

    .line 60
    new-instance v0, Ldef/bsq$a;

    invoke-direct {v0}, Ldef/bsq$a;-><init>()V

    const/16 v1, 0x10

    invoke-interface {p1, v1, v0}, Lio/requery/sql/ak;->a(ILio/requery/sql/z;)Lio/requery/sql/ak;

    .line 61
    new-instance v0, Ldef/bqo$b;

    const-string v1, "getutcdate"

    invoke-direct {v0, v1}, Ldef/bqo$b;-><init>(Ljava/lang/String;)V

    const-class v1, Ldef/bqs;

    invoke-interface {p1, v0, v1}, Lio/requery/sql/ak;->a(Ldef/bqo$b;Ljava/lang/Class;)Lio/requery/sql/ak;

    return-void
.end method

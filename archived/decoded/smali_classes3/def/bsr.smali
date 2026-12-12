.class public Ldef/bsr;
.super Ldef/bsi;
.source "SQLite.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bsr$a;,
        Ldef/bsr$b;
    }
.end annotation


# instance fields
.field private final dKU:Lio/requery/sql/b;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 51
    invoke-direct {p0}, Ldef/bsi;-><init>()V

    .line 52
    new-instance v0, Lio/requery/sql/b;

    const-string v1, "autoincrement"

    invoke-direct {v0, v1}, Lio/requery/sql/b;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ldef/bsr;->dKU:Lio/requery/sql/b;

    return-void
.end method


# virtual methods
.method public aKB()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public aKD()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public aKE()Lio/requery/sql/aa;
    .locals 1

    .line 75
    iget-object v0, p0, Ldef/bsr;->dKU:Lio/requery/sql/b;

    return-object v0
.end method

.method public synthetic aKF()Ldef/bru;
    .locals 1

    .line 47
    invoke-virtual {p0}, Ldef/bsr;->aLc()Ldef/brx;

    move-result-object v0

    return-object v0
.end method

.method public aKG()Ldef/bru;
    .locals 1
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

    .line 85
    new-instance v0, Ldef/bsr$a;

    invoke-direct {v0}, Ldef/bsr$a;-><init>()V

    return-object v0
.end method

.method public aKy()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public aLc()Ldef/brx;
    .locals 1

    .line 80
    new-instance v0, Ldef/brx;

    invoke-direct {v0}, Ldef/brx;-><init>()V

    return-object v0
.end method

.method public b(Lio/requery/sql/ak;)V
    .locals 3

    .line 57
    invoke-super {p0, p1}, Ldef/bsi;->b(Lio/requery/sql/ak;)V

    .line 58
    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    new-instance v1, Ldef/bsr$b;

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-direct {v1, v2}, Ldef/bsr$b;-><init>(Ljava/lang/Class;)V

    invoke-interface {p1, v0, v1}, Lio/requery/sql/ak;->a(Ljava/lang/Class;Lio/requery/sql/z;)Lio/requery/sql/ak;

    .line 59
    const-class v0, Ljava/lang/Long;

    new-instance v1, Ldef/bsr$b;

    const-class v2, Ljava/lang/Long;

    invoke-direct {v1, v2}, Ldef/bsr$b;-><init>(Ljava/lang/Class;)V

    invoke-interface {p1, v0, v1}, Lio/requery/sql/ak;->a(Ljava/lang/Class;Lio/requery/sql/z;)Lio/requery/sql/ak;

    .line 60
    new-instance v0, Ldef/bqo$b;

    const-string v1, "date(\'now\')"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ldef/bqo$b;-><init>(Ljava/lang/String;Z)V

    const-class v1, Ldef/bqs;

    invoke-interface {p1, v0, v1}, Lio/requery/sql/ak;->a(Ldef/bqo$b;Ljava/lang/Class;)Lio/requery/sql/ak;

    return-void
.end method

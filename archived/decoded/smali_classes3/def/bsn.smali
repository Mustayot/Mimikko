.class public Ldef/bsn;
.super Ljava/lang/Object;
.source "PlatformDelegate.java"

# interfaces
.implements Lio/requery/sql/aq;


# instance fields
.field private final platform:Lio/requery/sql/aq;


# direct methods
.method public constructor <init>(Ljava/sql/Connection;)V
    .locals 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Ldef/bso;

    invoke-direct {v0}, Ldef/bso;-><init>()V

    invoke-virtual {v0, p1}, Ldef/bso;->a(Ljava/sql/Connection;)Lio/requery/sql/aq;

    move-result-object p1

    iput-object p1, p0, Ldef/bsn;->platform:Lio/requery/sql/aq;

    return-void
.end method


# virtual methods
.method public aKA()Z
    .locals 1

    .line 72
    iget-object v0, p0, Ldef/bsn;->platform:Lio/requery/sql/aq;

    invoke-interface {v0}, Lio/requery/sql/aq;->aKA()Z

    move-result v0

    return v0
.end method

.method public aKB()Z
    .locals 1

    .line 67
    iget-object v0, p0, Ldef/bsn;->platform:Lio/requery/sql/aq;

    invoke-interface {v0}, Lio/requery/sql/aq;->aKB()Z

    move-result v0

    return v0
.end method

.method public aKC()Z
    .locals 1

    .line 77
    iget-object v0, p0, Ldef/bsn;->platform:Lio/requery/sql/aq;

    invoke-interface {v0}, Lio/requery/sql/aq;->aKC()Z

    move-result v0

    return v0
.end method

.method public aKD()Z
    .locals 1

    .line 82
    iget-object v0, p0, Ldef/bsn;->platform:Lio/requery/sql/aq;

    invoke-interface {v0}, Lio/requery/sql/aq;->aKD()Z

    move-result v0

    return v0
.end method

.method public aKE()Lio/requery/sql/aa;
    .locals 1

    .line 87
    iget-object v0, p0, Ldef/bsn;->platform:Lio/requery/sql/aq;

    invoke-interface {v0}, Lio/requery/sql/aq;->aKE()Lio/requery/sql/aa;

    move-result-object v0

    return-object v0
.end method

.method public aKF()Ldef/bru;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bru<",
            "Lio/requery/query/element/h;",
            ">;"
        }
    .end annotation

    .line 92
    iget-object v0, p0, Ldef/bsn;->platform:Lio/requery/sql/aq;

    invoke-interface {v0}, Lio/requery/sql/aq;->aKF()Ldef/bru;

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

    .line 102
    iget-object v0, p0, Ldef/bsn;->platform:Lio/requery/sql/aq;

    invoke-interface {v0}, Lio/requery/sql/aq;->aKG()Ldef/bru;

    move-result-object v0

    return-object v0
.end method

.method public aKH()Ldef/bru;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bru<",
            "Lio/requery/query/element/j;",
            ">;"
        }
    .end annotation

    .line 107
    iget-object v0, p0, Ldef/bsn;->platform:Lio/requery/sql/aq;

    invoke-interface {v0}, Lio/requery/sql/aq;->aKH()Ldef/bru;

    move-result-object v0

    return-object v0
.end method

.method public aKI()Lio/requery/sql/bt;
    .locals 1

    .line 97
    iget-object v0, p0, Ldef/bsn;->platform:Lio/requery/sql/aq;

    invoke-interface {v0}, Lio/requery/sql/aq;->aKI()Lio/requery/sql/bt;

    move-result-object v0

    return-object v0
.end method

.method public aKx()Z
    .locals 1

    .line 57
    iget-object v0, p0, Ldef/bsn;->platform:Lio/requery/sql/aq;

    invoke-interface {v0}, Lio/requery/sql/aq;->aKx()Z

    move-result v0

    return v0
.end method

.method public aKy()Z
    .locals 1

    .line 62
    iget-object v0, p0, Ldef/bsn;->platform:Lio/requery/sql/aq;

    invoke-interface {v0}, Lio/requery/sql/aq;->aKy()Z

    move-result v0

    return v0
.end method

.method public aKz()Z
    .locals 1

    .line 52
    iget-object v0, p0, Ldef/bsn;->platform:Lio/requery/sql/aq;

    invoke-interface {v0}, Lio/requery/sql/aq;->aKz()Z

    move-result v0

    return v0
.end method

.method public b(Lio/requery/sql/ak;)V
    .locals 1

    .line 47
    iget-object v0, p0, Ldef/bsn;->platform:Lio/requery/sql/aq;

    invoke-interface {v0, p1}, Lio/requery/sql/aq;->b(Lio/requery/sql/ak;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 112
    iget-object v0, p0, Ldef/bsn;->platform:Lio/requery/sql/aq;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

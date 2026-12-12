.class public Ldef/bsl;
.super Ldef/bsi;
.source "MySQL.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bsl$a;
    }
.end annotation


# instance fields
.field private final dKU:Lio/requery/sql/b;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 48
    invoke-direct {p0}, Ldef/bsi;-><init>()V

    .line 49
    new-instance v0, Lio/requery/sql/b;

    invoke-direct {v0}, Lio/requery/sql/b;-><init>()V

    iput-object v0, p0, Ldef/bsl;->dKU:Lio/requery/sql/b;

    return-void
.end method


# virtual methods
.method public aKB()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public aKE()Lio/requery/sql/aa;
    .locals 1

    .line 64
    iget-object v0, p0, Ldef/bsl;->dKU:Lio/requery/sql/b;

    return-object v0
.end method

.method public synthetic aKF()Ldef/bru;
    .locals 1

    .line 44
    invoke-virtual {p0}, Ldef/bsl;->aLc()Ldef/brx;

    move-result-object v0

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

    .line 74
    new-instance v0, Ldef/bsl$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/bsl$a;-><init>(Ldef/bsl$1;)V

    return-object v0
.end method

.method public aLc()Ldef/brx;
    .locals 1

    .line 69
    new-instance v0, Ldef/brx;

    invoke-direct {v0}, Ldef/brx;-><init>()V

    return-object v0
.end method

.method public b(Lio/requery/sql/ak;)V
    .locals 2

    .line 54
    new-instance v0, Ldef/bqo$b;

    const-string v1, "rand"

    invoke-direct {v0, v1}, Ldef/bqo$b;-><init>(Ljava/lang/String;)V

    const-class v1, Ldef/bqt;

    invoke-interface {p1, v0, v1}, Lio/requery/sql/ak;->a(Ldef/bqo$b;Ljava/lang/Class;)Lio/requery/sql/ak;

    return-void
.end method

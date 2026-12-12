.class public Ldef/btk;
.super Lio/requery/sql/d;
.source "RealType.java"

# interfaces
.implements Ldef/btf;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/requery/sql/d<",
        "Ljava/lang/Double;",
        ">;",
        "Ldef/btf;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x7

    .line 30
    invoke-direct {p0, p1, v0}, Lio/requery/sql/d;-><init>(Ljava/lang/Class;I)V

    return-void
.end method


# virtual methods
.method public a(Ljava/sql/PreparedStatement;ID)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 51
    invoke-interface {p1, p2, p3, p4}, Ljava/sql/PreparedStatement;->setDouble(ID)V

    return-void
.end method

.method public synthetic aJC()Ljava/lang/Object;
    .locals 1

    .line 27
    invoke-virtual {p0}, Ldef/btk;->aJE()Lio/requery/sql/Keyword;

    move-result-object v0

    return-object v0
.end method

.method public aJE()Lio/requery/sql/Keyword;
    .locals 1

    .line 40
    sget-object v0, Lio/requery/sql/Keyword;->REAL:Lio/requery/sql/Keyword;

    return-object v0
.end method

.method public synthetic b(Ljava/sql/ResultSet;I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 27
    invoke-virtual {p0, p1, p2}, Ldef/btk;->x(Ljava/sql/ResultSet;I)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public i(Ljava/sql/ResultSet;I)D
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 45
    invoke-interface {p1, p2}, Ljava/sql/ResultSet;->getDouble(I)D

    move-result-wide p1

    return-wide p1
.end method

.method public x(Ljava/sql/ResultSet;I)Ljava/lang/Double;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 35
    invoke-interface {p1, p2}, Ljava/sql/ResultSet;->getDouble(I)D

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

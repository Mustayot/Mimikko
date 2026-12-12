.class Ldef/bsr$b;
.super Lio/requery/sql/d;
.source "SQLite.java"

# interfaces
.implements Ldef/bti;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bsr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/requery/sql/d<",
        "Ljava/lang/Long;",
        ">;",
        "Ldef/bti;"
    }
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x4

    .line 98
    invoke-direct {p0, p1, v0}, Lio/requery/sql/d;-><init>(Ljava/lang/Class;I)V

    return-void
.end method


# virtual methods
.method public a(Ljava/sql/PreparedStatement;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 119
    invoke-interface {p1, p2, p3, p4}, Ljava/sql/PreparedStatement;->setLong(IJ)V

    return-void
.end method

.method public synthetic aJC()Ljava/lang/Object;
    .locals 1

    .line 95
    invoke-virtual {p0}, Ldef/bsr$b;->aJE()Lio/requery/sql/Keyword;

    move-result-object v0

    return-object v0
.end method

.method public aJE()Lio/requery/sql/Keyword;
    .locals 1

    .line 108
    sget-object v0, Lio/requery/sql/Keyword;->INTEGER:Lio/requery/sql/Keyword;

    return-object v0
.end method

.method public synthetic b(Ljava/sql/ResultSet;I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 95
    invoke-virtual {p0, p1, p2}, Ldef/bsr$b;->m(Ljava/sql/ResultSet;I)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public g(Ljava/sql/ResultSet;I)J
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 113
    invoke-interface {p1, p2}, Ljava/sql/ResultSet;->getLong(I)J

    move-result-wide p1

    return-wide p1
.end method

.method public m(Ljava/sql/ResultSet;I)Ljava/lang/Long;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 103
    invoke-interface {p1, p2}, Ljava/sql/ResultSet;->getLong(I)J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

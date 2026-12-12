.class public Ldef/btq;
.super Lio/requery/sql/d;
.source "VarCharType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/requery/sql/d<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 29
    const-class v0, Ljava/lang/String;

    const/16 v1, 0xc

    invoke-direct {p0, v0, v1}, Lio/requery/sql/d;-><init>(Ljava/lang/Class;I)V

    return-void
.end method


# virtual methods
.method public C(Ljava/sql/ResultSet;I)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 39
    invoke-interface {p1, p2}, Ljava/sql/ResultSet;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public synthetic a(Ljava/sql/ResultSet;I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 26
    invoke-virtual {p0, p1, p2}, Ldef/btq;->C(Ljava/sql/ResultSet;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public aJA()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public aJB()Ljava/lang/Integer;
    .locals 1

    const/16 v0, 0xff

    .line 54
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public synthetic aJC()Ljava/lang/Object;
    .locals 1

    .line 26
    invoke-virtual {p0}, Ldef/btq;->aJE()Lio/requery/sql/Keyword;

    move-result-object v0

    return-object v0
.end method

.method public aJE()Lio/requery/sql/Keyword;
    .locals 1

    .line 44
    sget-object v0, Lio/requery/sql/Keyword;->VARCHAR:Lio/requery/sql/Keyword;

    return-object v0
.end method

.method public synthetic b(Ljava/sql/ResultSet;I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 26
    invoke-virtual {p0, p1, p2}, Ldef/btq;->w(Ljava/sql/ResultSet;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public w(Ljava/sql/ResultSet;I)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 34
    invoke-interface {p1, p2}, Ljava/sql/ResultSet;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

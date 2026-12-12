.class public Ldef/btm;
.super Lio/requery/sql/d;
.source "TimeStampType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/requery/sql/d<",
        "Ljava/sql/Timestamp;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 30
    const-class v0, Ljava/sql/Timestamp;

    const/16 v1, 0x5d

    invoke-direct {p0, v0, v1}, Lio/requery/sql/d;-><init>(Ljava/lang/Class;I)V

    return-void
.end method


# virtual methods
.method public synthetic aJC()Ljava/lang/Object;
    .locals 1

    .line 27
    invoke-virtual {p0}, Ldef/btm;->aJE()Lio/requery/sql/Keyword;

    move-result-object v0

    return-object v0
.end method

.method public aJE()Lio/requery/sql/Keyword;
    .locals 1

    .line 40
    sget-object v0, Lio/requery/sql/Keyword;->TIMESTAMP:Lio/requery/sql/Keyword;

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
    invoke-virtual {p0, p1, p2}, Ldef/btm;->z(Ljava/sql/ResultSet;I)Ljava/sql/Timestamp;

    move-result-object p1

    return-object p1
.end method

.method public z(Ljava/sql/ResultSet;I)Ljava/sql/Timestamp;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 35
    invoke-interface {p1, p2}, Ljava/sql/ResultSet;->getTimestamp(I)Ljava/sql/Timestamp;

    move-result-object p1

    return-object p1
.end method

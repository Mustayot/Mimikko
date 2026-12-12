.class public Ldef/btp;
.super Lio/requery/sql/d;
.source "VarBinaryType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/requery/sql/d<",
        "[B>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 29
    const-class v0, [B

    const/4 v1, -0x3

    invoke-direct {p0, v0, v1}, Lio/requery/sql/d;-><init>(Ljava/lang/Class;I)V

    return-void
.end method


# virtual methods
.method public aJA()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public synthetic aJC()Ljava/lang/Object;
    .locals 1

    .line 26
    invoke-virtual {p0}, Ldef/btp;->aJE()Lio/requery/sql/Keyword;

    move-result-object v0

    return-object v0
.end method

.method public aJE()Lio/requery/sql/Keyword;
    .locals 1

    .line 39
    sget-object v0, Lio/requery/sql/Keyword;->VARBINARY:Lio/requery/sql/Keyword;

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
    invoke-virtual {p0, p1, p2}, Ldef/btp;->n(Ljava/sql/ResultSet;I)[B

    move-result-object p1

    return-object p1
.end method

.method public n(Ljava/sql/ResultSet;I)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 34
    invoke-interface {p1, p2}, Ljava/sql/ResultSet;->getBytes(I)[B

    move-result-object p1

    return-object p1
.end method

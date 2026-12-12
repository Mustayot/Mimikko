.class Ldef/bsm$c;
.super Lio/requery/sql/c;
.source "Oracle.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bsm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/requery/sql/c<",
        "[B>;"
    }
.end annotation


# direct methods
.method constructor <init>(I)V
    .locals 1

    .line 111
    const-class v0, [B

    invoke-direct {p0, v0, p1}, Lio/requery/sql/c;-><init>(Ljava/lang/Class;I)V

    return-void
.end method


# virtual methods
.method public synthetic a(Ljava/sql/ResultSet;I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 108
    invoke-virtual {p0, p1, p2}, Ldef/bsm$c;->j(Ljava/sql/ResultSet;I)[B

    move-result-object p1

    return-object p1
.end method

.method public aJA()Z
    .locals 2

    .line 116
    invoke-virtual {p0}, Ldef/bsm$c;->aJz()I

    move-result v0

    const/4 v1, -0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public synthetic aJC()Ljava/lang/Object;
    .locals 1

    .line 108
    invoke-virtual {p0}, Ldef/bsm$c;->getIdentifier()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getIdentifier()Ljava/lang/String;
    .locals 1

    const-string v0, "raw"

    return-object v0
.end method

.method public j(Ljava/sql/ResultSet;I)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 126
    invoke-interface {p1, p2}, Ljava/sql/ResultSet;->getBytes(I)[B

    move-result-object p2

    .line 127
    invoke-interface {p1}, Ljava/sql/ResultSet;->wasNull()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    return-object p2
.end method

.class Ldef/bsp$b;
.super Lio/requery/sql/c;
.source "PostgresSQL.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bsp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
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

    .line 134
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

    .line 131
    invoke-virtual {p0, p1, p2}, Ldef/bsp$b;->j(Ljava/sql/ResultSet;I)[B

    move-result-object p1

    return-object p1
.end method

.method public synthetic aJC()Ljava/lang/Object;
    .locals 1

    .line 131
    invoke-virtual {p0}, Ldef/bsp$b;->getIdentifier()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getIdentifier()Ljava/lang/String;
    .locals 1

    const-string v0, "bytea"

    return-object v0
.end method

.method public j(Ljava/sql/ResultSet;I)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 144
    invoke-interface {p1, p2}, Ljava/sql/ResultSet;->getBytes(I)[B

    move-result-object p2

    .line 145
    invoke-interface {p1}, Ljava/sql/ResultSet;->wasNull()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p2, 0x0

    :cond_0
    return-object p2
.end method

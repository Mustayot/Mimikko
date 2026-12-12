.class Ldef/bsp$e;
.super Lio/requery/sql/c;
.source "PostgresSQL.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bsp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "e"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/requery/sql/c<",
        "Ljava/util/UUID;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 2

    .line 152
    const-class v0, Ljava/util/UUID;

    const/16 v1, 0x7d0

    invoke-direct {p0, v0, v1}, Lio/requery/sql/c;-><init>(Ljava/lang/Class;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Ljava/sql/PreparedStatement;ILjava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 149
    check-cast p3, Ljava/util/UUID;

    invoke-virtual {p0, p1, p2, p3}, Ldef/bsp$e;->a(Ljava/sql/PreparedStatement;ILjava/util/UUID;)V

    return-void
.end method

.method public a(Ljava/sql/PreparedStatement;ILjava/util/UUID;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 163
    invoke-interface {p1, p2, p3}, Ljava/sql/PreparedStatement;->setObject(ILjava/lang/Object;)V

    return-void
.end method

.method public synthetic aJC()Ljava/lang/Object;
    .locals 1

    .line 149
    invoke-virtual {p0}, Ldef/bsp$e;->getIdentifier()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getIdentifier()Ljava/lang/String;
    .locals 1

    const-string v0, "uuid"

    return-object v0
.end method

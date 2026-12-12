.class Ldef/bsp$a;
.super Lio/requery/sql/c;
.source "PostgresSQL.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bsp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/requery/sql/c<",
        "Ljava/sql/Blob;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 2

    .line 107
    const-class v0, Ljava/sql/Blob;

    const/4 v1, -0x3

    invoke-direct {p0, v0, v1}, Lio/requery/sql/c;-><init>(Ljava/lang/Class;I)V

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

    .line 104
    invoke-virtual {p0, p1, p2}, Ldef/bsp$a;->l(Ljava/sql/ResultSet;I)Ljava/sql/Blob;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic a(Ljava/sql/PreparedStatement;ILjava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 104
    check-cast p3, Ljava/sql/Blob;

    invoke-virtual {p0, p1, p2, p3}, Ldef/bsp$a;->a(Ljava/sql/PreparedStatement;ILjava/sql/Blob;)V

    return-void
.end method

.method public a(Ljava/sql/PreparedStatement;ILjava/sql/Blob;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    if-nez p3, :cond_0

    const/4 p3, -0x3

    .line 124
    invoke-interface {p1, p2, p3}, Ljava/sql/PreparedStatement;->setNull(II)V

    goto :goto_0

    .line 126
    :cond_0
    invoke-interface {p3}, Ljava/sql/Blob;->getBinaryStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-interface {p3}, Ljava/sql/Blob;->length()J

    move-result-wide v1

    invoke-interface {p1, p2, v0, v1, v2}, Ljava/sql/PreparedStatement;->setBinaryStream(ILjava/io/InputStream;J)V

    :goto_0
    return-void
.end method

.method public synthetic aJC()Ljava/lang/Object;
    .locals 1

    .line 104
    invoke-virtual {p0}, Ldef/bsp$a;->getIdentifier()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getIdentifier()Ljava/lang/String;
    .locals 1

    const-string v0, "bytea"

    return-object v0
.end method

.method public l(Ljava/sql/ResultSet;I)Ljava/sql/Blob;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 117
    invoke-interface {p1, p2}, Ljava/sql/ResultSet;->getBytes(I)[B

    move-result-object p2

    .line 118
    invoke-interface {p1}, Ljava/sql/ResultSet;->wasNull()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    new-instance p1, Ljavax/sql/rowset/serial/SerialBlob;

    invoke-direct {p1, p2}, Ljavax/sql/rowset/serial/SerialBlob;-><init>([B)V

    :goto_0
    return-object p1
.end method

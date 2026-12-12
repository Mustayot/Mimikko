.class Ldef/bsq$a;
.super Lio/requery/sql/c;
.source "SQLServer.java"

# interfaces
.implements Ldef/btd;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bsq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/requery/sql/c<",
        "Ljava/lang/Boolean;",
        ">;",
        "Ldef/btd;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 2

    .line 161
    const-class v0, Ljava/lang/Boolean;

    const/4 v1, -0x7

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

    .line 158
    invoke-virtual {p0, p1, p2}, Ldef/bsq$a;->k(Ljava/sql/ResultSet;I)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/sql/PreparedStatement;IZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 183
    invoke-interface {p1, p2, p3}, Ljava/sql/PreparedStatement;->setBoolean(IZ)V

    return-void
.end method

.method public aJC()Ljava/lang/Object;
    .locals 1

    const-string v0, "bit"

    return-object v0
.end method

.method public c(Ljava/sql/ResultSet;I)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 177
    invoke-interface {p1, p2}, Ljava/sql/ResultSet;->getBoolean(I)Z

    move-result p1

    return p1
.end method

.method public k(Ljava/sql/ResultSet;I)Ljava/lang/Boolean;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 171
    invoke-interface {p1, p2}, Ljava/sql/ResultSet;->getBoolean(I)Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    .line 172
    invoke-interface {p1}, Ljava/sql/ResultSet;->wasNull()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p2, 0x0

    :cond_0
    return-object p2
.end method

.class Ldef/bsh$a;
.super Lio/requery/sql/c;
.source "Derby.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bsh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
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

    .line 39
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

    .line 36
    invoke-virtual {p0, p1, p2}, Ldef/bsh$a;->j(Ljava/sql/ResultSet;I)[B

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

    const/16 v0, 0x20

    .line 49
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public aJC()Ljava/lang/Object;
    .locals 1

    .line 54
    invoke-virtual {p0}, Ldef/bsh$a;->aJz()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 60
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    :pswitch_0
    const-string v0, "char"

    return-object v0

    .line 58
    :pswitch_1
    sget-object v0, Lio/requery/sql/Keyword;->VARCHAR:Lio/requery/sql/Keyword;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch -0x3
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public aJD()Ljava/lang/String;
    .locals 1

    const-string v0, "for bit data"

    return-object v0
.end method

.method public j(Ljava/sql/ResultSet;I)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 71
    invoke-interface {p1, p2}, Ljava/sql/ResultSet;->getBytes(I)[B

    move-result-object p2

    .line 72
    invoke-interface {p1}, Ljava/sql/ResultSet;->wasNull()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p2, 0x0

    :cond_0
    return-object p2
.end method

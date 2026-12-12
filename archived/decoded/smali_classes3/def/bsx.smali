.class public Ldef/bsx;
.super Lio/requery/sql/d;
.source "DateType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/requery/sql/d<",
        "Ljava/sql/Date;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 31
    const-class v0, Ljava/sql/Date;

    const/16 v1, 0x5b

    invoke-direct {p0, v0, v1}, Lio/requery/sql/d;-><init>(Ljava/lang/Class;I)V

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

    .line 28
    check-cast p3, Ljava/sql/Date;

    invoke-virtual {p0, p1, p2, p3}, Ldef/bsx;->a(Ljava/sql/PreparedStatement;ILjava/sql/Date;)V

    return-void
.end method

.method public a(Ljava/sql/PreparedStatement;ILjava/sql/Date;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 42
    invoke-virtual {p0}, Ldef/bsx;->aJz()I

    move-result v0

    if-nez p3, :cond_0

    .line 44
    invoke-interface {p1, p2, v0}, Ljava/sql/PreparedStatement;->setNull(II)V

    goto :goto_0

    .line 46
    :cond_0
    invoke-interface {p1, p2, p3}, Ljava/sql/PreparedStatement;->setDate(ILjava/sql/Date;)V

    :goto_0
    return-void
.end method

.method public synthetic aJC()Ljava/lang/Object;
    .locals 1

    .line 28
    invoke-virtual {p0}, Ldef/bsx;->aJE()Lio/requery/sql/Keyword;

    move-result-object v0

    return-object v0
.end method

.method public aJE()Lio/requery/sql/Keyword;
    .locals 1

    .line 52
    sget-object v0, Lio/requery/sql/Keyword;->DATE:Lio/requery/sql/Keyword;

    return-object v0
.end method

.method public synthetic b(Ljava/sql/ResultSet;I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 28
    invoke-virtual {p0, p1, p2}, Ldef/bsx;->r(Ljava/sql/ResultSet;I)Ljava/sql/Date;

    move-result-object p1

    return-object p1
.end method

.method public r(Ljava/sql/ResultSet;I)Ljava/sql/Date;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 36
    invoke-interface {p1, p2}, Ljava/sql/ResultSet;->getDate(I)Ljava/sql/Date;

    move-result-object p1

    return-object p1
.end method

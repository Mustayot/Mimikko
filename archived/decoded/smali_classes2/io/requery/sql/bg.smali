.class Lio/requery/sql/bg;
.super Lio/requery/sql/o;
.source "StatementCachingConnection.java"


# instance fields
.field private final dIt:Lio/requery/sql/at;


# direct methods
.method constructor <init>(Lio/requery/sql/at;Ljava/sql/Connection;)V
    .locals 0

    .line 29
    invoke-direct {p0, p2}, Lio/requery/sql/o;-><init>(Ljava/sql/Connection;)V

    .line 30
    iput-object p1, p0, Lio/requery/sql/bg;->dIt:Lio/requery/sql/at;

    return-void
.end method


# virtual methods
.method public prepareStatement(Ljava/lang/String;II)Ljava/sql/PreparedStatement;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 37
    invoke-virtual {p0}, Lio/requery/sql/bg;->getHoldability()I

    move-result v0

    invoke-virtual {p0, p1, p2, p3, v0}, Lio/requery/sql/bg;->prepareStatement(Ljava/lang/String;III)Ljava/sql/PreparedStatement;

    move-result-object p1

    return-object p1
.end method

.method public prepareStatement(Ljava/lang/String;III)Ljava/sql/PreparedStatement;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 45
    iget-object v0, p0, Lio/requery/sql/bg;->dIt:Lio/requery/sql/at;

    invoke-virtual {v0, p1}, Lio/requery/sql/at;->mC(Ljava/lang/String;)Ljava/sql/PreparedStatement;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 47
    invoke-interface {v0}, Ljava/sql/PreparedStatement;->getResultSetType()I

    move-result v1

    if-ne v1, p2, :cond_0

    .line 48
    invoke-interface {v0}, Ljava/sql/PreparedStatement;->getResultSetConcurrency()I

    move-result v1

    if-ne v1, p3, :cond_0

    .line 49
    invoke-interface {v0}, Ljava/sql/PreparedStatement;->getResultSetHoldability()I

    move-result v1

    if-ne v1, p4, :cond_0

    return-object v0

    .line 52
    :cond_0
    invoke-super {p0, p1, p2, p3, p4}, Lio/requery/sql/o;->prepareStatement(Ljava/lang/String;III)Ljava/sql/PreparedStatement;

    move-result-object p2

    .line 54
    iget-object p3, p0, Lio/requery/sql/bg;->dIt:Lio/requery/sql/at;

    invoke-virtual {p3, p1, p2}, Lio/requery/sql/at;->a(Ljava/lang/String;Ljava/sql/PreparedStatement;)Ljava/sql/PreparedStatement;

    move-result-object p1

    return-object p1
.end method

.class Lio/requery/sql/bh;
.super Ljava/lang/Object;
.source "StatementDelegate.java"

# interfaces
.implements Ljava/sql/Statement;


# instance fields
.field private final dDJ:Ljava/sql/Statement;


# direct methods
.method constructor <init>(Ljava/sql/Statement;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    return-void
.end method


# virtual methods
.method public aKS()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 235
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0}, Ljava/sql/Statement;->closeOnCompletion()V

    return-void
.end method

.method public aKT()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 240
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0}, Ljava/sql/Statement;->isCloseOnCompletion()Z

    move-result v0

    return v0
.end method

.method public addBatch(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 155
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0, p1}, Ljava/sql/Statement;->addBatch(Ljava/lang/String;)V

    return-void
.end method

.method public cancel()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 85
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0}, Ljava/sql/Statement;->cancel()V

    return-void
.end method

.method public clearBatch()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 160
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0}, Ljava/sql/Statement;->clearBatch()V

    return-void
.end method

.method public clearWarnings()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 95
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0}, Ljava/sql/Statement;->clearWarnings()V

    return-void
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 45
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0}, Ljava/sql/Statement;->close()V

    return-void
.end method

.method public execute(Ljava/lang/String;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 105
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0, p1}, Ljava/sql/Statement;->execute(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public execute(Ljava/lang/String;I)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 200
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0, p1, p2}, Ljava/sql/Statement;->execute(Ljava/lang/String;I)Z

    move-result p1

    return p1
.end method

.method public execute(Ljava/lang/String;[I)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 205
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0, p1, p2}, Ljava/sql/Statement;->execute(Ljava/lang/String;[I)Z

    move-result p1

    return p1
.end method

.method public execute(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 210
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0, p1, p2}, Ljava/sql/Statement;->execute(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public executeBatch()[I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 165
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0}, Ljava/sql/Statement;->executeBatch()[I

    move-result-object v0

    return-object v0
.end method

.method public executeQuery(Ljava/lang/String;)Ljava/sql/ResultSet;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 35
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0, p1}, Ljava/sql/Statement;->executeQuery(Ljava/lang/String;)Ljava/sql/ResultSet;

    move-result-object p1

    return-object p1
.end method

.method public executeUpdate(Ljava/lang/String;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 40
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0, p1}, Ljava/sql/Statement;->executeUpdate(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public executeUpdate(Ljava/lang/String;I)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 185
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0, p1, p2}, Ljava/sql/Statement;->executeUpdate(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public executeUpdate(Ljava/lang/String;[I)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 190
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0, p1, p2}, Ljava/sql/Statement;->executeUpdate(Ljava/lang/String;[I)I

    move-result p1

    return p1
.end method

.method public executeUpdate(Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 195
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0, p1, p2}, Ljava/sql/Statement;->executeUpdate(Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public getConnection()Ljava/sql/Connection;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 170
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0}, Ljava/sql/Statement;->getConnection()Ljava/sql/Connection;

    move-result-object v0

    return-object v0
.end method

.method public getFetchDirection()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 130
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0}, Ljava/sql/Statement;->getFetchDirection()I

    move-result v0

    return v0
.end method

.method public getFetchSize()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 140
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0}, Ljava/sql/Statement;->getFetchSize()I

    move-result v0

    return v0
.end method

.method public getGeneratedKeys()Ljava/sql/ResultSet;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 180
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0}, Ljava/sql/Statement;->getGeneratedKeys()Ljava/sql/ResultSet;

    move-result-object v0

    return-object v0
.end method

.method public getMaxFieldSize()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 50
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0}, Ljava/sql/Statement;->getMaxFieldSize()I

    move-result v0

    return v0
.end method

.method public getMaxRows()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 60
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0}, Ljava/sql/Statement;->getMaxRows()I

    move-result v0

    return v0
.end method

.method public getMoreResults()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 120
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0}, Ljava/sql/Statement;->getMoreResults()Z

    move-result v0

    return v0
.end method

.method public getMoreResults(I)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 175
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0, p1}, Ljava/sql/Statement;->getMoreResults(I)Z

    move-result p1

    return p1
.end method

.method public getQueryTimeout()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0}, Ljava/sql/Statement;->getQueryTimeout()I

    move-result v0

    return v0
.end method

.method public getResultSet()Ljava/sql/ResultSet;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 110
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0}, Ljava/sql/Statement;->getResultSet()Ljava/sql/ResultSet;

    move-result-object v0

    return-object v0
.end method

.method public getResultSetConcurrency()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 145
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0}, Ljava/sql/Statement;->getResultSetConcurrency()I

    move-result v0

    return v0
.end method

.method public getResultSetHoldability()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 215
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0}, Ljava/sql/Statement;->getResultSetHoldability()I

    move-result v0

    return v0
.end method

.method public getResultSetType()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 150
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0}, Ljava/sql/Statement;->getResultSetType()I

    move-result v0

    return v0
.end method

.method public getUpdateCount()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 115
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0}, Ljava/sql/Statement;->getUpdateCount()I

    move-result v0

    return v0
.end method

.method public getWarnings()Ljava/sql/SQLWarning;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 90
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0}, Ljava/sql/Statement;->getWarnings()Ljava/sql/SQLWarning;

    move-result-object v0

    return-object v0
.end method

.method public isClosed()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 220
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0}, Ljava/sql/Statement;->isClosed()Z

    move-result v0

    return v0
.end method

.method public isPoolable()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 230
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0}, Ljava/sql/Statement;->isPoolable()Z

    move-result v0

    return v0
.end method

.method public isWrapperFor(Ljava/lang/Class;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 250
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0, p1}, Ljava/sql/Statement;->isWrapperFor(Ljava/lang/Class;)Z

    move-result p1

    return p1
.end method

.method public setCursorName(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 100
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0, p1}, Ljava/sql/Statement;->setCursorName(Ljava/lang/String;)V

    return-void
.end method

.method public setEscapeProcessing(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 70
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0, p1}, Ljava/sql/Statement;->setEscapeProcessing(Z)V

    return-void
.end method

.method public setFetchDirection(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 125
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0, p1}, Ljava/sql/Statement;->setFetchDirection(I)V

    return-void
.end method

.method public setFetchSize(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 135
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0, p1}, Ljava/sql/Statement;->setFetchSize(I)V

    return-void
.end method

.method public setMaxFieldSize(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 55
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0, p1}, Ljava/sql/Statement;->setMaxFieldSize(I)V

    return-void
.end method

.method public setMaxRows(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0, p1}, Ljava/sql/Statement;->setMaxRows(I)V

    return-void
.end method

.method public setPoolable(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 225
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0, p1}, Ljava/sql/Statement;->setPoolable(Z)V

    return-void
.end method

.method public setQueryTimeout(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 80
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0, p1}, Ljava/sql/Statement;->setQueryTimeout(I)V

    return-void
.end method

.method public unwrap(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 245
    iget-object v0, p0, Lio/requery/sql/bh;->dDJ:Ljava/sql/Statement;

    invoke-interface {v0, p1}, Ljava/sql/Statement;->unwrap(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

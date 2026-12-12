.class Lio/requery/sql/ar;
.super Ljava/lang/Object;
.source "PooledConnectionProvider.java"

# interfaces
.implements Lio/requery/sql/p;


# instance fields
.field private final dJD:Ljavax/sql/ConnectionPoolDataSource;


# direct methods
.method constructor <init>(Ljavax/sql/ConnectionPoolDataSource;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljavax/sql/ConnectionPoolDataSource;

    iput-object p1, p0, Lio/requery/sql/ar;->dJD:Ljavax/sql/ConnectionPoolDataSource;

    return-void
.end method


# virtual methods
.method public getConnection()Ljava/sql/Connection;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 36
    iget-object v0, p0, Lio/requery/sql/ar;->dJD:Ljavax/sql/ConnectionPoolDataSource;

    invoke-interface {v0}, Ljavax/sql/ConnectionPoolDataSource;->getPooledConnection()Ljavax/sql/PooledConnection;

    move-result-object v0

    .line 37
    invoke-interface {v0}, Ljavax/sql/PooledConnection;->getConnection()Ljava/sql/Connection;

    move-result-object v0

    return-object v0
.end method

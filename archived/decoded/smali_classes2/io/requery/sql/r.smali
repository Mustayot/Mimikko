.class Lio/requery/sql/r;
.super Ljava/lang/Object;
.source "DataSourceConnectionProvider.java"

# interfaces
.implements Lio/requery/sql/p;


# instance fields
.field private final dIj:Ljavax/sql/DataSource;


# direct methods
.method constructor <init>(Ljavax/sql/DataSource;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljavax/sql/DataSource;

    iput-object p1, p0, Lio/requery/sql/r;->dIj:Ljavax/sql/DataSource;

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

    .line 35
    iget-object v0, p0, Lio/requery/sql/r;->dIj:Ljavax/sql/DataSource;

    invoke-interface {v0}, Ljavax/sql/DataSource;->getConnection()Ljava/sql/Connection;

    move-result-object v0

    return-object v0
.end method

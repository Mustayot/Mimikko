.class Lio/requery/sql/bq;
.super Lio/requery/sql/o;
.source "UncloseableConnection.java"


# direct methods
.method constructor <init>(Ljava/sql/Connection;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Lio/requery/sql/o;-><init>(Ljava/sql/Connection;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    return-void
.end method

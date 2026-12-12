.class public interface abstract Ldef/bti;
.super Ljava/lang/Object;
.source "PrimitiveLongType.java"

# interfaces
.implements Lio/requery/sql/z;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/requery/sql/z<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# virtual methods
.method public abstract a(Ljava/sql/PreparedStatement;IJ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation
.end method

.method public abstract g(Ljava/sql/ResultSet;I)J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation
.end method

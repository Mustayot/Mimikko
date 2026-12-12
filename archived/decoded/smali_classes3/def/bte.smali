.class public interface abstract Ldef/bte;
.super Ljava/lang/Object;
.source "PrimitiveByteType.java"

# interfaces
.implements Lio/requery/sql/z;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/requery/sql/z<",
        "Ljava/lang/Byte;",
        ">;"
    }
.end annotation


# virtual methods
.method public abstract a(Ljava/sql/PreparedStatement;IB)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation
.end method

.method public abstract d(Ljava/sql/ResultSet;I)B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation
.end method

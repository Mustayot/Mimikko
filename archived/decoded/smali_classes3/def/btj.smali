.class public interface abstract Ldef/btj;
.super Ljava/lang/Object;
.source "PrimitiveShortType.java"

# interfaces
.implements Lio/requery/sql/z;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/requery/sql/z<",
        "Ljava/lang/Short;",
        ">;"
    }
.end annotation


# virtual methods
.method public abstract a(Ljava/sql/PreparedStatement;IS)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation
.end method

.method public abstract e(Ljava/sql/ResultSet;I)S
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation
.end method

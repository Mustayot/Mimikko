.class public interface abstract Ldef/btg;
.super Ljava/lang/Object;
.source "PrimitiveFloatType.java"

# interfaces
.implements Lio/requery/sql/z;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/requery/sql/z<",
        "Ljava/lang/Float;",
        ">;"
    }
.end annotation


# virtual methods
.method public abstract a(Ljava/sql/PreparedStatement;IF)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation
.end method

.method public abstract h(Ljava/sql/ResultSet;I)F
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation
.end method

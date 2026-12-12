.class public abstract Lio/requery/sql/d;
.super Lio/requery/sql/c;
.source "BasicType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lio/requery/sql/c<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final dHD:Z


# direct methods
.method protected constructor <init>(Ljava/lang/Class;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TT;>;I)V"
        }
    .end annotation

    .line 39
    invoke-direct {p0, p1, p2}, Lio/requery/sql/c;-><init>(Ljava/lang/Class;I)V

    .line 40
    invoke-virtual {p1}, Ljava/lang/Class;->isPrimitive()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lio/requery/sql/d;->dHD:Z

    return-void
.end method


# virtual methods
.method public a(Ljava/sql/ResultSet;I)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/sql/ResultSet;",
            "I)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 56
    invoke-virtual {p0, p1, p2}, Lio/requery/sql/d;->b(Ljava/sql/ResultSet;I)Ljava/lang/Object;

    move-result-object p2

    .line 57
    iget-boolean v0, p0, Lio/requery/sql/d;->dHD:Z

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/sql/ResultSet;->wasNull()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    return-object p2
.end method

.method public synthetic aJC()Ljava/lang/Object;
    .locals 1

    .line 28
    invoke-virtual {p0}, Lio/requery/sql/d;->aJE()Lio/requery/sql/Keyword;

    move-result-object v0

    return-object v0
.end method

.method public abstract aJE()Lio/requery/sql/Keyword;
.end method

.method public abstract b(Ljava/sql/ResultSet;I)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/sql/ResultSet;",
            "I)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation
.end method

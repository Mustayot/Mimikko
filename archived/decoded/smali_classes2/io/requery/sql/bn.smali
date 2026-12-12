.class Lio/requery/sql/bn;
.super Ljava/lang/Object;
.source "TransactionProvider.java"

# interfaces
.implements Ldef/btu;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/btu<",
        "Lio/requery/sql/x;",
        ">;"
    }
.end annotation


# instance fields
.field private final dKg:Lio/requery/sql/bl;


# direct methods
.method constructor <init>(Lio/requery/sql/bb;)V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Lio/requery/sql/bl;

    invoke-direct {v0, p1}, Lio/requery/sql/bl;-><init>(Lio/requery/sql/bb;)V

    iput-object v0, p0, Lio/requery/sql/bn;->dKg:Lio/requery/sql/bl;

    return-void
.end method


# virtual methods
.method public aKU()Lio/requery/sql/x;
    .locals 1

    .line 31
    iget-object v0, p0, Lio/requery/sql/bn;->dKg:Lio/requery/sql/bl;

    return-object v0
.end method

.method public synthetic get()Ljava/lang/Object;
    .locals 1

    .line 21
    invoke-virtual {p0}, Lio/requery/sql/bn;->aKU()Lio/requery/sql/x;

    move-result-object v0

    return-object v0
.end method

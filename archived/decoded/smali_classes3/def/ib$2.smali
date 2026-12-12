.class Ldef/ib$2;
.super Ljava/lang/Object;
.source "Stream.java"

# interfaces
.implements Ldef/iw;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ib;->ah(II)Ldef/ib;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/iw<",
        "TT;",
        "Ldef/hr<",
        "TT;>;>;"
    }
.end annotation


# instance fields
.field final synthetic aqW:Ldef/ib;


# direct methods
.method constructor <init>(Ldef/ib;)V
    .locals 0

    .line 888
    iput-object p1, p0, Ldef/ib$2;->aqW:Ldef/ib;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public b(ILjava/lang/Object;)Ldef/hr;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)",
            "Ldef/hr<",
            "TT;>;"
        }
    .end annotation

    .line 892
    new-instance v0, Ldef/hr;

    invoke-direct {v0, p1, p2}, Ldef/hr;-><init>(ILjava/lang/Object;)V

    return-object v0
.end method

.method public synthetic c(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 888
    invoke-virtual {p0, p1, p2}, Ldef/ib$2;->b(ILjava/lang/Object;)Ldef/hr;

    move-result-object p1

    return-object p1
.end method

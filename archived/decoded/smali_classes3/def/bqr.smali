.class public Ldef/bqr;
.super Ldef/bqo;
.source "Min.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/bqo<",
        "TV;>;"
    }
.end annotation


# instance fields
.field private final dFK:Lio/requery/query/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/query/l<",
            "TV;>;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Lio/requery/query/l;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/l<",
            "TV;>;)V"
        }
    .end annotation

    const-string v0, "min"

    .line 26
    invoke-interface {p1}, Lio/requery/query/l;->aGr()Ljava/lang/Class;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Ldef/bqo;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    .line 27
    iput-object p1, p0, Ldef/bqr;->dFK:Lio/requery/query/l;

    return-void
.end method

.method public static J(Lio/requery/query/l;)Ldef/bqr;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/query/l<",
            "TU;>;)",
            "Ldef/bqr<",
            "TU;>;"
        }
    .end annotation

    .line 31
    new-instance v0, Ldef/bqr;

    invoke-direct {v0, p0}, Ldef/bqr;-><init>(Lio/requery/query/l;)V

    return-object v0
.end method


# virtual methods
.method public aIf()[Ljava/lang/Object;
    .locals 3

    const/4 v0, 0x1

    .line 36
    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Ldef/bqr;->dFK:Lio/requery/query/l;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    return-object v0
.end method

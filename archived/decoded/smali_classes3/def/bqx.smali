.class public Ldef/bqx;
.super Ldef/bqo;
.source "Trim.java"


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

.field private final dHf:Ljava/lang/String;


# direct methods
.method private constructor <init>(Lio/requery/query/l;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/l<",
            "TV;>;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const-string v0, "trim"

    .line 27
    invoke-interface {p1}, Lio/requery/query/l;->aGr()Ljava/lang/Class;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Ldef/bqo;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    .line 28
    iput-object p1, p0, Ldef/bqx;->dFK:Lio/requery/query/l;

    .line 29
    iput-object p2, p0, Ldef/bqx;->dHf:Ljava/lang/String;

    return-void
.end method

.method public static a(Lio/requery/query/l;Ljava/lang/String;)Ldef/bqx;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/query/l<",
            "TU;>;",
            "Ljava/lang/String;",
            ")",
            "Ldef/bqx<",
            "TU;>;"
        }
    .end annotation

    .line 33
    new-instance v0, Ldef/bqx;

    invoke-direct {v0, p0, p1}, Ldef/bqx;-><init>(Lio/requery/query/l;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public aIf()[Ljava/lang/Object;
    .locals 4

    .line 38
    iget-object v0, p0, Ldef/bqx;->dHf:Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    .line 39
    new-array v0, v2, [Ljava/lang/Object;

    iget-object v2, p0, Ldef/bqx;->dFK:Lio/requery/query/l;

    aput-object v2, v0, v1

    return-object v0

    :cond_0
    const/4 v0, 0x2

    .line 41
    new-array v0, v0, [Ljava/lang/Object;

    iget-object v3, p0, Ldef/bqx;->dFK:Lio/requery/query/l;

    aput-object v3, v0, v1

    iget-object v1, p0, Ldef/bqx;->dHf:Ljava/lang/String;

    aput-object v1, v0, v2

    return-object v0
.end method

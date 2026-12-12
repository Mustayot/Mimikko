.class public Ldef/bqu;
.super Ldef/bqo;
.source "Round.java"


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

.field private final dHe:I


# direct methods
.method private constructor <init>(Lio/requery/query/l;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/l<",
            "TV;>;I)V"
        }
    .end annotation

    const-string v0, "round"

    .line 27
    invoke-interface {p1}, Lio/requery/query/l;->aGr()Ljava/lang/Class;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Ldef/bqo;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    .line 28
    iput-object p1, p0, Ldef/bqu;->dFK:Lio/requery/query/l;

    .line 29
    iput p2, p0, Ldef/bqu;->dHe:I

    return-void
.end method

.method public static a(Lio/requery/query/l;I)Ldef/bqu;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/query/l<",
            "TU;>;I)",
            "Ldef/bqu<",
            "TU;>;"
        }
    .end annotation

    .line 33
    new-instance v0, Ldef/bqu;

    invoke-direct {v0, p0, p1}, Ldef/bqu;-><init>(Lio/requery/query/l;I)V

    return-object v0
.end method


# virtual methods
.method public aIf()[Ljava/lang/Object;
    .locals 3

    const/4 v0, 0x2

    .line 38
    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Ldef/bqu;->dFK:Lio/requery/query/l;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget v1, p0, Ldef/bqu;->dHe:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    return-object v0
.end method

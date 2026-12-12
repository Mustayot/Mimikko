.class public Ldef/bqv;
.super Ldef/bqo;
.source "Substr.java"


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

.field private final length:I

.field private final offset:I


# direct methods
.method private constructor <init>(Lio/requery/query/l;II)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/l<",
            "TV;>;II)V"
        }
    .end annotation

    const-string v0, "substr"

    .line 28
    invoke-interface {p1}, Lio/requery/query/l;->aGr()Ljava/lang/Class;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Ldef/bqo;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    .line 29
    iput-object p1, p0, Ldef/bqv;->dFK:Lio/requery/query/l;

    .line 30
    iput p2, p0, Ldef/bqv;->offset:I

    .line 31
    iput p3, p0, Ldef/bqv;->length:I

    return-void
.end method

.method public static a(Lio/requery/query/l;II)Ldef/bqv;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/query/l<",
            "TU;>;II)",
            "Ldef/bqv<",
            "TU;>;"
        }
    .end annotation

    .line 35
    new-instance v0, Ldef/bqv;

    invoke-direct {v0, p0, p1, p2}, Ldef/bqv;-><init>(Lio/requery/query/l;II)V

    return-object v0
.end method


# virtual methods
.method public aIf()[Ljava/lang/Object;
    .locals 3

    const/4 v0, 0x3

    .line 40
    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Ldef/bqv;->dFK:Lio/requery/query/l;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget v1, p0, Ldef/bqv;->offset:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget v1, p0, Ldef/bqv;->length:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    return-object v0
.end method

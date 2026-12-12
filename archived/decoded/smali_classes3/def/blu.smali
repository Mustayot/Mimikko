.class public Ldef/blu;
.super Ljava/util/LinkedHashMap;
.source "LRULinkedHashMap.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/LinkedHashMap<",
        "TK;TV;>;"
    }
.end annotation


# instance fields
.field private lruCapacity:I


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x3

    const/high16 v1, 0x3f800000    # 1.0f

    .line 15
    invoke-direct {p0, v0, v1}, Ldef/blu;-><init>(IF)V

    return-void
.end method

.method public constructor <init>(IF)V
    .locals 1

    const/4 v0, 0x1

    .line 19
    invoke-direct {p0, p1, p2, v0}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    int-to-float p1, p1

    mul-float p1, p1, p2

    float-to-int p1, p1

    sub-int/2addr p1, v0

    .line 20
    iput p1, p0, Ldef/blu;->lruCapacity:I

    return-void
.end method


# virtual methods
.method protected removeEldestEntry(Ljava/util/Map$Entry;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;)Z"
        }
    .end annotation

    .line 25
    invoke-virtual {p0}, Ldef/blu;->size()I

    move-result p1

    iget v0, p0, Ldef/blu;->lruCapacity:I

    if-le p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.class public Ldef/bgf;
.super Landroid/support/v4/util/LongSparseArray;
.source "LongArrayMap.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bgf$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Landroid/support/v4/util/LongSparseArray<",
        "TE;>;",
        "Ljava/lang/Iterable<",
        "TE;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Landroid/support/v4/util/LongSparseArray;-><init>()V

    return-void
.end method


# virtual methods
.method public atU()Ldef/bgf;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bgf<",
            "TE;>;"
        }
    .end annotation

    .line 42
    invoke-super {p0}, Landroid/support/v4/util/LongSparseArray;->clone()Landroid/support/v4/util/LongSparseArray;

    move-result-object v0

    check-cast v0, Ldef/bgf;

    return-object v0
.end method

.method public synthetic clone()Landroid/support/v4/util/LongSparseArray;
    .locals 1

    .line 7
    invoke-virtual {p0}, Ldef/bgf;->atU()Ldef/bgf;

    move-result-object v0

    return-object v0
.end method

.method public synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 7
    invoke-virtual {p0}, Ldef/bgf;->atU()Ldef/bgf;

    move-result-object v0

    return-object v0
.end method

.method public containsKey(I)Z
    .locals 2

    int-to-long v0, p1

    .line 18
    invoke-virtual {p0, v0, v1}, Ldef/bgf;->indexOfKey(J)I

    move-result p1

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public containsKey(J)Z
    .locals 0

    .line 10
    invoke-virtual {p0, p1, p2}, Ldef/bgf;->indexOfKey(J)I

    move-result p1

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public containsValue(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)Z"
        }
    .end annotation

    .line 22
    invoke-virtual {p0, p1}, Ldef/bgf;->indexOfValue(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public indexOfValue(Ljava/lang/Object;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)I"
        }
    .end annotation

    .line 27
    invoke-virtual {p0}, Ldef/bgf;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    if-nez p1, :cond_0

    .line 30
    invoke-virtual {p0, v1}, Ldef/bgf;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    return v1

    .line 33
    :cond_0
    invoke-virtual {p0, v1}, Ldef/bgf;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, -0x1

    return p1
.end method

.method public isEmpty()Z
    .locals 1

    .line 14
    invoke-virtual {p0}, Ldef/bgf;->size()I

    move-result v0

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TE;>;"
        }
    .end annotation

    .line 47
    new-instance v0, Ldef/bgf$a;

    invoke-direct {v0, p0}, Ldef/bgf$a;-><init>(Ldef/bgf;)V

    return-object v0
.end method

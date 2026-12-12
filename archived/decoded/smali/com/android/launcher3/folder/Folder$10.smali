.class final Lcom/android/launcher3/folder/Folder$10;
.super Ljava/lang/Object;
.source "Folder.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/folder/Folder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/android/launcher3/aa;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 1677
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/aa;Lcom/android/launcher3/aa;)I
    .locals 2

    .line 1681
    iget v0, p1, Lcom/android/launcher3/aa;->zh:I

    iget v1, p2, Lcom/android/launcher3/aa;->zh:I

    if-eq v0, v1, :cond_0

    .line 1682
    iget p1, p1, Lcom/android/launcher3/aa;->zh:I

    iget p2, p2, Lcom/android/launcher3/aa;->zh:I

    sub-int/2addr p1, p2

    return p1

    .line 1683
    :cond_0
    iget v0, p1, Lcom/android/launcher3/aa;->tO:I

    iget v1, p2, Lcom/android/launcher3/aa;->tO:I

    if-eq v0, v1, :cond_1

    .line 1684
    iget p1, p1, Lcom/android/launcher3/aa;->tO:I

    iget p2, p2, Lcom/android/launcher3/aa;->tO:I

    sub-int/2addr p1, p2

    return p1

    .line 1686
    :cond_1
    iget p1, p1, Lcom/android/launcher3/aa;->tN:I

    iget p2, p2, Lcom/android/launcher3/aa;->tN:I

    sub-int/2addr p1, p2

    return p1
.end method

.method public synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 1677
    check-cast p1, Lcom/android/launcher3/aa;

    check-cast p2, Lcom/android/launcher3/aa;

    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/folder/Folder$10;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/aa;)I

    move-result p1

    return p1
.end method

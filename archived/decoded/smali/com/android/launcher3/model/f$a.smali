.class public Lcom/android/launcher3/model/f$a;
.super Lcom/android/launcher3/aa;
.source "GridSizeMigrationTask.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/model/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/launcher3/aa;",
        "Ljava/lang/Comparable<",
        "Lcom/android/launcher3/model/f$a;",
        ">;"
    }
.end annotation


# instance fields
.field public weight:F


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 828
    invoke-direct {p0}, Lcom/android/launcher3/aa;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Lcom/android/launcher3/model/f$a;)I
    .locals 2

    .line 845
    iget v0, p0, Lcom/android/launcher3/model/f$a;->ze:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    .line 846
    iget v0, p1, Lcom/android/launcher3/model/f$a;->ze:I

    if-ne v0, v1, :cond_0

    .line 847
    iget v0, p1, Lcom/android/launcher3/model/f$a;->spanY:I

    iget p1, p1, Lcom/android/launcher3/model/f$a;->spanX:I

    mul-int v0, v0, p1

    iget p1, p0, Lcom/android/launcher3/model/f$a;->spanX:I

    iget v1, p0, Lcom/android/launcher3/model/f$a;->spanY:I

    mul-int p1, p1, v1

    sub-int/2addr v0, p1

    return v0

    :cond_0
    const/4 p1, -0x1

    return p1

    .line 851
    :cond_1
    iget v0, p1, Lcom/android/launcher3/model/f$a;->ze:I

    if-ne v0, v1, :cond_2

    const/4 p1, 0x1

    return p1

    .line 855
    :cond_2
    iget p1, p1, Lcom/android/launcher3/model/f$a;->weight:F

    iget v0, p0, Lcom/android/launcher3/model/f$a;->weight:F

    invoke-static {p1, v0}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    return p1
.end method

.method public c(Lcom/android/launcher3/model/f$a;)Z
    .locals 4

    .line 860
    iget v0, p1, Lcom/android/launcher3/model/f$a;->tN:I

    iget v1, p0, Lcom/android/launcher3/model/f$a;->tN:I

    if-ne v0, v1, :cond_0

    iget v0, p1, Lcom/android/launcher3/model/f$a;->tO:I

    iget v1, p0, Lcom/android/launcher3/model/f$a;->tO:I

    if-ne v0, v1, :cond_0

    iget v0, p1, Lcom/android/launcher3/model/f$a;->spanX:I

    iget v1, p0, Lcom/android/launcher3/model/f$a;->spanX:I

    if-ne v0, v1, :cond_0

    iget v0, p1, Lcom/android/launcher3/model/f$a;->spanY:I

    iget v1, p0, Lcom/android/launcher3/model/f$a;->spanY:I

    if-ne v0, v1, :cond_0

    iget-wide v0, p1, Lcom/android/launcher3/model/f$a;->tG:J

    iget-wide v2, p0, Lcom/android/launcher3/model/f$a;->tG:J

    cmp-long p1, v0, v2

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 824
    check-cast p1, Lcom/android/launcher3/model/f$a;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/model/f$a;->b(Lcom/android/launcher3/model/f$a;)I

    move-result p1

    return p1
.end method

.method public d(Landroid/content/ContentValues;)V
    .locals 3

    const-string v0, "screen"

    .line 865
    iget-wide v1, p0, Lcom/android/launcher3/model/f$a;->tG:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v0, "cellX"

    .line 866
    iget v1, p0, Lcom/android/launcher3/model/f$a;->tN:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v0, "cellY"

    .line 867
    iget v1, p0, Lcom/android/launcher3/model/f$a;->tO:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v0, "spanX"

    .line 868
    iget v1, p0, Lcom/android/launcher3/model/f$a;->spanX:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v0, "spanY"

    .line 869
    iget v1, p0, Lcom/android/launcher3/model/f$a;->spanY:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    return-void
.end method

.method public rn()Lcom/android/launcher3/model/f$a;
    .locals 2

    .line 831
    new-instance v0, Lcom/android/launcher3/model/f$a;

    invoke-direct {v0}, Lcom/android/launcher3/model/f$a;-><init>()V

    .line 832
    invoke-virtual {v0, p0}, Lcom/android/launcher3/model/f$a;->c(Lcom/android/launcher3/aa;)V

    .line 833
    iget v1, p0, Lcom/android/launcher3/model/f$a;->weight:F

    iput v1, v0, Lcom/android/launcher3/model/f$a;->weight:F

    .line 834
    iget v1, p0, Lcom/android/launcher3/model/f$a;->zf:I

    iput v1, v0, Lcom/android/launcher3/model/f$a;->zf:I

    .line 835
    iget v1, p0, Lcom/android/launcher3/model/f$a;->zg:I

    iput v1, v0, Lcom/android/launcher3/model/f$a;->zg:I

    return-object v0
.end method

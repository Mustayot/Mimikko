.class public Lcom/android/launcher3/util/h;
.super Ljava/lang/Object;
.source "GridOccupancy.java"


# instance fields
.field public final amu:[[Z

.field private final sn:I

.field private final so:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput p1, p0, Lcom/android/launcher3/util/h;->sn:I

    .line 19
    iput p2, p0, Lcom/android/launcher3/util/h;->so:I

    .line 20
    filled-new-array {p1, p2}, [I

    move-result-object p1

    const-class p2, Z

    invoke-static {p2, p1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[Z

    iput-object p1, p0, Lcom/android/launcher3/util/h;->amu:[[Z

    return-void
.end method


# virtual methods
.method public W(II)I
    .locals 10

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    add-int v3, v1, p2

    .line 110
    iget v4, p0, Lcom/android/launcher3/util/h;->so:I

    if-gt v3, v4, :cond_6

    move v4, v2

    const/4 v2, 0x0

    :goto_1
    add-int v5, v2, p1

    .line 111
    iget v6, p0, Lcom/android/launcher3/util/h;->sn:I

    if-gt v5, v6, :cond_5

    .line 112
    iget-object v6, p0, Lcom/android/launcher3/util/h;->amu:[[Z

    aget-object v6, v6, v2

    aget-boolean v6, v6, v1

    const/4 v7, 0x1

    xor-int/2addr v6, v7

    move v8, v6

    move v6, v2

    :goto_2
    if-ge v6, v5, :cond_3

    move v9, v8

    move v8, v1

    :goto_3
    if-ge v8, v3, :cond_2

    if-eqz v9, :cond_0

    .line 116
    iget-object v9, p0, Lcom/android/launcher3/util/h;->amu:[[Z

    aget-object v9, v9, v6

    aget-boolean v9, v9, v8

    if-nez v9, :cond_0

    const/4 v9, 0x1

    goto :goto_4

    :cond_0
    const/4 v9, 0x0

    :goto_4
    if-nez v9, :cond_1

    move v8, v9

    goto :goto_5

    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v6, v6, 0x1

    move v8, v9

    goto :goto_2

    :cond_3
    :goto_5
    if-eqz v8, :cond_4

    add-int/lit8 v4, v4, 0x1

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_5
    add-int/lit8 v1, v1, 0x1

    move v2, v4

    goto :goto_0

    :cond_6
    return v2
.end method

.method public a(IIIIZ)V
    .locals 3

    if-ltz p1, :cond_3

    if-gez p2, :cond_0

    goto :goto_2

    :cond_0
    move v0, p1

    :goto_0
    add-int v1, p1, p3

    if-ge v0, v1, :cond_2

    .line 79
    iget v1, p0, Lcom/android/launcher3/util/h;->sn:I

    if-ge v0, v1, :cond_2

    move v1, p2

    :goto_1
    add-int v2, p2, p4

    if-ge v1, v2, :cond_1

    .line 80
    iget v2, p0, Lcom/android/launcher3/util/h;->so:I

    if-ge v1, v2, :cond_1

    .line 81
    iget-object v2, p0, Lcom/android/launcher3/util/h;->amu:[[Z

    aget-object v2, v2, v0

    aput-boolean p5, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void

    :cond_3
    :goto_2
    return-void
.end method

.method public a(Landroid/graphics/Rect;Z)V
    .locals 6

    .line 87
    iget v1, p1, Landroid/graphics/Rect;->left:I

    iget v2, p1, Landroid/graphics/Rect;->top:I

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v3

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v4

    move-object v0, p0

    move v5, p2

    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/util/h;->a(IIIIZ)V

    return-void
.end method

.method public a(Lcom/android/launcher3/util/a;Z)V
    .locals 6

    .line 91
    iget v1, p1, Lcom/android/launcher3/util/a;->tN:I

    iget v2, p1, Lcom/android/launcher3/util/a;->tO:I

    iget v3, p1, Lcom/android/launcher3/util/a;->spanX:I

    iget v4, p1, Lcom/android/launcher3/util/a;->spanY:I

    move-object v0, p0

    move v5, p2

    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/util/h;->a(IIIIZ)V

    return-void
.end method

.method public a(Lcom/android/launcher3/util/h;)V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 54
    :goto_0
    iget v2, p0, Lcom/android/launcher3/util/h;->sn:I

    if-ge v1, v2, :cond_1

    const/4 v2, 0x0

    .line 55
    :goto_1
    iget v3, p0, Lcom/android/launcher3/util/h;->so:I

    if-ge v2, v3, :cond_0

    .line 56
    iget-object v3, p1, Lcom/android/launcher3/util/h;->amu:[[Z

    aget-object v3, v3, v1

    iget-object v4, p0, Lcom/android/launcher3/util/h;->amu:[[Z

    aget-object v4, v4, v1

    aget-boolean v4, v4, v2

    aput-boolean v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public b(Lcom/android/launcher3/aa;Z)V
    .locals 6

    .line 95
    iget v1, p1, Lcom/android/launcher3/aa;->tN:I

    iget v2, p1, Lcom/android/launcher3/aa;->tO:I

    iget v3, p1, Lcom/android/launcher3/aa;->spanX:I

    iget v4, p1, Lcom/android/launcher3/aa;->spanY:I

    move-object v0, p0

    move v5, p2

    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/util/h;->a(IIIIZ)V

    return-void
.end method

.method public b(IIII)Z
    .locals 4

    add-int/2addr p3, p1

    const/4 v0, 0x1

    sub-int/2addr p3, v0

    add-int/2addr p4, p2

    sub-int/2addr p4, v0

    const/4 v1, 0x0

    if-ltz p1, :cond_4

    if-ltz p2, :cond_4

    .line 64
    iget v2, p0, Lcom/android/launcher3/util/h;->sn:I

    if-ge p3, v2, :cond_4

    iget v2, p0, Lcom/android/launcher3/util/h;->so:I

    if-lt p4, v2, :cond_0

    goto :goto_2

    :cond_0
    :goto_0
    if-gt p1, p3, :cond_3

    move v2, p2

    :goto_1
    if-gt v2, p4, :cond_2

    .line 69
    iget-object v3, p0, Lcom/android/launcher3/util/h;->amu:[[Z

    aget-object v3, v3, p1

    aget-boolean v3, v3, v2

    if-eqz v3, :cond_1

    return v1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_3
    return v0

    :cond_4
    :goto_2
    return v1
.end method

.method public b([III)Z
    .locals 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    add-int v2, v1, p3

    .line 33
    iget v3, p0, Lcom/android/launcher3/util/h;->so:I

    if-gt v2, v3, :cond_6

    const/4 v3, 0x0

    :goto_1
    add-int v4, v3, p2

    .line 34
    iget v5, p0, Lcom/android/launcher3/util/h;->sn:I

    if-gt v4, v5, :cond_5

    .line 35
    iget-object v5, p0, Lcom/android/launcher3/util/h;->amu:[[Z

    aget-object v5, v5, v3

    aget-boolean v5, v5, v1

    const/4 v6, 0x1

    xor-int/2addr v5, v6

    move v7, v5

    move v5, v3

    :goto_2
    if-ge v5, v4, :cond_3

    move v8, v7

    move v7, v1

    :goto_3
    if-ge v7, v2, :cond_2

    if-eqz v8, :cond_0

    .line 39
    iget-object v8, p0, Lcom/android/launcher3/util/h;->amu:[[Z

    aget-object v8, v8, v5

    aget-boolean v8, v8, v7

    if-nez v8, :cond_0

    const/4 v8, 0x1

    goto :goto_4

    :cond_0
    const/4 v8, 0x0

    :goto_4
    if-nez v8, :cond_1

    move v7, v8

    goto :goto_5

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v5, v5, 0x1

    move v7, v8

    goto :goto_2

    :cond_3
    :goto_5
    if-eqz v7, :cond_4

    .line 44
    aput v3, p1, v0

    .line 45
    aput v1, p1, v6

    return v6

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_6
    return v0
.end method

.method public clear()V
    .locals 6

    .line 99
    iget v3, p0, Lcom/android/launcher3/util/h;->sn:I

    iget v4, p0, Lcom/android/launcher3/util/h;->so:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/util/h;->a(IIIIZ)V

    return-void
.end method

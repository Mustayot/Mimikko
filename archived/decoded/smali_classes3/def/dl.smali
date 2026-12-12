.class public Ldef/dl;
.super Ljava/lang/Object;
.source "MeanCalculator.java"


# instance fields
.field private li:F

.field private n:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ea()F
    .locals 2

    .line 21
    iget v0, p0, Ldef/dl;->n:I

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 24
    :cond_0
    iget v0, p0, Ldef/dl;->li:F

    iget v1, p0, Ldef/dl;->n:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    return v0
.end method

.method public g(F)V
    .locals 1

    .line 12
    iget v0, p0, Ldef/dl;->li:F

    add-float/2addr v0, p1

    iput v0, p0, Ldef/dl;->li:F

    .line 13
    iget p1, p0, Ldef/dl;->n:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Ldef/dl;->n:I

    .line 14
    iget p1, p0, Ldef/dl;->n:I

    const v0, 0x7fffffff

    if-ne p1, v0, :cond_0

    .line 15
    iget p1, p0, Ldef/dl;->li:F

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    iput p1, p0, Ldef/dl;->li:F

    .line 16
    iget p1, p0, Ldef/dl;->n:I

    div-int/lit8 p1, p1, 0x2

    iput p1, p0, Ldef/dl;->n:I

    :cond_0
    return-void
.end method

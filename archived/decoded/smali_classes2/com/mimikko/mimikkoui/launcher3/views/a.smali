.class public Lcom/mimikko/mimikkoui/launcher3/views/a;
.super Ljava/lang/Object;
.source "OverScrollHelper.java"


# static fields
.field private static final ake:F = 0.07f


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static W(F)F
    .locals 2

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr p0, v0

    mul-float v1, p0, p0

    mul-float v1, v1, p0

    add-float/2addr v1, v0

    return v1
.end method

.method public static b(FIF)I
    .locals 1

    const/4 v0, 0x0

    .line 43
    invoke-static {p0, v0}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    int-to-float p1, p1

    div-float/2addr p0, p1

    .line 46
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p1

    div-float p1, p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/launcher3/views/a;->W(F)F

    move-result p0

    mul-float p1, p1, p0

    .line 49
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float p0, p0, v0

    if-ltz p0, :cond_1

    .line 50
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    div-float/2addr p1, p0

    :cond_1
    mul-float p2, p2, p1

    .line 53
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static i(FI)I
    .locals 2

    int-to-float v0, p1

    const v1, 0x3d8f5c29    # 0.07f

    mul-float v0, v0, v1

    .line 63
    invoke-static {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/a;->b(FIF)I

    move-result p0

    return p0
.end method

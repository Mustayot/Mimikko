.class public Ldef/gq;
.super Ldef/gp;
.source "RoundedRectRevealOutlineProvider.java"


# instance fields
.field private final Rm:F

.field private final Rn:F

.field private final Ro:Landroid/graphics/Rect;

.field private final Rp:Landroid/graphics/Rect;

.field private final Rq:I


# direct methods
.method public constructor <init>(FFLandroid/graphics/Rect;Landroid/graphics/Rect;)V
    .locals 6

    const/4 v5, 0x3

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 44
    invoke-direct/range {v0 .. v5}, Ldef/gq;-><init>(FFLandroid/graphics/Rect;Landroid/graphics/Rect;I)V

    return-void
.end method

.method public constructor <init>(FFLandroid/graphics/Rect;Landroid/graphics/Rect;I)V
    .locals 0

    .line 49
    invoke-direct {p0}, Ldef/gp;-><init>()V

    .line 50
    iput p1, p0, Ldef/gq;->Rm:F

    .line 51
    iput p2, p0, Ldef/gq;->Rn:F

    .line 52
    iput-object p3, p0, Ldef/gq;->Ro:Landroid/graphics/Rect;

    .line 53
    iput-object p4, p0, Ldef/gq;->Rp:Landroid/graphics/Rect;

    .line 54
    iput p5, p0, Ldef/gq;->Rq:I

    return-void
.end method


# virtual methods
.method public oB()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setProgress(F)V
    .locals 4

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p1

    .line 64
    iget v1, p0, Ldef/gq;->Rm:F

    mul-float v1, v1, v0

    iget v2, p0, Ldef/gq;->Rn:F

    mul-float v2, v2, p1

    add-float/2addr v1, v2

    iput v1, p0, Ldef/gq;->Ri:F

    .line 66
    iget-object v1, p0, Ldef/gq;->Rh:Landroid/graphics/Rect;

    iget-object v2, p0, Ldef/gq;->Ro:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    mul-float v2, v2, v0

    iget-object v3, p0, Ldef/gq;->Rp:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    mul-float v3, v3, p1

    add-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, v1, Landroid/graphics/Rect;->left:I

    .line 67
    iget-object v1, p0, Ldef/gq;->Rh:Landroid/graphics/Rect;

    iget-object v2, p0, Ldef/gq;->Ro:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    mul-float v2, v2, v0

    iget-object v3, p0, Ldef/gq;->Rp:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    mul-float v3, v3, p1

    add-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, v1, Landroid/graphics/Rect;->top:I

    .line 68
    iget v1, p0, Ldef/gq;->Rq:I

    and-int/lit8 v1, v1, 0x1

    if-nez v1, :cond_0

    .line 69
    iget-object v1, p0, Ldef/gq;->Rh:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    iget v3, p0, Ldef/gq;->Ri:F

    sub-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, v1, Landroid/graphics/Rect;->top:I

    .line 71
    :cond_0
    iget-object v1, p0, Ldef/gq;->Rh:Landroid/graphics/Rect;

    iget-object v2, p0, Ldef/gq;->Ro:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    mul-float v2, v2, v0

    iget-object v3, p0, Ldef/gq;->Rp:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    mul-float v3, v3, p1

    add-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, v1, Landroid/graphics/Rect;->right:I

    .line 72
    iget-object v1, p0, Ldef/gq;->Rh:Landroid/graphics/Rect;

    iget-object v2, p0, Ldef/gq;->Ro:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    int-to-float v2, v2

    mul-float v0, v0, v2

    iget-object v2, p0, Ldef/gq;->Rp:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    int-to-float v2, v2

    mul-float p1, p1, v2

    add-float/2addr v0, p1

    float-to-int p1, v0

    iput p1, v1, Landroid/graphics/Rect;->bottom:I

    .line 73
    iget p1, p0, Ldef/gq;->Rq:I

    and-int/lit8 p1, p1, 0x2

    if-nez p1, :cond_1

    .line 74
    iget-object p1, p0, Ldef/gq;->Rh:Landroid/graphics/Rect;

    iget v0, p1, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    iget v1, p0, Ldef/gq;->Ri:F

    add-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p1, Landroid/graphics/Rect;->bottom:I

    :cond_1
    return-void
.end method

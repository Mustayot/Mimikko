.class public Ldef/gm;
.super Ldef/gp;
.source "CircleRevealOutlineProvider.java"


# instance fields
.field private Ra:I

.field private Rb:I

.field private Rc:F

.field private Rd:F


# direct methods
.method public constructor <init>(IIFF)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ldef/gp;-><init>()V

    .line 33
    iput p1, p0, Ldef/gm;->Ra:I

    .line 34
    iput p2, p0, Ldef/gm;->Rb:I

    .line 35
    iput p3, p0, Ldef/gm;->Rc:F

    .line 36
    iput p4, p0, Ldef/gm;->Rd:F

    return-void
.end method


# virtual methods
.method public oB()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public setProgress(F)V
    .locals 2

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p1

    .line 46
    iget v1, p0, Ldef/gm;->Rc:F

    mul-float v0, v0, v1

    iget v1, p0, Ldef/gm;->Rd:F

    mul-float p1, p1, v1

    add-float/2addr v0, p1

    iput v0, p0, Ldef/gm;->Ri:F

    .line 48
    iget-object p1, p0, Ldef/gm;->Rh:Landroid/graphics/Rect;

    iget v0, p0, Ldef/gm;->Ra:I

    int-to-float v0, v0

    iget v1, p0, Ldef/gm;->Ri:F

    sub-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p1, Landroid/graphics/Rect;->left:I

    .line 49
    iget-object p1, p0, Ldef/gm;->Rh:Landroid/graphics/Rect;

    iget v0, p0, Ldef/gm;->Rb:I

    int-to-float v0, v0

    iget v1, p0, Ldef/gm;->Ri:F

    sub-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p1, Landroid/graphics/Rect;->top:I

    .line 50
    iget-object p1, p0, Ldef/gm;->Rh:Landroid/graphics/Rect;

    iget v0, p0, Ldef/gm;->Ra:I

    int-to-float v0, v0

    iget v1, p0, Ldef/gm;->Ri:F

    add-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p1, Landroid/graphics/Rect;->right:I

    .line 51
    iget-object p1, p0, Ldef/gm;->Rh:Landroid/graphics/Rect;

    iget v0, p0, Ldef/gm;->Rb:I

    int-to-float v0, v0

    iget v1, p0, Ldef/gm;->Ri:F

    add-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p1, Landroid/graphics/Rect;->bottom:I

    return-void
.end method

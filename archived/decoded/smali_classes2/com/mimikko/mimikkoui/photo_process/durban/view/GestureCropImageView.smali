.class public Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;
.super Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;
.source "GestureCropImageView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView$b;,
        Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView$a;,
        Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView$c;
    }
.end annotation


# static fields
.field private static final cJS:I = 0xc8


# instance fields
.field private aSu:Landroid/view/GestureDetector;

.field private cJT:Landroid/view/ScaleGestureDetector;

.field private cJU:Ldef/beb;

.field private cJV:F

.field private cJW:F

.field private cJX:Z

.field private cJY:Z

.field private cJZ:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 39
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->cJX:Z

    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->cJY:Z

    const/4 p1, 0x5

    .line 40
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->cJZ:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 47
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 51
    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x1

    .line 39
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->cJX:Z

    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->cJY:Z

    const/4 p1, 0x5

    .line 40
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->cJZ:I

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;)F
    .locals 0

    .line 29
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->cJV:F

    return p0
.end method

.method private asi()V
    .locals 5

    .line 127
    new-instance v0, Landroid/view/GestureDetector;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView$a;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView$a;-><init>(Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView$1;)V

    const/4 v4, 0x1

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;Landroid/os/Handler;Z)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->aSu:Landroid/view/GestureDetector;

    .line 128
    new-instance v0, Landroid/view/ScaleGestureDetector;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView$c;

    invoke-direct {v2, p0, v3}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView$c;-><init>(Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView$1;)V

    invoke-direct {v0, v1, v2}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->cJT:Landroid/view/ScaleGestureDetector;

    .line 129
    new-instance v0, Ldef/beb;

    new-instance v1, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView$b;

    invoke-direct {v1, p0, v3}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView$b;-><init>(Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView$1;)V

    invoke-direct {v0, v1}, Ldef/beb;-><init>(Ldef/beb$a;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->cJU:Ldef/beb;

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;)F
    .locals 0

    .line 29
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->cJW:F

    return p0
.end method


# virtual methods
.method public asg()Z
    .locals 1

    .line 59
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->cJY:Z

    return v0
.end method

.method public ash()Z
    .locals 1

    .line 67
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->cJX:Z

    return v0
.end method

.method public getDoubleTapScaleSteps()I
    .locals 1

    .line 75
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->cJZ:I

    return v0
.end method

.method protected getDoubleTapTargetScale()F
    .locals 5

    .line 123
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->getCurrentScale()F

    move-result v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->getMaxScale()F

    move-result v1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->getMinScale()F

    move-result v2

    div-float/2addr v1, v2

    float-to-double v1, v1

    iget v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->cJZ:I

    int-to-float v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    div-float/2addr v4, v3

    float-to-double v3, v4

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float v0, v0, v1

    return v0
.end method

.method protected init()V
    .locals 0

    .line 113
    invoke-super {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/CropImageView;->init()V

    .line 114
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->asi()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 86
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    if-nez v0, :cond_0

    .line 87
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->asa()V

    .line 90
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    const/4 v0, 0x0

    .line 91
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    add-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    iput v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->cJV:F

    .line 92
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    add-float/2addr v0, v2

    div-float/2addr v0, v3

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->cJW:F

    .line 95
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->aSu:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 97
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->cJY:Z

    if-eqz v0, :cond_2

    .line 98
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->cJT:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 101
    :cond_2
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->cJX:Z

    if-eqz v0, :cond_3

    .line 102
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->cJU:Ldef/beb;

    invoke-virtual {v0, p1}, Ldef/beb;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 105
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    if-ne p1, v1, :cond_4

    .line 106
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->setImageToWrapCropBounds()V

    :cond_4
    return v1
.end method

.method public setDoubleTapScaleSteps(I)V
    .locals 0

    .line 71
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->cJZ:I

    return-void
.end method

.method public setRotateEnabled(Z)V
    .locals 0

    .line 63
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->cJX:Z

    return-void
.end method

.method public setScaleEnabled(Z)V
    .locals 0

    .line 55
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->cJY:Z

    return-void
.end method

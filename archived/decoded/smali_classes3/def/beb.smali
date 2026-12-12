.class public Ldef/beb;
.super Ljava/lang/Object;
.source "RotationGestureDetector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/beb$a;,
        Ldef/beb$b;
    }
.end annotation


# static fields
.field private static final cJm:I = -0x1


# instance fields
.field private aPo:F

.field private aPp:F

.field private cJn:F

.field private cJo:F

.field private cJp:I

.field private cJq:I

.field private cJr:F

.field private cJs:Z

.field private cJt:Ldef/beb$a;


# direct methods
.method public constructor <init>(Ldef/beb$a;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Ldef/beb;->cJt:Ldef/beb$a;

    const/4 p1, -0x1

    .line 38
    iput p1, p0, Ldef/beb;->cJp:I

    .line 39
    iput p1, p0, Ldef/beb;->cJq:I

    return-void
.end method

.method private G(FF)F
    .locals 1

    const/high16 v0, 0x43b40000    # 360.0f

    rem-float/2addr p2, v0

    rem-float/2addr p1, v0

    sub-float/2addr p2, p1

    .line 106
    iput p2, p0, Ldef/beb;->cJr:F

    .line 108
    iget p1, p0, Ldef/beb;->cJr:F

    const/high16 p2, -0x3ccc0000    # -180.0f

    cmpg-float p1, p1, p2

    if-gez p1, :cond_0

    .line 109
    iget p1, p0, Ldef/beb;->cJr:F

    add-float/2addr p1, v0

    iput p1, p0, Ldef/beb;->cJr:F

    goto :goto_0

    .line 110
    :cond_0
    iget p1, p0, Ldef/beb;->cJr:F

    const/high16 p2, 0x43340000    # 180.0f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_1

    .line 111
    iget p1, p0, Ldef/beb;->cJr:F

    sub-float/2addr p1, v0

    iput p1, p0, Ldef/beb;->cJr:F

    .line 114
    :cond_1
    :goto_0
    iget p1, p0, Ldef/beb;->cJr:F

    return p1
.end method

.method private a(FFFFFFFF)F
    .locals 2

    sub-float/2addr p2, p4

    float-to-double v0, p2

    sub-float/2addr p1, p3

    float-to-double p1, p1

    .line 101
    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide p1

    double-to-float p1, p1

    float-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide p1

    double-to-float p1, p1

    sub-float/2addr p6, p8

    float-to-double p2, p6

    sub-float/2addr p5, p7

    float-to-double p4, p5

    .line 102
    invoke-static {p2, p3, p4, p5}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide p2

    double-to-float p2, p2

    float-to-double p2, p2

    invoke-static {p2, p3}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide p2

    double-to-float p2, p2

    .line 100
    invoke-direct {p0, p1, p2}, Ldef/beb;->G(FF)F

    move-result p1

    return p1
.end method


# virtual methods
.method public arZ()F
    .locals 1

    .line 43
    iget v0, p0, Ldef/beb;->cJr:F

    return v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 15
    .param p1    # Landroid/view/MotionEvent;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    move-object v9, p0

    move-object/from16 v0, p1

    .line 47
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v10, 0x1

    const/4 v4, -0x1

    packed-switch v1, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_1

    .line 92
    :pswitch_1
    iput v4, v9, Ldef/beb;->cJq:I

    goto/16 :goto_1

    .line 56
    :pswitch_2
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iput v1, v9, Ldef/beb;->cJn:F

    .line 57
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, v9, Ldef/beb;->cJo:F

    .line 58
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    iput v0, v9, Ldef/beb;->cJq:I

    .line 59
    iput v3, v9, Ldef/beb;->cJr:F

    .line 60
    iput-boolean v10, v9, Ldef/beb;->cJs:Z

    goto/16 :goto_1

    .line 63
    :pswitch_3
    iget v1, v9, Ldef/beb;->cJp:I

    if-eq v1, v4, :cond_2

    iget v1, v9, Ldef/beb;->cJq:I

    if-eq v1, v4, :cond_2

    .line 64
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v1

    iget v4, v9, Ldef/beb;->cJq:I

    if-le v1, v4, :cond_2

    .line 67
    iget v1, v9, Ldef/beb;->cJp:I

    invoke-virtual {v0, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v11

    .line 68
    iget v1, v9, Ldef/beb;->cJp:I

    invoke-virtual {v0, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v12

    .line 69
    iget v1, v9, Ldef/beb;->cJq:I

    invoke-virtual {v0, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v13

    .line 70
    iget v1, v9, Ldef/beb;->cJq:I

    invoke-virtual {v0, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v14

    .line 72
    iget-boolean v0, v9, Ldef/beb;->cJs:Z

    if-eqz v0, :cond_0

    .line 73
    iput v3, v9, Ldef/beb;->cJr:F

    .line 74
    iput-boolean v2, v9, Ldef/beb;->cJs:Z

    goto :goto_0

    .line 76
    :cond_0
    iget v1, v9, Ldef/beb;->cJn:F

    iget v2, v9, Ldef/beb;->cJo:F

    iget v3, v9, Ldef/beb;->aPo:F

    iget v4, v9, Ldef/beb;->aPp:F

    move-object v0, p0

    move v5, v13

    move v6, v14

    move v7, v11

    move v8, v12

    invoke-direct/range {v0 .. v8}, Ldef/beb;->a(FFFFFFFF)F

    .line 79
    :goto_0
    iget-object v0, v9, Ldef/beb;->cJt:Ldef/beb$a;

    if-eqz v0, :cond_1

    .line 80
    iget-object v0, v9, Ldef/beb;->cJt:Ldef/beb$a;

    invoke-interface {v0, p0}, Ldef/beb$a;->a(Ldef/beb;)Z

    .line 82
    :cond_1
    iput v13, v9, Ldef/beb;->cJn:F

    .line 83
    iput v14, v9, Ldef/beb;->cJo:F

    .line 84
    iput v11, v9, Ldef/beb;->aPo:F

    .line 85
    iput v12, v9, Ldef/beb;->aPp:F

    goto :goto_1

    .line 89
    :pswitch_4
    iput v4, v9, Ldef/beb;->cJp:I

    goto :goto_1

    .line 49
    :pswitch_5
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iput v1, v9, Ldef/beb;->aPo:F

    .line 50
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, v9, Ldef/beb;->aPp:F

    .line 51
    invoke-virtual {v0, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    iput v0, v9, Ldef/beb;->cJp:I

    .line 52
    iput v3, v9, Ldef/beb;->cJr:F

    .line 53
    iput-boolean v10, v9, Ldef/beb;->cJs:Z

    :cond_2
    :goto_1
    return v10

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

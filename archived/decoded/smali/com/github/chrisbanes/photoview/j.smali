.class public Lcom/github/chrisbanes/photoview/j;
.super Ljava/lang/Object;
.source "PhotoViewAttacher.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;
.implements Landroid/view/View$OnTouchListener;
.implements Lcom/github/chrisbanes/photoview/d;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/github/chrisbanes/photoview/j$b;,
        Lcom/github/chrisbanes/photoview/j$a;
    }
.end annotation


# static fields
.field private static final EDGE_LEFT:I = 0x0

.field private static final EDGE_RIGHT:I = 0x1

.field private static aSj:F = 1.75f

.field private static aSk:F = 1.0f

.field private static aSl:I = 0xc8

.field private static final aSm:I = -0x1

.field private static final aSn:I = 0x2

.field private static aSo:I = 0x1

.field private static lJ:F = 3.0f


# instance fields
.field private Gw:F

.field private aSA:Lcom/github/chrisbanes/photoview/e;

.field private aSB:Lcom/github/chrisbanes/photoview/g;

.field private aSC:Lcom/github/chrisbanes/photoview/f;

.field private aSD:Lcom/github/chrisbanes/photoview/h;

.field private aSE:Lcom/github/chrisbanes/photoview/i;

.field private aSF:Lcom/github/chrisbanes/photoview/j$b;

.field private aSG:I

.field private aSH:F

.field private aSI:Z

.field private aSJ:Landroid/widget/ImageView$ScaleType;

.field private aSp:I

.field private aSq:F

.field private aSr:F

.field private aSs:Z

.field private aSt:Z

.field private aSu:Landroid/view/GestureDetector;

.field private aSv:Lcom/github/chrisbanes/photoview/c;

.field private final aSw:Landroid/graphics/Matrix;

.field private final aSx:Landroid/graphics/Matrix;

.field private final aSy:Landroid/graphics/Matrix;

.field private final aSz:Landroid/graphics/RectF;

.field private mImageView:Landroid/widget/ImageView;

.field private mInterpolator:Landroid/view/animation/Interpolator;

.field private mLongClickListener:Landroid/view/View$OnLongClickListener;

.field private final mMatrixValues:[F

.field private mOnClickListener:Landroid/view/View$OnClickListener;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/widget/ImageView;)V
    .locals 2

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    new-instance v0, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    iput-object v0, p0, Lcom/github/chrisbanes/photoview/j;->mInterpolator:Landroid/view/animation/Interpolator;

    .line 56
    sget v0, Lcom/github/chrisbanes/photoview/j;->aSl:I

    iput v0, p0, Lcom/github/chrisbanes/photoview/j;->aSp:I

    .line 57
    sget v0, Lcom/github/chrisbanes/photoview/j;->aSk:F

    iput v0, p0, Lcom/github/chrisbanes/photoview/j;->Gw:F

    .line 58
    sget v0, Lcom/github/chrisbanes/photoview/j;->aSj:F

    iput v0, p0, Lcom/github/chrisbanes/photoview/j;->aSq:F

    .line 59
    sget v0, Lcom/github/chrisbanes/photoview/j;->lJ:F

    iput v0, p0, Lcom/github/chrisbanes/photoview/j;->aSr:F

    const/4 v0, 0x1

    .line 61
    iput-boolean v0, p0, Lcom/github/chrisbanes/photoview/j;->aSs:Z

    const/4 v1, 0x0

    .line 62
    iput-boolean v1, p0, Lcom/github/chrisbanes/photoview/j;->aSt:Z

    .line 71
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, p0, Lcom/github/chrisbanes/photoview/j;->aSw:Landroid/graphics/Matrix;

    .line 72
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, p0, Lcom/github/chrisbanes/photoview/j;->aSx:Landroid/graphics/Matrix;

    .line 73
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, p0, Lcom/github/chrisbanes/photoview/j;->aSy:Landroid/graphics/Matrix;

    .line 74
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lcom/github/chrisbanes/photoview/j;->aSz:Landroid/graphics/RectF;

    const/16 v1, 0x9

    .line 75
    new-array v1, v1, [F

    iput-object v1, p0, Lcom/github/chrisbanes/photoview/j;->mMatrixValues:[F

    const/4 v1, 0x2

    .line 87
    iput v1, p0, Lcom/github/chrisbanes/photoview/j;->aSG:I

    .line 90
    iput-boolean v0, p0, Lcom/github/chrisbanes/photoview/j;->aSI:Z

    .line 91
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    iput-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSJ:Landroid/widget/ImageView$ScaleType;

    .line 94
    iput-object p1, p0, Lcom/github/chrisbanes/photoview/j;->mImageView:Landroid/widget/ImageView;

    .line 95
    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 96
    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 98
    invoke-virtual {p1}, Landroid/widget/ImageView;->isInEditMode()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 102
    iput v0, p0, Lcom/github/chrisbanes/photoview/j;->aSH:F

    .line 105
    new-instance v0, Lcom/github/chrisbanes/photoview/c;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/github/chrisbanes/photoview/c;-><init>(Landroid/content/Context;Lcom/github/chrisbanes/photoview/d;)V

    iput-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSv:Lcom/github/chrisbanes/photoview/c;

    .line 107
    new-instance v0, Landroid/view/GestureDetector;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    new-instance v1, Lcom/github/chrisbanes/photoview/j$1;

    invoke-direct {v1, p0}, Lcom/github/chrisbanes/photoview/j$1;-><init>(Lcom/github/chrisbanes/photoview/j;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSu:Landroid/view/GestureDetector;

    .line 136
    iget-object p1, p0, Lcom/github/chrisbanes/photoview/j;->aSu:Landroid/view/GestureDetector;

    new-instance v0, Lcom/github/chrisbanes/photoview/j$2;

    invoke-direct {v0, p0}, Lcom/github/chrisbanes/photoview/j$2;-><init>(Lcom/github/chrisbanes/photoview/j;)V

    invoke-virtual {p1, v0}, Landroid/view/GestureDetector;->setOnDoubleTapListener(Landroid/view/GestureDetector$OnDoubleTapListener;)V

    return-void
.end method

.method private GN()Landroid/graphics/Matrix;
    .locals 2

    .line 509
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSx:Landroid/graphics/Matrix;

    iget-object v1, p0, Lcom/github/chrisbanes/photoview/j;->aSw:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 510
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSx:Landroid/graphics/Matrix;

    iget-object v1, p0, Lcom/github/chrisbanes/photoview/j;->aSy:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->postConcat(Landroid/graphics/Matrix;)Z

    .line 511
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSx:Landroid/graphics/Matrix;

    return-object v0
.end method

.method private GO()V
    .locals 1

    .line 538
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSy:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 539
    iget v0, p0, Lcom/github/chrisbanes/photoview/j;->aSH:F

    invoke-virtual {p0, v0}, Lcom/github/chrisbanes/photoview/j;->setRotationBy(F)V

    .line 540
    invoke-direct {p0}, Lcom/github/chrisbanes/photoview/j;->GN()Landroid/graphics/Matrix;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/github/chrisbanes/photoview/j;->f(Landroid/graphics/Matrix;)V

    .line 541
    invoke-direct {p0}, Lcom/github/chrisbanes/photoview/j;->GQ()Z

    return-void
.end method

.method private GP()V
    .locals 1

    .line 560
    invoke-direct {p0}, Lcom/github/chrisbanes/photoview/j;->GQ()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 561
    invoke-direct {p0}, Lcom/github/chrisbanes/photoview/j;->GN()Landroid/graphics/Matrix;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/github/chrisbanes/photoview/j;->f(Landroid/graphics/Matrix;)V

    :cond_0
    return-void
.end method

.method private GQ()Z
    .locals 9

    .line 653
    invoke-direct {p0}, Lcom/github/chrisbanes/photoview/j;->GN()Landroid/graphics/Matrix;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/github/chrisbanes/photoview/j;->g(Landroid/graphics/Matrix;)Landroid/graphics/RectF;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 658
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v3

    .line 661
    iget-object v4, p0, Lcom/github/chrisbanes/photoview/j;->mImageView:Landroid/widget/ImageView;

    invoke-direct {p0, v4}, Lcom/github/chrisbanes/photoview/j;->c(Landroid/widget/ImageView;)I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    const/4 v6, 0x0

    cmpg-float v7, v2, v4

    if-gtz v7, :cond_1

    .line 663
    sget-object v7, Lcom/github/chrisbanes/photoview/j$3;->$SwitchMap$android$widget$ImageView$ScaleType:[I

    iget-object v8, p0, Lcom/github/chrisbanes/photoview/j;->aSJ:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v8}, Landroid/widget/ImageView$ScaleType;->ordinal()I

    move-result v8

    aget v7, v7, v8

    packed-switch v7, :pswitch_data_0

    sub-float/2addr v4, v2

    div-float/2addr v4, v5

    .line 671
    iget v2, v0, Landroid/graphics/RectF;->top:F

    sub-float v2, v4, v2

    goto :goto_0

    :pswitch_0
    sub-float/2addr v4, v2

    .line 668
    iget v2, v0, Landroid/graphics/RectF;->top:F

    sub-float v2, v4, v2

    goto :goto_0

    .line 665
    :pswitch_1
    iget v2, v0, Landroid/graphics/RectF;->top:F

    neg-float v2, v2

    goto :goto_0

    .line 674
    :cond_1
    iget v2, v0, Landroid/graphics/RectF;->top:F

    cmpl-float v2, v2, v6

    if-lez v2, :cond_2

    .line 675
    iget v2, v0, Landroid/graphics/RectF;->top:F

    neg-float v2, v2

    goto :goto_0

    .line 676
    :cond_2
    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    cmpg-float v2, v2, v4

    if-gez v2, :cond_3

    .line 677
    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    sub-float v2, v4, v2

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    .line 680
    :goto_0
    iget-object v4, p0, Lcom/github/chrisbanes/photoview/j;->mImageView:Landroid/widget/ImageView;

    invoke-direct {p0, v4}, Lcom/github/chrisbanes/photoview/j;->b(Landroid/widget/ImageView;)I

    move-result v4

    int-to-float v4, v4

    const/4 v7, 0x1

    cmpg-float v8, v3, v4

    if-gtz v8, :cond_4

    .line 682
    sget-object v1, Lcom/github/chrisbanes/photoview/j$3;->$SwitchMap$android$widget$ImageView$ScaleType:[I

    iget-object v6, p0, Lcom/github/chrisbanes/photoview/j;->aSJ:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6}, Landroid/widget/ImageView$ScaleType;->ordinal()I

    move-result v6

    aget v1, v1, v6

    packed-switch v1, :pswitch_data_1

    sub-float/2addr v4, v3

    div-float/2addr v4, v5

    .line 690
    iget v0, v0, Landroid/graphics/RectF;->left:F

    sub-float/2addr v4, v0

    :goto_1
    move v6, v4

    goto :goto_2

    :pswitch_2
    sub-float/2addr v4, v3

    .line 687
    iget v0, v0, Landroid/graphics/RectF;->left:F

    sub-float/2addr v4, v0

    goto :goto_1

    .line 684
    :pswitch_3
    iget v0, v0, Landroid/graphics/RectF;->left:F

    neg-float v0, v0

    move v6, v0

    :goto_2
    const/4 v0, 0x2

    .line 693
    iput v0, p0, Lcom/github/chrisbanes/photoview/j;->aSG:I

    goto :goto_3

    .line 694
    :cond_4
    iget v3, v0, Landroid/graphics/RectF;->left:F

    cmpl-float v3, v3, v6

    if-lez v3, :cond_5

    .line 695
    iput v1, p0, Lcom/github/chrisbanes/photoview/j;->aSG:I

    .line 696
    iget v0, v0, Landroid/graphics/RectF;->left:F

    neg-float v6, v0

    goto :goto_3

    .line 697
    :cond_5
    iget v1, v0, Landroid/graphics/RectF;->right:F

    cmpg-float v1, v1, v4

    if-gez v1, :cond_6

    .line 698
    iget v0, v0, Landroid/graphics/RectF;->right:F

    sub-float v6, v4, v0

    .line 699
    iput v7, p0, Lcom/github/chrisbanes/photoview/j;->aSG:I

    goto :goto_3

    :cond_6
    const/4 v0, -0x1

    .line 701
    iput v0, p0, Lcom/github/chrisbanes/photoview/j;->aSG:I

    .line 705
    :goto_3
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSy:Landroid/graphics/Matrix;

    invoke-virtual {v0, v6, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    return v7

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x2
        :pswitch_3
        :pswitch_2
    .end packed-switch
.end method

.method private GR()V
    .locals 1

    .line 718
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSF:Lcom/github/chrisbanes/photoview/j$b;

    if-eqz v0, :cond_0

    .line 719
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSF:Lcom/github/chrisbanes/photoview/j$b;

    invoke-virtual {v0}, Lcom/github/chrisbanes/photoview/j$b;->GR()V

    const/4 v0, 0x0

    .line 720
    iput-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSF:Lcom/github/chrisbanes/photoview/j$b;

    :cond_0
    return-void
.end method

.method static synthetic GS()F
    .locals 1

    .line 40
    sget v0, Lcom/github/chrisbanes/photoview/j;->aSk:F

    return v0
.end method

.method static synthetic GT()I
    .locals 1

    .line 40
    sget v0, Lcom/github/chrisbanes/photoview/j;->aSo:I

    return v0
.end method

.method private a(Landroid/graphics/Matrix;I)F
    .locals 1

    .line 530
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->mMatrixValues:[F

    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->getValues([F)V

    .line 531
    iget-object p1, p0, Lcom/github/chrisbanes/photoview/j;->mMatrixValues:[F

    aget p1, p1, p2

    return p1
.end method

.method static synthetic a(Lcom/github/chrisbanes/photoview/j;)Landroid/view/View$OnLongClickListener;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/github/chrisbanes/photoview/j;->mLongClickListener:Landroid/view/View$OnLongClickListener;

    return-object p0
.end method

.method static synthetic a(Lcom/github/chrisbanes/photoview/j;Landroid/graphics/Matrix;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lcom/github/chrisbanes/photoview/j;->f(Landroid/graphics/Matrix;)V

    return-void
.end method

.method private b(Landroid/widget/ImageView;)I
    .locals 2

    .line 710
    invoke-virtual {p1}, Landroid/widget/ImageView;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/widget/ImageView;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p1}, Landroid/widget/ImageView;->getPaddingRight()I

    move-result p1

    sub-int/2addr v0, p1

    return v0
.end method

.method static synthetic b(Lcom/github/chrisbanes/photoview/j;)Landroid/widget/ImageView;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/github/chrisbanes/photoview/j;->mImageView:Landroid/widget/ImageView;

    return-object p0
.end method

.method private c(Landroid/widget/ImageView;)I
    .locals 2

    .line 714
    invoke-virtual {p1}, Landroid/widget/ImageView;->getHeight()I

    move-result v0

    invoke-virtual {p1}, Landroid/widget/ImageView;->getPaddingTop()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p1}, Landroid/widget/ImageView;->getPaddingBottom()I

    move-result p1

    sub-int/2addr v0, p1

    return v0
.end method

.method static synthetic c(Lcom/github/chrisbanes/photoview/j;)Lcom/github/chrisbanes/photoview/i;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/github/chrisbanes/photoview/j;->aSE:Lcom/github/chrisbanes/photoview/i;

    return-object p0
.end method

.method static synthetic d(Lcom/github/chrisbanes/photoview/j;)Landroid/view/View$OnClickListener;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/github/chrisbanes/photoview/j;->mOnClickListener:Landroid/view/View$OnClickListener;

    return-object p0
.end method

.method static synthetic e(Lcom/github/chrisbanes/photoview/j;)Lcom/github/chrisbanes/photoview/g;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/github/chrisbanes/photoview/j;->aSB:Lcom/github/chrisbanes/photoview/g;

    return-object p0
.end method

.method static synthetic f(Lcom/github/chrisbanes/photoview/j;)Lcom/github/chrisbanes/photoview/f;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/github/chrisbanes/photoview/j;->aSC:Lcom/github/chrisbanes/photoview/f;

    return-object p0
.end method

.method private f(Landroid/graphics/Matrix;)V
    .locals 1

    .line 545
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    .line 548
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSA:Lcom/github/chrisbanes/photoview/e;

    if-eqz v0, :cond_0

    .line 549
    invoke-direct {p0, p1}, Lcom/github/chrisbanes/photoview/j;->g(Landroid/graphics/Matrix;)Landroid/graphics/RectF;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 551
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSA:Lcom/github/chrisbanes/photoview/e;

    invoke-interface {v0, p1}, Lcom/github/chrisbanes/photoview/e;->a(Landroid/graphics/RectF;)V

    :cond_0
    return-void
.end method

.method static synthetic g(Lcom/github/chrisbanes/photoview/j;)I
    .locals 0

    .line 40
    iget p0, p0, Lcom/github/chrisbanes/photoview/j;->aSp:I

    return p0
.end method

.method private g(Landroid/graphics/Matrix;)Landroid/graphics/RectF;
    .locals 4

    .line 572
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 574
    iget-object v1, p0, Lcom/github/chrisbanes/photoview/j;->aSz:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    int-to-float v2, v2

    .line 575
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    int-to-float v0, v0

    const/4 v3, 0x0

    .line 574
    invoke-virtual {v1, v3, v3, v2, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 576
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSz:Landroid/graphics/RectF;

    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 577
    iget-object p1, p0, Lcom/github/chrisbanes/photoview/j;->aSz:Landroid/graphics/RectF;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method static synthetic h(Lcom/github/chrisbanes/photoview/j;)Landroid/view/animation/Interpolator;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/github/chrisbanes/photoview/j;->mInterpolator:Landroid/view/animation/Interpolator;

    return-object p0
.end method

.method static synthetic i(Lcom/github/chrisbanes/photoview/j;)Landroid/graphics/Matrix;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/github/chrisbanes/photoview/j;->aSy:Landroid/graphics/Matrix;

    return-object p0
.end method

.method static synthetic j(Lcom/github/chrisbanes/photoview/j;)Landroid/graphics/Matrix;
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/github/chrisbanes/photoview/j;->GN()Landroid/graphics/Matrix;

    move-result-object p0

    return-object p0
.end method

.method private s(Landroid/graphics/drawable/Drawable;)V
    .locals 8

    if-nez p1, :cond_0

    return-void

    .line 592
    :cond_0
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->mImageView:Landroid/widget/ImageView;

    invoke-direct {p0, v0}, Lcom/github/chrisbanes/photoview/j;->b(Landroid/widget/ImageView;)I

    move-result v0

    int-to-float v0, v0

    .line 593
    iget-object v1, p0, Lcom/github/chrisbanes/photoview/j;->mImageView:Landroid/widget/ImageView;

    invoke-direct {p0, v1}, Lcom/github/chrisbanes/photoview/j;->c(Landroid/widget/ImageView;)I

    move-result v1

    int-to-float v1, v1

    .line 594
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    .line 595
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p1

    .line 597
    iget-object v3, p0, Lcom/github/chrisbanes/photoview/j;->aSw:Landroid/graphics/Matrix;

    invoke-virtual {v3}, Landroid/graphics/Matrix;->reset()V

    int-to-float v2, v2

    div-float v3, v0, v2

    int-to-float p1, p1

    div-float v4, v1, p1

    .line 602
    iget-object v5, p0, Lcom/github/chrisbanes/photoview/j;->aSJ:Landroid/widget/ImageView$ScaleType;

    sget-object v6, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    const/high16 v7, 0x40000000    # 2.0f

    if-ne v5, v6, :cond_1

    .line 603
    iget-object v3, p0, Lcom/github/chrisbanes/photoview/j;->aSw:Landroid/graphics/Matrix;

    sub-float/2addr v0, v2

    div-float/2addr v0, v7

    sub-float/2addr v1, p1

    div-float/2addr v1, v7

    invoke-virtual {v3, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto/16 :goto_0

    .line 606
    :cond_1
    iget-object v5, p0, Lcom/github/chrisbanes/photoview/j;->aSJ:Landroid/widget/ImageView$ScaleType;

    sget-object v6, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    if-ne v5, v6, :cond_2

    .line 607
    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 608
    iget-object v4, p0, Lcom/github/chrisbanes/photoview/j;->aSw:Landroid/graphics/Matrix;

    invoke-virtual {v4, v3, v3}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 609
    iget-object v4, p0, Lcom/github/chrisbanes/photoview/j;->aSw:Landroid/graphics/Matrix;

    mul-float v2, v2, v3

    sub-float/2addr v0, v2

    div-float/2addr v0, v7

    mul-float p1, p1, v3

    sub-float/2addr v1, p1

    div-float/2addr v1, v7

    invoke-virtual {v4, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_0

    .line 612
    :cond_2
    iget-object v5, p0, Lcom/github/chrisbanes/photoview/j;->aSJ:Landroid/widget/ImageView$ScaleType;

    sget-object v6, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    if-ne v5, v6, :cond_3

    const/high16 v5, 0x3f800000    # 1.0f

    .line 613
    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v5, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 614
    iget-object v4, p0, Lcom/github/chrisbanes/photoview/j;->aSw:Landroid/graphics/Matrix;

    invoke-virtual {v4, v3, v3}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 615
    iget-object v4, p0, Lcom/github/chrisbanes/photoview/j;->aSw:Landroid/graphics/Matrix;

    mul-float v2, v2, v3

    sub-float/2addr v0, v2

    div-float/2addr v0, v7

    mul-float p1, p1, v3

    sub-float/2addr v1, p1

    div-float/2addr v1, v7

    invoke-virtual {v4, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_0

    .line 619
    :cond_3
    new-instance v3, Landroid/graphics/RectF;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v4, v2, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 620
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5, v4, v4, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 622
    iget v0, p0, Lcom/github/chrisbanes/photoview/j;->aSH:F

    float-to-int v0, v0

    rem-int/lit16 v0, v0, 0xb4

    if-eqz v0, :cond_4

    .line 623
    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3, v4, v4, p1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 626
    :cond_4
    sget-object p1, Lcom/github/chrisbanes/photoview/j$3;->$SwitchMap$android$widget$ImageView$ScaleType:[I

    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSJ:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0}, Landroid/widget/ImageView$ScaleType;->ordinal()I

    move-result v0

    aget p1, p1, v0

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 640
    :pswitch_0
    iget-object p1, p0, Lcom/github/chrisbanes/photoview/j;->aSw:Landroid/graphics/Matrix;

    sget-object v0, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {p1, v3, v5, v0}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    goto :goto_0

    .line 636
    :pswitch_1
    iget-object p1, p0, Lcom/github/chrisbanes/photoview/j;->aSw:Landroid/graphics/Matrix;

    sget-object v0, Landroid/graphics/Matrix$ScaleToFit;->END:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {p1, v3, v5, v0}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    goto :goto_0

    .line 632
    :pswitch_2
    iget-object p1, p0, Lcom/github/chrisbanes/photoview/j;->aSw:Landroid/graphics/Matrix;

    sget-object v0, Landroid/graphics/Matrix$ScaleToFit;->START:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {p1, v3, v5, v0}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    goto :goto_0

    .line 628
    :pswitch_3
    iget-object p1, p0, Lcom/github/chrisbanes/photoview/j;->aSw:Landroid/graphics/Matrix;

    sget-object v0, Landroid/graphics/Matrix$ScaleToFit;->CENTER:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {p1, v3, v5, v0}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    .line 648
    :goto_0
    invoke-direct {p0}, Lcom/github/chrisbanes/photoview/j;->GO()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public GM()Z
    .locals 1

    .line 210
    iget-boolean v0, p0, Lcom/github/chrisbanes/photoview/j;->aSI:Z

    return v0
.end method

.method public a(Landroid/view/animation/Interpolator;)V
    .locals 0

    .line 467
    iput-object p1, p0, Lcom/github/chrisbanes/photoview/j;->mInterpolator:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public am(F)V
    .locals 1

    const/high16 v0, 0x43b40000    # 360.0f

    rem-float/2addr p1, v0

    .line 235
    iput p1, p0, Lcom/github/chrisbanes/photoview/j;->aSH:F

    .line 236
    invoke-virtual {p0}, Lcom/github/chrisbanes/photoview/j;->update()V

    .line 237
    iget p1, p0, Lcom/github/chrisbanes/photoview/j;->aSH:F

    invoke-virtual {p0, p1}, Lcom/github/chrisbanes/photoview/j;->setRotationBy(F)V

    .line 238
    invoke-direct {p0}, Lcom/github/chrisbanes/photoview/j;->GP()V

    return-void
.end method

.method public c(FFFF)V
    .locals 1

    .line 308
    new-instance p1, Lcom/github/chrisbanes/photoview/j$b;

    iget-object p2, p0, Lcom/github/chrisbanes/photoview/j;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {p2}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p0, p2}, Lcom/github/chrisbanes/photoview/j$b;-><init>(Lcom/github/chrisbanes/photoview/j;Landroid/content/Context;)V

    iput-object p1, p0, Lcom/github/chrisbanes/photoview/j;->aSF:Lcom/github/chrisbanes/photoview/j$b;

    .line 309
    iget-object p1, p0, Lcom/github/chrisbanes/photoview/j;->aSF:Lcom/github/chrisbanes/photoview/j$b;

    iget-object p2, p0, Lcom/github/chrisbanes/photoview/j;->mImageView:Landroid/widget/ImageView;

    invoke-direct {p0, p2}, Lcom/github/chrisbanes/photoview/j;->b(Landroid/widget/ImageView;)I

    move-result p2

    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->mImageView:Landroid/widget/ImageView;

    .line 310
    invoke-direct {p0, v0}, Lcom/github/chrisbanes/photoview/j;->c(Landroid/widget/ImageView;)I

    move-result v0

    float-to-int p3, p3

    float-to-int p4, p4

    .line 309
    invoke-virtual {p1, p2, v0, p3, p4}, Lcom/github/chrisbanes/photoview/j$b;->j(IIII)V

    .line 311
    iget-object p1, p0, Lcom/github/chrisbanes/photoview/j;->mImageView:Landroid/widget/ImageView;

    iget-object p2, p0, Lcom/github/chrisbanes/photoview/j;->aSF:Lcom/github/chrisbanes/photoview/j$b;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public c(Landroid/graphics/Matrix;)V
    .locals 1

    .line 498
    invoke-direct {p0}, Lcom/github/chrisbanes/photoview/j;->GN()Landroid/graphics/Matrix;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    return-void
.end method

.method public d(Landroid/graphics/Matrix;)Z
    .locals 1

    if-eqz p1, :cond_1

    .line 223
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 227
    :cond_0
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSy:Landroid/graphics/Matrix;

    invoke-virtual {v0, p1}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 228
    invoke-direct {p0}, Lcom/github/chrisbanes/photoview/j;->GN()Landroid/graphics/Matrix;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/github/chrisbanes/photoview/j;->f(Landroid/graphics/Matrix;)V

    .line 229
    invoke-direct {p0}, Lcom/github/chrisbanes/photoview/j;->GQ()Z

    const/4 p1, 0x1

    return p1

    .line 220
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Matrix cannot be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public e(Landroid/graphics/Matrix;)V
    .locals 1

    .line 505
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSy:Landroid/graphics/Matrix;

    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    return-void
.end method

.method public f(FFF)V
    .locals 3

    .line 322
    invoke-virtual {p0}, Lcom/github/chrisbanes/photoview/j;->getScale()F

    move-result v0

    iget v1, p0, Lcom/github/chrisbanes/photoview/j;->aSr:F

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_0

    cmpg-float v0, p1, v2

    if-gez v0, :cond_3

    :cond_0
    invoke-virtual {p0}, Lcom/github/chrisbanes/photoview/j;->getScale()F

    move-result v0

    iget v1, p0, Lcom/github/chrisbanes/photoview/j;->Gw:F

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_1

    cmpl-float v0, p1, v2

    if-lez v0, :cond_3

    .line 323
    :cond_1
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSD:Lcom/github/chrisbanes/photoview/h;

    if-eqz v0, :cond_2

    .line 324
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSD:Lcom/github/chrisbanes/photoview/h;

    invoke-interface {v0, p1, p2, p3}, Lcom/github/chrisbanes/photoview/h;->g(FFF)V

    .line 326
    :cond_2
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSy:Landroid/graphics/Matrix;

    invoke-virtual {v0, p1, p1, p2, p3}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 327
    invoke-direct {p0}, Lcom/github/chrisbanes/photoview/j;->GP()V

    :cond_3
    return-void
.end method

.method public getDisplayRect()Landroid/graphics/RectF;
    .locals 1

    .line 214
    invoke-direct {p0}, Lcom/github/chrisbanes/photoview/j;->GQ()Z

    .line 215
    invoke-direct {p0}, Lcom/github/chrisbanes/photoview/j;->GN()Landroid/graphics/Matrix;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/github/chrisbanes/photoview/j;->g(Landroid/graphics/Matrix;)Landroid/graphics/RectF;

    move-result-object v0

    return-object v0
.end method

.method public getImageMatrix()Landroid/graphics/Matrix;
    .locals 1

    .line 515
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSx:Landroid/graphics/Matrix;

    return-object v0
.end method

.method public getMaximumScale()F
    .locals 1

    .line 260
    iget v0, p0, Lcom/github/chrisbanes/photoview/j;->aSr:F

    return v0
.end method

.method public getMediumScale()F
    .locals 1

    .line 256
    iget v0, p0, Lcom/github/chrisbanes/photoview/j;->aSq:F

    return v0
.end method

.method public getMinimumScale()F
    .locals 1

    .line 252
    iget v0, p0, Lcom/github/chrisbanes/photoview/j;->Gw:F

    return v0
.end method

.method public getScale()F
    .locals 6

    .line 264
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSy:Landroid/graphics/Matrix;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/github/chrisbanes/photoview/j;->a(Landroid/graphics/Matrix;I)F

    move-result v0

    float-to-double v0, v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-float v0, v0

    iget-object v1, p0, Lcom/github/chrisbanes/photoview/j;->aSy:Landroid/graphics/Matrix;

    const/4 v4, 0x3

    invoke-direct {p0, v1, v4}, Lcom/github/chrisbanes/photoview/j;->a(Landroid/graphics/Matrix;I)F

    move-result v1

    float-to-double v4, v1

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-float v1, v1

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    return v0
.end method

.method public getScaleType()Landroid/widget/ImageView$ScaleType;
    .locals 1

    .line 268
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSJ:Landroid/widget/ImageView$ScaleType;

    return-object v0
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 317
    iget-object p1, p0, Lcom/github/chrisbanes/photoview/j;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/github/chrisbanes/photoview/j;->s(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 10

    .line 335
    iget-boolean v0, p0, Lcom/github/chrisbanes/photoview/j;->aSI:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_7

    move-object v0, p1

    check-cast v0, Landroid/widget/ImageView;

    invoke-static {v0}, Lcom/github/chrisbanes/photoview/l;->d(Landroid/widget/ImageView;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 336
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v3, 0x3

    if-eq v0, v3, :cond_1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 338
    :pswitch_0
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 342
    invoke-interface {p1, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 347
    :cond_0
    invoke-direct {p0}, Lcom/github/chrisbanes/photoview/j;->GR()V

    goto :goto_0

    .line 354
    :cond_1
    :pswitch_1
    invoke-virtual {p0}, Lcom/github/chrisbanes/photoview/j;->getScale()F

    move-result v0

    iget v3, p0, Lcom/github/chrisbanes/photoview/j;->Gw:F

    cmpg-float v0, v0, v3

    if-gez v0, :cond_2

    .line 355
    invoke-virtual {p0}, Lcom/github/chrisbanes/photoview/j;->getDisplayRect()Landroid/graphics/RectF;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 357
    new-instance v9, Lcom/github/chrisbanes/photoview/j$a;

    invoke-virtual {p0}, Lcom/github/chrisbanes/photoview/j;->getScale()F

    move-result v5

    iget v6, p0, Lcom/github/chrisbanes/photoview/j;->Gw:F

    .line 358
    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    move-object v3, v9

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/github/chrisbanes/photoview/j$a;-><init>(Lcom/github/chrisbanes/photoview/j;FFFF)V

    .line 357
    invoke-virtual {p1, v9}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    const/4 p1, 0x1

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    .line 366
    :goto_1
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSv:Lcom/github/chrisbanes/photoview/c;

    if-eqz v0, :cond_6

    .line 367
    iget-object p1, p0, Lcom/github/chrisbanes/photoview/j;->aSv:Lcom/github/chrisbanes/photoview/c;

    invoke-virtual {p1}, Lcom/github/chrisbanes/photoview/c;->GL()Z

    move-result p1

    .line 368
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSv:Lcom/github/chrisbanes/photoview/c;

    invoke-virtual {v0}, Lcom/github/chrisbanes/photoview/c;->isDragging()Z

    move-result v0

    .line 370
    iget-object v3, p0, Lcom/github/chrisbanes/photoview/j;->aSv:Lcom/github/chrisbanes/photoview/c;

    invoke-virtual {v3, p2}, Lcom/github/chrisbanes/photoview/c;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v3

    if-nez p1, :cond_3

    .line 372
    iget-object p1, p0, Lcom/github/chrisbanes/photoview/j;->aSv:Lcom/github/chrisbanes/photoview/c;

    invoke-virtual {p1}, Lcom/github/chrisbanes/photoview/c;->GL()Z

    move-result p1

    if-nez p1, :cond_3

    const/4 p1, 0x1

    goto :goto_2

    :cond_3
    const/4 p1, 0x0

    :goto_2
    if-nez v0, :cond_4

    .line 373
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSv:Lcom/github/chrisbanes/photoview/c;

    invoke-virtual {v0}, Lcom/github/chrisbanes/photoview/c;->isDragging()Z

    move-result v0

    if-nez v0, :cond_4

    const/4 v0, 0x1

    goto :goto_3

    :cond_4
    const/4 v0, 0x0

    :goto_3
    if-eqz p1, :cond_5

    if-eqz v0, :cond_5

    const/4 v1, 0x1

    .line 375
    :cond_5
    iput-boolean v1, p0, Lcom/github/chrisbanes/photoview/j;->aSt:Z

    move v1, v3

    goto :goto_4

    :cond_6
    move v1, p1

    .line 379
    :goto_4
    iget-object p1, p0, Lcom/github/chrisbanes/photoview/j;->aSu:Landroid/view/GestureDetector;

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/github/chrisbanes/photoview/j;->aSu:Landroid/view/GestureDetector;

    invoke-virtual {p1, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_7

    const/4 v1, 0x1

    :cond_7
    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public r(FF)V
    .locals 3

    .line 273
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSv:Lcom/github/chrisbanes/photoview/c;

    invoke-virtual {v0}, Lcom/github/chrisbanes/photoview/c;->GL()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 277
    :cond_0
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSy:Landroid/graphics/Matrix;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 278
    invoke-direct {p0}, Lcom/github/chrisbanes/photoview/j;->GP()V

    .line 289
    iget-object p2, p0, Lcom/github/chrisbanes/photoview/j;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {p2}, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    .line 290
    iget-boolean v0, p0, Lcom/github/chrisbanes/photoview/j;->aSs:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSv:Lcom/github/chrisbanes/photoview/c;

    invoke-virtual {v0}, Lcom/github/chrisbanes/photoview/c;->GL()Z

    move-result v0

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/github/chrisbanes/photoview/j;->aSt:Z

    if-nez v0, :cond_3

    .line 291
    iget v0, p0, Lcom/github/chrisbanes/photoview/j;->aSG:I

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    iget v0, p0, Lcom/github/chrisbanes/photoview/j;->aSG:I

    if-nez v0, :cond_1

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, v0

    if-gez v0, :cond_2

    :cond_1
    iget v0, p0, Lcom/github/chrisbanes/photoview/j;->aSG:I

    if-ne v0, v1, :cond_4

    const/high16 v0, -0x40800000    # -1.0f

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_4

    :cond_2
    if-eqz p2, :cond_4

    const/4 p1, 0x0

    .line 295
    invoke-interface {p2, p1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_0

    :cond_3
    if-eqz p2, :cond_4

    .line 300
    invoke-interface {p2, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_4
    :goto_0
    return-void
.end method

.method public setAllowParentInterceptOnEdge(Z)V
    .locals 0

    .line 389
    iput-boolean p1, p0, Lcom/github/chrisbanes/photoview/j;->aSs:Z

    return-void
.end method

.method public setMaximumScale(F)V
    .locals 2

    .line 403
    iget v0, p0, Lcom/github/chrisbanes/photoview/j;->Gw:F

    iget v1, p0, Lcom/github/chrisbanes/photoview/j;->aSq:F

    invoke-static {v0, v1, p1}, Lcom/github/chrisbanes/photoview/l;->h(FFF)V

    .line 404
    iput p1, p0, Lcom/github/chrisbanes/photoview/j;->aSr:F

    return-void
.end method

.method public setMediumScale(F)V
    .locals 2

    .line 398
    iget v0, p0, Lcom/github/chrisbanes/photoview/j;->Gw:F

    iget v1, p0, Lcom/github/chrisbanes/photoview/j;->aSr:F

    invoke-static {v0, p1, v1}, Lcom/github/chrisbanes/photoview/l;->h(FFF)V

    .line 399
    iput p1, p0, Lcom/github/chrisbanes/photoview/j;->aSq:F

    return-void
.end method

.method public setMinimumScale(F)V
    .locals 2

    .line 393
    iget v0, p0, Lcom/github/chrisbanes/photoview/j;->aSq:F

    iget v1, p0, Lcom/github/chrisbanes/photoview/j;->aSr:F

    invoke-static {p1, v0, v1}, Lcom/github/chrisbanes/photoview/l;->h(FFF)V

    .line 394
    iput p1, p0, Lcom/github/chrisbanes/photoview/j;->Gw:F

    return-void
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 419
    iput-object p1, p0, Lcom/github/chrisbanes/photoview/j;->mOnClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public setOnDoubleTapListener(Landroid/view/GestureDetector$OnDoubleTapListener;)V
    .locals 1

    .line 198
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSu:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->setOnDoubleTapListener(Landroid/view/GestureDetector$OnDoubleTapListener;)V

    return-void
.end method

.method public setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    .locals 0

    .line 415
    iput-object p1, p0, Lcom/github/chrisbanes/photoview/j;->mLongClickListener:Landroid/view/View$OnLongClickListener;

    return-void
.end method

.method public setOnMatrixChangeListener(Lcom/github/chrisbanes/photoview/e;)V
    .locals 0

    .line 423
    iput-object p1, p0, Lcom/github/chrisbanes/photoview/j;->aSA:Lcom/github/chrisbanes/photoview/e;

    return-void
.end method

.method public setOnOutsidePhotoTapListener(Lcom/github/chrisbanes/photoview/f;)V
    .locals 0

    .line 431
    iput-object p1, p0, Lcom/github/chrisbanes/photoview/j;->aSC:Lcom/github/chrisbanes/photoview/f;

    return-void
.end method

.method public setOnPhotoTapListener(Lcom/github/chrisbanes/photoview/g;)V
    .locals 0

    .line 427
    iput-object p1, p0, Lcom/github/chrisbanes/photoview/j;->aSB:Lcom/github/chrisbanes/photoview/g;

    return-void
.end method

.method public setOnScaleChangeListener(Lcom/github/chrisbanes/photoview/h;)V
    .locals 0

    .line 202
    iput-object p1, p0, Lcom/github/chrisbanes/photoview/j;->aSD:Lcom/github/chrisbanes/photoview/h;

    return-void
.end method

.method public setOnSingleFlingListener(Lcom/github/chrisbanes/photoview/i;)V
    .locals 0

    .line 206
    iput-object p1, p0, Lcom/github/chrisbanes/photoview/j;->aSE:Lcom/github/chrisbanes/photoview/i;

    return-void
.end method

.method public setRotationBy(F)V
    .locals 2

    .line 247
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSy:Landroid/graphics/Matrix;

    const/high16 v1, 0x43b40000    # 360.0f

    rem-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 248
    invoke-direct {p0}, Lcom/github/chrisbanes/photoview/j;->GP()V

    return-void
.end method

.method public setRotationTo(F)V
    .locals 2

    .line 242
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSy:Landroid/graphics/Matrix;

    const/high16 v1, 0x43b40000    # 360.0f

    rem-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 243
    invoke-direct {p0}, Lcom/github/chrisbanes/photoview/j;->GP()V

    return-void
.end method

.method public setScale(F)V
    .locals 1

    const/4 v0, 0x0

    .line 435
    invoke-virtual {p0, p1, v0}, Lcom/github/chrisbanes/photoview/j;->setScale(FZ)V

    return-void
.end method

.method public setScale(FFFZ)V
    .locals 7

    .line 448
    iget v0, p0, Lcom/github/chrisbanes/photoview/j;->Gw:F

    cmpg-float v0, p1, v0

    if-ltz v0, :cond_1

    iget v0, p0, Lcom/github/chrisbanes/photoview/j;->aSr:F

    cmpl-float v0, p1, v0

    if-gtz v0, :cond_1

    if-eqz p4, :cond_0

    .line 453
    iget-object p4, p0, Lcom/github/chrisbanes/photoview/j;->mImageView:Landroid/widget/ImageView;

    new-instance v6, Lcom/github/chrisbanes/photoview/j$a;

    invoke-virtual {p0}, Lcom/github/chrisbanes/photoview/j;->getScale()F

    move-result v2

    move-object v0, v6

    move-object v1, p0

    move v3, p1

    move v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/github/chrisbanes/photoview/j$a;-><init>(Lcom/github/chrisbanes/photoview/j;FFFF)V

    invoke-virtual {p4, v6}, Landroid/widget/ImageView;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 456
    :cond_0
    iget-object p4, p0, Lcom/github/chrisbanes/photoview/j;->aSy:Landroid/graphics/Matrix;

    invoke-virtual {p4, p1, p1, p2, p3}, Landroid/graphics/Matrix;->setScale(FFFF)V

    .line 457
    invoke-direct {p0}, Lcom/github/chrisbanes/photoview/j;->GP()V

    :goto_0
    return-void

    .line 449
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Scale must be within the range of minScale and maxScale"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setScale(FZ)V
    .locals 2

    .line 439
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->mImageView:Landroid/widget/ImageView;

    .line 440
    invoke-virtual {v0}, Landroid/widget/ImageView;->getRight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    iget-object v1, p0, Lcom/github/chrisbanes/photoview/j;->mImageView:Landroid/widget/ImageView;

    .line 441
    invoke-virtual {v1}, Landroid/widget/ImageView;->getBottom()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    .line 439
    invoke-virtual {p0, p1, v0, v1, p2}, Lcom/github/chrisbanes/photoview/j;->setScale(FFFZ)V

    return-void
.end method

.method public setScaleLevels(FFF)V
    .locals 0

    .line 408
    invoke-static {p1, p2, p3}, Lcom/github/chrisbanes/photoview/l;->h(FFF)V

    .line 409
    iput p1, p0, Lcom/github/chrisbanes/photoview/j;->Gw:F

    .line 410
    iput p2, p0, Lcom/github/chrisbanes/photoview/j;->aSq:F

    .line 411
    iput p3, p0, Lcom/github/chrisbanes/photoview/j;->aSr:F

    return-void
.end method

.method public setScaleType(Landroid/widget/ImageView$ScaleType;)V
    .locals 1

    .line 471
    invoke-static {p1}, Lcom/github/chrisbanes/photoview/l;->a(Landroid/widget/ImageView$ScaleType;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->aSJ:Landroid/widget/ImageView$ScaleType;

    if-eq p1, v0, :cond_0

    .line 472
    iput-object p1, p0, Lcom/github/chrisbanes/photoview/j;->aSJ:Landroid/widget/ImageView$ScaleType;

    .line 473
    invoke-virtual {p0}, Lcom/github/chrisbanes/photoview/j;->update()V

    :cond_0
    return-void
.end method

.method public setZoomTransitionDuration(I)V
    .locals 0

    .line 519
    iput p1, p0, Lcom/github/chrisbanes/photoview/j;->aSp:I

    return-void
.end method

.method public setZoomable(Z)V
    .locals 0

    .line 478
    iput-boolean p1, p0, Lcom/github/chrisbanes/photoview/j;->aSI:Z

    .line 479
    invoke-virtual {p0}, Lcom/github/chrisbanes/photoview/j;->update()V

    return-void
.end method

.method public update()V
    .locals 1

    .line 483
    iget-boolean v0, p0, Lcom/github/chrisbanes/photoview/j;->aSI:Z

    if-eqz v0, :cond_0

    .line 485
    iget-object v0, p0, Lcom/github/chrisbanes/photoview/j;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/github/chrisbanes/photoview/j;->s(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 488
    :cond_0
    invoke-direct {p0}, Lcom/github/chrisbanes/photoview/j;->GO()V

    :goto_0
    return-void
.end method

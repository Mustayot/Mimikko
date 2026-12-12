.class public Lcom/android/launcher3/touch/SwipeDetector;
.super Ljava/lang/Object;
.source "SwipeDetector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/touch/SwipeDetector$c;,
        Lcom/android/launcher3/touch/SwipeDetector$b;,
        Lcom/android/launcher3/touch/SwipeDetector$a;,
        Lcom/android/launcher3/touch/SwipeDetector$ScrollState;
    }
.end annotation


# static fields
.field private static final DBG:Z = false

.field private static final TAG:Ljava/lang/String; = "SwipeDetector"

.field public static final akg:I = 0x1

.field public static final akh:I = 0x2

.field public static final aki:I = 0x3

.field private static final akj:F = 1200.0f

.field private static final akk:F = 10.0f

.field public static final akl:F = 1.0f

.field public static final akm:F = 15.915494f

.field public static final ako:Lcom/android/launcher3/touch/SwipeDetector$a;

.field public static final akp:Lcom/android/launcher3/touch/SwipeDetector$a;


# instance fields
.field private akf:I

.field private akn:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

.field private final akq:Landroid/graphics/PointF;

.field private final akr:Landroid/graphics/PointF;

.field private final aks:Lcom/android/launcher3/touch/SwipeDetector$a;

.field private final akt:F

.field private final aku:Lcom/android/launcher3/touch/SwipeDetector$b;

.field private akv:J

.field private akw:F

.field private akx:F

.field private aky:F

.field private akz:Z

.field protected mActivePointerId:I

.field private mVelocity:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 80
    new-instance v0, Lcom/android/launcher3/touch/SwipeDetector$1;

    invoke-direct {v0}, Lcom/android/launcher3/touch/SwipeDetector$1;-><init>()V

    sput-object v0, Lcom/android/launcher3/touch/SwipeDetector;->ako:Lcom/android/launcher3/touch/SwipeDetector$a;

    .line 93
    new-instance v0, Lcom/android/launcher3/touch/SwipeDetector$2;

    invoke-direct {v0}, Lcom/android/launcher3/touch/SwipeDetector$2;-><init>()V

    sput-object v0, Lcom/android/launcher3/touch/SwipeDetector;->akp:Lcom/android/launcher3/touch/SwipeDetector$a;

    return-void
.end method

.method protected constructor <init>(FLcom/android/launcher3/touch/SwipeDetector$b;Lcom/android/launcher3/touch/SwipeDetector$a;)V
    .locals 1
    .param p2    # Lcom/android/launcher3/touch/SwipeDetector$b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/launcher3/touch/SwipeDetector$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/VisibleForTesting;
    .end annotation

    .line 183
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 48
    iput v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->mActivePointerId:I

    .line 62
    sget-object v0, Lcom/android/launcher3/touch/SwipeDetector$ScrollState;->IDLE:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    iput-object v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->akn:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    .line 152
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->akq:Landroid/graphics/PointF;

    .line 153
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->akr:Landroid/graphics/PointF;

    .line 184
    iput p1, p0, Lcom/android/launcher3/touch/SwipeDetector;->akt:F

    .line 185
    iput-object p2, p0, Lcom/android/launcher3/touch/SwipeDetector;->aku:Lcom/android/launcher3/touch/SwipeDetector$b;

    .line 186
    iput-object p3, p0, Lcom/android/launcher3/touch/SwipeDetector;->aks:Lcom/android/launcher3/touch/SwipeDetector$a;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/launcher3/touch/SwipeDetector$b;Lcom/android/launcher3/touch/SwipeDetector$a;)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/launcher3/touch/SwipeDetector$b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/launcher3/touch/SwipeDetector$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 179
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    int-to-float p1, p1

    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/touch/SwipeDetector;-><init>(FLcom/android/launcher3/touch/SwipeDetector$b;Lcom/android/launcher3/touch/SwipeDetector$a;)V

    return-void
.end method

.method private static X(F)F
    .locals 1

    const v0, 0x417ea5dd

    add-float/2addr v0, p0

    div-float/2addr p0, v0

    return p0
.end method

.method private a(Lcom/android/launcher3/touch/SwipeDetector$ScrollState;)V
    .locals 2

    .line 118
    sget-object v0, Lcom/android/launcher3/touch/SwipeDetector$ScrollState;->DRAGGING:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    if-ne p1, v0, :cond_1

    .line 119
    invoke-direct {p0}, Lcom/android/launcher3/touch/SwipeDetector;->sB()V

    .line 120
    iget-object v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->akn:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    sget-object v1, Lcom/android/launcher3/touch/SwipeDetector$ScrollState;->IDLE:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    .line 121
    invoke-direct {p0, v0}, Lcom/android/launcher3/touch/SwipeDetector;->aP(Z)Z

    goto :goto_0

    .line 122
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->akn:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    sget-object v1, Lcom/android/launcher3/touch/SwipeDetector$ScrollState;->SETTLING:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    .line 123
    invoke-direct {p0, v0}, Lcom/android/launcher3/touch/SwipeDetector;->aP(Z)Z

    .line 126
    :cond_1
    :goto_0
    sget-object v0, Lcom/android/launcher3/touch/SwipeDetector$ScrollState;->SETTLING:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    if-ne p1, v0, :cond_2

    .line 127
    invoke-direct {p0}, Lcom/android/launcher3/touch/SwipeDetector;->sD()V

    .line 130
    :cond_2
    iput-object p1, p0, Lcom/android/launcher3/touch/SwipeDetector;->akn:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    return-void
.end method

.method private a(Landroid/view/MotionEvent;I)Z
    .locals 2

    .line 196
    iget-object v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->aks:Lcom/android/launcher3/touch/SwipeDetector$a;

    iget-object v1, p0, Lcom/android/launcher3/touch/SwipeDetector;->akq:Landroid/graphics/PointF;

    invoke-virtual {v0, p1, p2, v1}, Lcom/android/launcher3/touch/SwipeDetector$a;->b(Landroid/view/MotionEvent;ILandroid/graphics/PointF;)F

    move-result p1

    iget p2, p0, Lcom/android/launcher3/touch/SwipeDetector;->akt:F

    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget p2, p0, Lcom/android/launcher3/touch/SwipeDetector;->akx:F

    .line 197
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const/4 v0, 0x0

    cmpl-float p1, p1, p2

    if-lez p1, :cond_0

    return v0

    .line 202
    :cond_0
    iget p1, p0, Lcom/android/launcher3/touch/SwipeDetector;->akf:I

    and-int/lit8 p1, p1, 0x2

    const/4 p2, 0x1

    const/4 v1, 0x0

    if-lez p1, :cond_1

    iget p1, p0, Lcom/android/launcher3/touch/SwipeDetector;->akx:F

    cmpl-float p1, p1, v1

    if-gtz p1, :cond_2

    :cond_1
    iget p1, p0, Lcom/android/launcher3/touch/SwipeDetector;->akf:I

    and-int/2addr p1, p2

    if-lez p1, :cond_3

    iget p1, p0, Lcom/android/launcher3/touch/SwipeDetector;->akx:F

    cmpg-float p1, p1, v1

    if-gez p1, :cond_3

    :cond_2
    return p2

    :cond_3
    return v0
.end method

.method private aP(Z)Z
    .locals 2

    .line 272
    iget-object v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->aku:Lcom/android/launcher3/touch/SwipeDetector$b;

    const/4 v1, 0x1

    xor-int/2addr p1, v1

    invoke-interface {v0, p1}, Lcom/android/launcher3/touch/SwipeDetector$b;->aD(Z)V

    return v1
.end method

.method private static e(FFF)F
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    mul-float v0, v0, p0

    mul-float p2, p2, p1

    add-float/2addr v0, p2

    return v0
.end method

.method public static p(FF)J
    .locals 1

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float p0, p0, v0

    .line 346
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    const v0, 0x3e4ccccd    # 0.2f

    .line 347
    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/high16 v0, 0x44960000    # 1200.0f

    div-float/2addr v0, p0

    mul-float v0, v0, p1

    const/high16 p0, 0x42c80000    # 100.0f

    .line 348
    invoke-static {p0, v0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    float-to-long p0, p0

    return-wide p0
.end method

.method private sB()V
    .locals 3

    .line 280
    iget-object v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->akn:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    sget-object v1, Lcom/android/launcher3/touch/SwipeDetector$ScrollState;->SETTLING:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->akz:Z

    if-eqz v0, :cond_0

    .line 281
    iput v2, p0, Lcom/android/launcher3/touch/SwipeDetector;->aky:F

    .line 283
    :cond_0
    iget v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->akx:F

    cmpl-float v0, v0, v2

    if-lez v0, :cond_1

    .line 284
    iget v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->akt:F

    iput v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->aky:F

    goto :goto_0

    .line 286
    :cond_1
    iget v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->akt:F

    neg-float v0, v0

    iput v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->aky:F

    :goto_0
    return-void
.end method

.method private sC()Z
    .locals 3

    .line 291
    iget v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->akx:F

    iget v1, p0, Lcom/android/launcher3/touch/SwipeDetector;->akw:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_0

    .line 297
    iget v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->akx:F

    iput v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->akw:F

    .line 298
    iget-object v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->aku:Lcom/android/launcher3/touch/SwipeDetector$b;

    iget v1, p0, Lcom/android/launcher3/touch/SwipeDetector;->akx:F

    iget v2, p0, Lcom/android/launcher3/touch/SwipeDetector;->aky:F

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/android/launcher3/touch/SwipeDetector;->mVelocity:F

    invoke-interface {v0, v1, v2}, Lcom/android/launcher3/touch/SwipeDetector$b;->j(FF)Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method private sD()V
    .locals 4

    .line 308
    iget-object v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->aku:Lcom/android/launcher3/touch/SwipeDetector$b;

    iget v1, p0, Lcom/android/launcher3/touch/SwipeDetector;->mVelocity:F

    iget v2, p0, Lcom/android/launcher3/touch/SwipeDetector;->mVelocity:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-interface {v0, v1, v2}, Lcom/android/launcher3/touch/SwipeDetector$b;->b(FZ)V

    return-void
.end method


# virtual methods
.method public a(FJ)F
    .locals 2

    .line 316
    iget-wide v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->akv:J

    .line 317
    iput-wide p2, p0, Lcom/android/launcher3/touch/SwipeDetector;->akv:J

    .line 319
    iget-wide p2, p0, Lcom/android/launcher3/touch/SwipeDetector;->akv:J

    sub-long/2addr p2, v0

    long-to-float p2, p2

    const/4 p3, 0x0

    cmpl-float v0, p2, p3

    if-lez v0, :cond_0

    div-float p3, p1, p2

    .line 321
    :cond_0
    iget p1, p0, Lcom/android/launcher3/touch/SwipeDetector;->mVelocity:F

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const v0, 0x3a83126f    # 0.001f

    cmpg-float p1, p1, v0

    if-gez p1, :cond_1

    .line 322
    iput p3, p0, Lcom/android/launcher3/touch/SwipeDetector;->mVelocity:F

    goto :goto_0

    .line 324
    :cond_1
    invoke-static {p2}, Lcom/android/launcher3/touch/SwipeDetector;->X(F)F

    move-result p1

    .line 325
    iget p2, p0, Lcom/android/launcher3/touch/SwipeDetector;->mVelocity:F

    invoke-static {p2, p3, p1}, Lcom/android/launcher3/touch/SwipeDetector;->e(FFF)F

    move-result p1

    iput p1, p0, Lcom/android/launcher3/touch/SwipeDetector;->mVelocity:F

    .line 327
    :goto_0
    iget p1, p0, Lcom/android/launcher3/touch/SwipeDetector;->mVelocity:F

    return p1
.end method

.method public d(IZ)V
    .locals 0

    .line 190
    iput p1, p0, Lcom/android/launcher3/touch/SwipeDetector;->akf:I

    .line 191
    iput-boolean p2, p0, Lcom/android/launcher3/touch/SwipeDetector;->akz:Z

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 210
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x6

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_3

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 237
    :pswitch_0
    iget v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->mActivePointerId:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    goto/16 :goto_0

    .line 241
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/touch/SwipeDetector;->aks:Lcom/android/launcher3/touch/SwipeDetector$a;

    iget-object v2, p0, Lcom/android/launcher3/touch/SwipeDetector;->akq:Landroid/graphics/PointF;

    invoke-virtual {v1, p1, v0, v2}, Lcom/android/launcher3/touch/SwipeDetector$a;->a(Landroid/view/MotionEvent;ILandroid/graphics/PointF;)F

    move-result v1

    iput v1, p0, Lcom/android/launcher3/touch/SwipeDetector;->akx:F

    .line 242
    iget-object v1, p0, Lcom/android/launcher3/touch/SwipeDetector;->aks:Lcom/android/launcher3/touch/SwipeDetector$a;

    iget-object v2, p0, Lcom/android/launcher3/touch/SwipeDetector;->akr:Landroid/graphics/PointF;

    invoke-virtual {v1, p1, v0, v2}, Lcom/android/launcher3/touch/SwipeDetector$a;->a(Landroid/view/MotionEvent;ILandroid/graphics/PointF;)F

    move-result v1

    .line 243
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v4

    .line 242
    invoke-virtual {p0, v1, v4, v5}, Lcom/android/launcher3/touch/SwipeDetector;->a(FJ)F

    .line 246
    iget-object v1, p0, Lcom/android/launcher3/touch/SwipeDetector;->akn:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    sget-object v2, Lcom/android/launcher3/touch/SwipeDetector$ScrollState;->DRAGGING:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    if-eq v1, v2, :cond_1

    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/touch/SwipeDetector;->a(Landroid/view/MotionEvent;I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 247
    sget-object v1, Lcom/android/launcher3/touch/SwipeDetector$ScrollState;->DRAGGING:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    invoke-direct {p0, v1}, Lcom/android/launcher3/touch/SwipeDetector;->a(Lcom/android/launcher3/touch/SwipeDetector$ScrollState;)V

    .line 249
    :cond_1
    iget-object v1, p0, Lcom/android/launcher3/touch/SwipeDetector;->akn:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    sget-object v2, Lcom/android/launcher3/touch/SwipeDetector$ScrollState;->DRAGGING:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    if-ne v1, v2, :cond_2

    .line 250
    invoke-direct {p0}, Lcom/android/launcher3/touch/SwipeDetector;->sC()Z

    .line 252
    :cond_2
    iget-object v1, p0, Lcom/android/launcher3/touch/SwipeDetector;->akr:Landroid/graphics/PointF;

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    invoke-virtual {v1, v2, p1}, Landroid/graphics/PointF;->set(FF)V

    goto/16 :goto_0

    .line 257
    :pswitch_1
    iget-object p1, p0, Lcom/android/launcher3/touch/SwipeDetector;->akn:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    sget-object v0, Lcom/android/launcher3/touch/SwipeDetector$ScrollState;->DRAGGING:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    if-ne p1, v0, :cond_5

    .line 258
    sget-object p1, Lcom/android/launcher3/touch/SwipeDetector$ScrollState;->SETTLING:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    invoke-direct {p0, p1}, Lcom/android/launcher3/touch/SwipeDetector;->a(Lcom/android/launcher3/touch/SwipeDetector$ScrollState;)V

    goto :goto_0

    .line 212
    :pswitch_2
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->mActivePointerId:I

    .line 213
    iget-object v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->akq:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v0, v1, p1}, Landroid/graphics/PointF;->set(FF)V

    .line 214
    iget-object p1, p0, Lcom/android/launcher3/touch/SwipeDetector;->akr:Landroid/graphics/PointF;

    iget-object v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->akq:Landroid/graphics/PointF;

    invoke-virtual {p1, v0}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    const/4 p1, 0x0

    .line 215
    iput p1, p0, Lcom/android/launcher3/touch/SwipeDetector;->akw:F

    .line 216
    iput p1, p0, Lcom/android/launcher3/touch/SwipeDetector;->akx:F

    .line 217
    iput p1, p0, Lcom/android/launcher3/touch/SwipeDetector;->mVelocity:F

    .line 219
    iget-object p1, p0, Lcom/android/launcher3/touch/SwipeDetector;->akn:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    sget-object v0, Lcom/android/launcher3/touch/SwipeDetector$ScrollState;->SETTLING:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    if-ne p1, v0, :cond_5

    iget-boolean p1, p0, Lcom/android/launcher3/touch/SwipeDetector;->akz:Z

    if-eqz p1, :cond_5

    .line 220
    sget-object p1, Lcom/android/launcher3/touch/SwipeDetector$ScrollState;->DRAGGING:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    invoke-direct {p0, p1}, Lcom/android/launcher3/touch/SwipeDetector;->a(Lcom/android/launcher3/touch/SwipeDetector$ScrollState;)V

    goto :goto_0

    .line 225
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    .line 226
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    .line 227
    iget v4, p0, Lcom/android/launcher3/touch/SwipeDetector;->mActivePointerId:I

    if-ne v1, v4, :cond_5

    if-nez v0, :cond_4

    const/4 v2, 0x1

    .line 229
    :cond_4
    iget-object v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->akq:Landroid/graphics/PointF;

    .line 230
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    iget-object v4, p0, Lcom/android/launcher3/touch/SwipeDetector;->akr:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->x:F

    iget-object v5, p0, Lcom/android/launcher3/touch/SwipeDetector;->akq:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->x:F

    sub-float/2addr v4, v5

    sub-float/2addr v1, v4

    .line 231
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v4

    iget-object v5, p0, Lcom/android/launcher3/touch/SwipeDetector;->akr:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->y:F

    iget-object v6, p0, Lcom/android/launcher3/touch/SwipeDetector;->akq:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->y:F

    sub-float/2addr v5, v6

    sub-float/2addr v4, v5

    .line 229
    invoke-virtual {v0, v1, v4}, Landroid/graphics/PointF;->set(FF)V

    .line 232
    iget-object v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->akr:Landroid/graphics/PointF;

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v4

    invoke-virtual {v0, v1, v4}, Landroid/graphics/PointF;->set(FF)V

    .line 233
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/touch/SwipeDetector;->mActivePointerId:I

    :cond_5
    :goto_0
    return v3

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public sA()V
    .locals 1

    .line 268
    sget-object v0, Lcom/android/launcher3/touch/SwipeDetector$ScrollState;->IDLE:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    invoke-direct {p0, v0}, Lcom/android/launcher3/touch/SwipeDetector;->a(Lcom/android/launcher3/touch/SwipeDetector$ScrollState;)V

    return-void
.end method

.method public sw()Z
    .locals 2

    .line 134
    iget-object v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->akn:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    sget-object v1, Lcom/android/launcher3/touch/SwipeDetector$ScrollState;->DRAGGING:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->akn:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    sget-object v1, Lcom/android/launcher3/touch/SwipeDetector$ScrollState;->SETTLING:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public sx()Z
    .locals 2

    .line 141
    iget-object v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->akn:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    sget-object v1, Lcom/android/launcher3/touch/SwipeDetector$ScrollState;->IDLE:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public sy()Z
    .locals 2

    .line 145
    iget-object v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->akn:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    sget-object v1, Lcom/android/launcher3/touch/SwipeDetector$ScrollState;->SETTLING:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public sz()Z
    .locals 2

    .line 149
    iget-object v0, p0, Lcom/android/launcher3/touch/SwipeDetector;->akn:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    sget-object v1, Lcom/android/launcher3/touch/SwipeDetector$ScrollState;->DRAGGING:Lcom/android/launcher3/touch/SwipeDetector$ScrollState;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

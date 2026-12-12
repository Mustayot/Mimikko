.class public Lcom/dd/processbutton/iml/ActionProcessButton$a;
.super Ljava/lang/Object;
.source "ActionProcessButton.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dd/processbutton/iml/ActionProcessButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field private static final aRA:Landroid/view/animation/Interpolator;

.field private static final aRu:I = -0x4d000000

.field private static final aRv:I = -0x80000000

.field private static final aRw:I = 0x4d000000

.field private static final aRx:I = 0x1a000000

.field private static final aRy:I = 0x7d0

.field private static final aRz:I = 0x3e8


# instance fields
.field private final aRB:Landroid/graphics/RectF;

.field private aRC:F

.field private aRD:J

.field private aRE:Landroid/view/View;

.field private aRq:I

.field private aRr:I

.field private mBounds:Landroid/graphics/Rect;

.field private mColor1:I

.field private mColor2:I

.field private final mPaint:Landroid/graphics/Paint;

.field private mRunning:Z

.field private mStartTime:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 163
    new-instance v0, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    sput-object v0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->aRA:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 181
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 165
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mPaint:Landroid/graphics/Paint;

    .line 166
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->aRB:Landroid/graphics/RectF;

    .line 179
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mBounds:Landroid/graphics/Rect;

    .line 182
    iput-object p1, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->aRE:Landroid/view/View;

    const/high16 p1, -0x4d000000

    .line 183
    iput p1, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mColor1:I

    const/high16 p1, -0x80000000

    .line 184
    iput p1, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mColor2:I

    const/high16 p1, 0x4d000000    # 1.34217728E8f

    .line 185
    iput p1, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->aRq:I

    const/high16 p1, 0x1a000000

    .line 186
    iput p1, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->aRr:I

    return-void
.end method

.method private a(Landroid/graphics/Canvas;FFIF)V
    .locals 1

    .line 337
    iget-object v0, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 338
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 339
    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 340
    sget-object p3, Lcom/dd/processbutton/iml/ActionProcessButton$a;->aRA:Landroid/view/animation/Interpolator;

    invoke-interface {p3, p5}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result p3

    .line 341
    invoke-virtual {p1, p3, p3}, Landroid/graphics/Canvas;->scale(FF)V

    .line 342
    iget-object p3, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mPaint:Landroid/graphics/Paint;

    const/4 p4, 0x0

    invoke-virtual {p1, p4, p4, p2, p3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 343
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private b(Landroid/graphics/Canvas;II)V
    .locals 2

    .line 323
    iget-object v0, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mColor1:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float p2, p2

    int-to-float p3, p3

    .line 324
    iget v0, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->aRC:F

    mul-float v0, v0, p2

    iget-object v1, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
.method draw(Landroid/graphics/Canvas;)V
    .locals 20

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    .line 219
    iget-object v0, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mBounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    .line 220
    iget-object v1, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mBounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    .line 221
    div-int/lit8 v8, v0, 0x2

    .line 222
    div-int/lit8 v9, v1, 0x2

    .line 224
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v10

    .line 225
    iget-object v0, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mBounds:Landroid/graphics/Rect;

    invoke-virtual {v7, v0}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;)Z

    .line 227
    iget-boolean v0, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mRunning:Z

    const-wide/16 v2, 0x0

    const/4 v11, 0x0

    if-nez v0, :cond_1

    iget-wide v4, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->aRD:J

    cmp-long v0, v4, v2

    if-lez v0, :cond_0

    goto :goto_0

    .line 315
    :cond_0
    iget v0, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->aRC:F

    cmpl-float v0, v0, v11

    if-lez v0, :cond_e

    iget v0, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->aRC:F

    float-to-double v0, v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpg-double v4, v0, v2

    if-gtz v4, :cond_e

    .line 316
    invoke-direct {v6, v7, v8, v9}, Lcom/dd/processbutton/iml/ActionProcessButton$a;->b(Landroid/graphics/Canvas;II)V

    goto/16 :goto_3

    .line 228
    :cond_1
    :goto_0
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v4

    .line 229
    iget-wide v12, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mStartTime:J

    sub-long v12, v4, v12

    const-wide/16 v14, 0x7d0

    rem-long/2addr v12, v14

    .line 230
    iget-wide v2, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mStartTime:J

    sub-long v2, v4, v2

    div-long/2addr v2, v14

    long-to-float v0, v12

    const/high16 v12, 0x41a00000    # 20.0f

    div-float v12, v0, v12

    .line 235
    iget-boolean v0, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mRunning:Z

    const/4 v13, 0x0

    const/high16 v14, 0x42c80000    # 100.0f

    if-nez v0, :cond_3

    move/from16 v17, v12

    .line 238
    iget-wide v11, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->aRD:J

    sub-long v11, v4, v11

    const-wide/16 v18, 0x3e8

    cmp-long v0, v11, v18

    if-ltz v0, :cond_2

    const-wide/16 v11, 0x0

    .line 239
    iput-wide v11, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->aRD:J

    return-void

    .line 246
    :cond_2
    iget-wide v11, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->aRD:J

    sub-long/2addr v4, v11

    rem-long v4, v4, v18

    long-to-float v0, v4

    const/high16 v4, 0x41200000    # 10.0f

    div-float/2addr v0, v4

    div-float/2addr v0, v14

    int-to-float v4, v8

    .line 250
    sget-object v5, Lcom/dd/processbutton/iml/ActionProcessButton$a;->aRA:Landroid/view/animation/Interpolator;

    invoke-interface {v5, v0}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v0

    mul-float v0, v0, v4

    .line 251
    iget-object v5, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->aRB:Landroid/graphics/RectF;

    sub-float v11, v4, v0

    add-float/2addr v4, v0

    int-to-float v0, v1

    const/4 v1, 0x0

    invoke-virtual {v5, v11, v1, v4, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 252
    iget-object v0, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->aRB:Landroid/graphics/RectF;

    invoke-virtual {v7, v0, v13, v13}, Landroid/graphics/Canvas;->saveLayerAlpha(Landroid/graphics/RectF;II)I

    const/4 v13, 0x1

    goto :goto_1

    :cond_3
    move/from16 v17, v12

    :goto_1
    const/high16 v11, 0x42960000    # 75.0f

    const/high16 v12, 0x42480000    # 50.0f

    const/high16 v15, 0x41c80000    # 25.0f

    const-wide/16 v0, 0x0

    cmp-long v4, v2, v0

    if-nez v4, :cond_4

    .line 262
    iget v0, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mColor1:I

    invoke-virtual {v7, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    goto :goto_2

    :cond_4
    const/4 v0, 0x0

    cmpl-float v1, v17, v0

    if-ltz v1, :cond_5

    cmpg-float v0, v17, v15

    if-gez v0, :cond_5

    .line 265
    iget v0, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->aRr:I

    invoke-virtual {v7, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    goto :goto_2

    :cond_5
    cmpl-float v0, v17, v15

    if-ltz v0, :cond_6

    cmpg-float v0, v17, v12

    if-gez v0, :cond_6

    .line 267
    iget v0, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mColor1:I

    invoke-virtual {v7, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    goto :goto_2

    :cond_6
    cmpl-float v0, v17, v12

    if-ltz v0, :cond_7

    cmpg-float v0, v17, v11

    if-gez v0, :cond_7

    .line 269
    iget v0, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mColor2:I

    invoke-virtual {v7, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    goto :goto_2

    .line 271
    :cond_7
    iget v0, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->aRq:I

    invoke-virtual {v7, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    :goto_2
    const/high16 v16, 0x40000000    # 2.0f

    const/4 v0, 0x0

    cmpl-float v1, v17, v0

    if-ltz v1, :cond_8

    cmpg-float v0, v17, v15

    if-gtz v0, :cond_8

    add-float v0, v17, v15

    mul-float v0, v0, v16

    div-float v5, v0, v14

    int-to-float v2, v8

    int-to-float v3, v9

    .line 283
    iget v4, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mColor1:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/dd/processbutton/iml/ActionProcessButton$a;->a(Landroid/graphics/Canvas;FFIF)V

    :cond_8
    const/4 v0, 0x0

    cmpl-float v1, v17, v0

    if-ltz v1, :cond_9

    cmpg-float v0, v17, v12

    if-gtz v0, :cond_9

    mul-float v0, v17, v16

    div-float v5, v0, v14

    int-to-float v2, v8

    int-to-float v3, v9

    .line 287
    iget v4, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mColor2:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/dd/processbutton/iml/ActionProcessButton$a;->a(Landroid/graphics/Canvas;FFIF)V

    :cond_9
    cmpl-float v0, v17, v15

    if-ltz v0, :cond_a

    cmpg-float v0, v17, v11

    if-gtz v0, :cond_a

    sub-float v0, v17, v15

    mul-float v0, v0, v16

    div-float v5, v0, v14

    int-to-float v2, v8

    int-to-float v3, v9

    .line 291
    iget v4, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->aRq:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/dd/processbutton/iml/ActionProcessButton$a;->a(Landroid/graphics/Canvas;FFIF)V

    :cond_a
    cmpl-float v0, v17, v12

    if-ltz v0, :cond_b

    cmpg-float v0, v17, v14

    if-gtz v0, :cond_b

    sub-float v12, v17, v12

    mul-float v12, v12, v16

    div-float v5, v12, v14

    int-to-float v2, v8

    int-to-float v3, v9

    .line 295
    iget v4, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->aRr:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/dd/processbutton/iml/ActionProcessButton$a;->a(Landroid/graphics/Canvas;FFIF)V

    :cond_b
    cmpl-float v0, v17, v11

    if-ltz v0, :cond_c

    cmpg-float v0, v17, v14

    if-gtz v0, :cond_c

    sub-float v12, v17, v11

    mul-float v12, v12, v16

    div-float v5, v12, v14

    int-to-float v2, v8

    int-to-float v3, v9

    .line 299
    iget v4, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mColor1:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/dd/processbutton/iml/ActionProcessButton$a;->a(Landroid/graphics/Canvas;FFIF)V

    .line 301
    :cond_c
    iget v0, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->aRC:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_d

    if-eqz v13, :cond_d

    .line 306
    invoke-virtual {v7, v10}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 307
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 308
    iget-object v1, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mBounds:Landroid/graphics/Rect;

    invoke-virtual {v7, v1}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;)Z

    .line 309
    invoke-direct {v6, v7, v8, v9}, Lcom/dd/processbutton/iml/ActionProcessButton$a;->b(Landroid/graphics/Canvas;II)V

    move v10, v0

    .line 312
    :cond_d
    iget-object v0, v6, Lcom/dd/processbutton/iml/ActionProcessButton$a;->aRE:Landroid/view/View;

    invoke-static {v0}, Landroid/support/v4/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    .line 319
    :cond_e
    :goto_3
    invoke-virtual {v7, v10}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method setBounds(IIII)V
    .locals 1

    .line 350
    iget-object v0, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mBounds:Landroid/graphics/Rect;

    iput p1, v0, Landroid/graphics/Rect;->left:I

    .line 351
    iget-object p1, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mBounds:Landroid/graphics/Rect;

    iput p2, p1, Landroid/graphics/Rect;->top:I

    .line 352
    iget-object p1, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mBounds:Landroid/graphics/Rect;

    iput p3, p1, Landroid/graphics/Rect;->right:I

    .line 353
    iget-object p1, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mBounds:Landroid/graphics/Rect;

    iput p4, p1, Landroid/graphics/Rect;->bottom:I

    return-void
.end method

.method setColorScheme(IIII)V
    .locals 0

    .line 200
    iput p1, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mColor1:I

    .line 201
    iput p2, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mColor2:I

    .line 202
    iput p3, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->aRq:I

    .line 203
    iput p4, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->aRr:I

    return-void
.end method

.method start()V
    .locals 2

    .line 210
    iget-boolean v0, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mRunning:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 211
    iput v0, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->aRC:F

    .line 212
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mStartTime:J

    const/4 v0, 0x1

    .line 213
    iput-boolean v0, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->mRunning:Z

    .line 214
    iget-object v0, p0, Lcom/dd/processbutton/iml/ActionProcessButton$a;->aRE:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->postInvalidate()V

    :cond_0
    return-void
.end method

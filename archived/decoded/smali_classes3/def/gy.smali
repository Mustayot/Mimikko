.class public abstract Ldef/gy;
.super Ljava/lang/Object;
.source "FocusIndicatorHelper.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/gy$a;
    }
.end annotation


# static fields
.field public static final ALPHA:Landroid/util/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Property<",
            "Ldef/gy;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private static final abM:F = 0.2f

.field private static final abN:J = 0x96L

.field public static final abO:Landroid/util/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Property<",
            "Ldef/gy;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private static final abP:Landroid/animation/RectEvaluator;

.field private static final abQ:Landroid/graphics/Rect;

.field private static final abR:Landroid/graphics/Rect;


# instance fields
.field private final abS:Landroid/view/View;

.field private final abT:I

.field private final abU:Landroid/graphics/Rect;

.field private abV:Z

.field private abW:Landroid/view/View;

.field private abX:Landroid/view/View;

.field private abY:F

.field private abZ:Landroid/animation/ObjectAnimator;

.field private mAlpha:F

.field private final mPaint:Landroid/graphics/Paint;

.field private mTargetView:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 48
    new-instance v0, Ldef/gy$1;

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const-string v2, "alpha"

    invoke-direct {v0, v1, v2}, Ldef/gy$1;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sput-object v0, Ldef/gy;->ALPHA:Landroid/util/Property;

    .line 61
    new-instance v0, Ldef/gy$2;

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const-string v2, "shift"

    invoke-direct {v0, v1, v2}, Ldef/gy$2;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sput-object v0, Ldef/gy;->abO:Landroid/util/Property;

    .line 76
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-nez v0, :cond_0

    new-instance v0, Landroid/animation/RectEvaluator;

    invoke-direct {v0}, Landroid/animation/RectEvaluator;-><init>()V

    goto :goto_0

    :cond_0
    new-instance v0, Landroid/animation/RectEvaluator;

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    invoke-direct {v0, v1}, Landroid/animation/RectEvaluator;-><init>(Landroid/graphics/Rect;)V

    :goto_0
    sput-object v0, Ldef/gy;->abP:Landroid/animation/RectEvaluator;

    .line 78
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Ldef/gy;->abQ:Landroid/graphics/Rect;

    .line 79
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Ldef/gy;->abR:Landroid/graphics/Rect;

    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
    .locals 2

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Ldef/gy;->abU:Landroid/graphics/Rect;

    const/4 v0, 0x0

    .line 86
    iput-boolean v0, p0, Ldef/gy;->abV:Z

    .line 102
    iput-object p1, p0, Ldef/gy;->abS:Landroid/view/View;

    .line 104
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldef/gy;->mPaint:Landroid/graphics/Paint;

    .line 105
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/android/launcher3/ba$f;->focused_background:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    .line 106
    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    iput v0, p0, Ldef/gy;->abT:I

    .line 107
    iget-object v0, p0, Ldef/gy;->mPaint:Landroid/graphics/Paint;

    const/high16 v1, -0x1000000

    or-int/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 p1, 0x0

    .line 109
    invoke-virtual {p0, p1}, Ldef/gy;->setAlpha(F)V

    .line 110
    iput p1, p0, Ldef/gy;->abY:F

    return-void
.end method

.method static synthetic a(Ldef/gy;)F
    .locals 0

    .line 42
    iget p0, p0, Ldef/gy;->mAlpha:F

    return p0
.end method

.method static synthetic a(Ldef/gy;F)F
    .locals 0

    .line 42
    iput p1, p0, Ldef/gy;->abY:F

    return p1
.end method

.method static synthetic b(Ldef/gy;)F
    .locals 0

    .line 42
    iget p0, p0, Ldef/gy;->abY:F

    return p0
.end method

.method private qW()Landroid/graphics/Rect;
    .locals 4

    .line 147
    iget-object v0, p0, Ldef/gy;->abX:Landroid/view/View;

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/gy;->abX:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 148
    iget-object v0, p0, Ldef/gy;->abX:Landroid/view/View;

    sget-object v1, Ldef/gy;->abQ:Landroid/graphics/Rect;

    invoke-virtual {p0, v0, v1}, Ldef/gy;->c(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 150
    iget v0, p0, Ldef/gy;->abY:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iget-object v0, p0, Ldef/gy;->mTargetView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 151
    iget-object v0, p0, Ldef/gy;->mTargetView:Landroid/view/View;

    sget-object v1, Ldef/gy;->abR:Landroid/graphics/Rect;

    invoke-virtual {p0, v0, v1}, Ldef/gy;->c(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 152
    sget-object v0, Ldef/gy;->abP:Landroid/animation/RectEvaluator;

    iget v1, p0, Ldef/gy;->abY:F

    sget-object v2, Ldef/gy;->abQ:Landroid/graphics/Rect;

    sget-object v3, Ldef/gy;->abR:Landroid/graphics/Rect;

    invoke-virtual {v0, v1, v2, v3}, Landroid/animation/RectEvaluator;->evaluate(FLandroid/graphics/Rect;Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v0

    return-object v0

    .line 154
    :cond_0
    sget-object v0, Ldef/gy;->abQ:Landroid/graphics/Rect;

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method protected N(Landroid/view/View;)V
    .locals 0

    .line 208
    iput-object p1, p0, Ldef/gy;->abX:Landroid/view/View;

    const/4 p1, 0x0

    .line 209
    iput p1, p0, Ldef/gy;->abY:F

    const/4 p1, 0x0

    .line 210
    iput-object p1, p0, Ldef/gy;->mTargetView:Landroid/view/View;

    return-void
.end method

.method public abstract c(Landroid/view/View;Landroid/graphics/Rect;)V
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 136
    iget v0, p0, Ldef/gy;->mAlpha:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 137
    invoke-direct {p0}, Ldef/gy;->qW()Landroid/graphics/Rect;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 139
    iget-object v1, p0, Ldef/gy;->abU:Landroid/graphics/Rect;

    invoke-virtual {v1, v0}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 140
    iget-object v0, p0, Ldef/gy;->abU:Landroid/graphics/Rect;

    iget-object v1, p0, Ldef/gy;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    const/4 p1, 0x1

    .line 141
    iput-boolean p1, p0, Ldef/gy;->abV:Z

    :cond_0
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 120
    invoke-virtual {p0}, Ldef/gy;->qV()V

    return-void
.end method

.method public onFocusChange(Landroid/view/View;Z)V
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p2, :cond_1

    .line 163
    invoke-virtual {p0}, Ldef/gy;->qX()V

    .line 165
    iget v3, p0, Ldef/gy;->mAlpha:F

    const v4, 0x3e4ccccd    # 0.2f

    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_0

    .line 166
    iput-object p1, p0, Ldef/gy;->mTargetView:Landroid/view/View;

    const/4 v3, 0x2

    .line 168
    new-array v3, v3, [Landroid/animation/PropertyValuesHolder;

    sget-object v4, Ldef/gy;->ALPHA:Landroid/util/Property;

    new-array v6, v1, [F

    aput v5, v6, v2

    .line 169
    invoke-static {v4, v6}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v4

    aput-object v4, v3, v2

    sget-object v4, Ldef/gy;->abO:Landroid/util/Property;

    new-array v6, v1, [F

    aput v5, v6, v2

    .line 170
    invoke-static {v4, v6}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v2

    aput-object v2, v3, v1

    .line 168
    invoke-static {p0, v3}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v2

    iput-object v2, p0, Ldef/gy;->abZ:Landroid/animation/ObjectAnimator;

    .line 171
    iget-object v2, p0, Ldef/gy;->abZ:Landroid/animation/ObjectAnimator;

    new-instance v3, Ldef/gy$a;

    invoke-direct {v3, p0, p1, v1}, Ldef/gy$a;-><init>(Ldef/gy;Landroid/view/View;Z)V

    invoke-virtual {v2, v3}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    goto :goto_0

    .line 173
    :cond_0
    invoke-virtual {p0, p1}, Ldef/gy;->N(Landroid/view/View;)V

    .line 175
    new-array v3, v1, [Landroid/animation/PropertyValuesHolder;

    sget-object v4, Ldef/gy;->ALPHA:Landroid/util/Property;

    new-array v1, v1, [F

    aput v5, v1, v2

    .line 176
    invoke-static {v4, v1}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v1

    aput-object v1, v3, v2

    .line 175
    invoke-static {p0, v3}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v1

    iput-object v1, p0, Ldef/gy;->abZ:Landroid/animation/ObjectAnimator;

    .line 179
    :goto_0
    iput-object p1, p0, Ldef/gy;->abW:Landroid/view/View;

    goto :goto_1

    .line 181
    :cond_1
    iget-object v3, p0, Ldef/gy;->abW:Landroid/view/View;

    if-ne v3, p1, :cond_2

    .line 182
    iput-object v0, p0, Ldef/gy;->abW:Landroid/view/View;

    .line 183
    invoke-virtual {p0}, Ldef/gy;->qX()V

    .line 184
    new-array v3, v1, [Landroid/animation/PropertyValuesHolder;

    sget-object v4, Ldef/gy;->ALPHA:Landroid/util/Property;

    new-array v1, v1, [F

    const/4 v5, 0x0

    aput v5, v1, v2

    .line 185
    invoke-static {v4, v1}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v1

    aput-object v1, v3, v2

    .line 184
    invoke-static {p0, v3}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v1

    iput-object v1, p0, Ldef/gy;->abZ:Landroid/animation/ObjectAnimator;

    .line 186
    iget-object v1, p0, Ldef/gy;->abZ:Landroid/animation/ObjectAnimator;

    new-instance v3, Ldef/gy$a;

    invoke-direct {v3, p0, v0, v2}, Ldef/gy$a;-><init>(Ldef/gy;Landroid/view/View;Z)V

    invoke-virtual {v1, v3}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 191
    :cond_2
    :goto_1
    invoke-virtual {p0}, Ldef/gy;->qV()V

    if-eqz p2, :cond_3

    goto :goto_2

    :cond_3
    move-object p1, v0

    .line 193
    :goto_2
    iput-object p1, p0, Ldef/gy;->abW:Landroid/view/View;

    .line 194
    iget-object p1, p0, Ldef/gy;->abZ:Landroid/animation/ObjectAnimator;

    if-eqz p1, :cond_4

    .line 195
    iget-object p1, p0, Ldef/gy;->abZ:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1, p0}, Landroid/animation/ObjectAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 196
    iget-object p1, p0, Ldef/gy;->abZ:Landroid/animation/ObjectAnimator;

    const-wide/16 v0, 0x96

    invoke-virtual {p1, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    :cond_4
    return-void
.end method

.method protected qV()V
    .locals 2

    .line 124
    iget-boolean v0, p0, Ldef/gy;->abV:Z

    if-eqz v0, :cond_0

    .line 125
    iget-object v0, p0, Ldef/gy;->abS:Landroid/view/View;

    iget-object v1, p0, Ldef/gy;->abU:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/view/View;->invalidate(Landroid/graphics/Rect;)V

    const/4 v0, 0x0

    .line 126
    iput-boolean v0, p0, Ldef/gy;->abV:Z

    .line 129
    :cond_0
    invoke-direct {p0}, Ldef/gy;->qW()Landroid/graphics/Rect;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 131
    iget-object v1, p0, Ldef/gy;->abS:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->invalidate(Landroid/graphics/Rect;)V

    :cond_1
    return-void
.end method

.method protected qX()V
    .locals 1

    .line 201
    iget-object v0, p0, Ldef/gy;->abZ:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_0

    .line 202
    iget-object v0, p0, Ldef/gy;->abZ:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->cancel()V

    const/4 v0, 0x0

    .line 203
    iput-object v0, p0, Ldef/gy;->abZ:Landroid/animation/ObjectAnimator;

    :cond_0
    return-void
.end method

.method protected setAlpha(F)V
    .locals 2

    .line 114
    iput p1, p0, Ldef/gy;->mAlpha:F

    .line 115
    iget-object p1, p0, Ldef/gy;->mPaint:Landroid/graphics/Paint;

    iget v0, p0, Ldef/gy;->mAlpha:F

    iget v1, p0, Ldef/gy;->abT:I

    int-to-float v1, v1

    mul-float v0, v0, v1

    float-to-int v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

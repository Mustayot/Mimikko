.class public Lcom/android/launcher3/dragndrop/DragView;
.super Landroid/view/View;
.source "DragView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/dragndrop/DragView$a;,
        Lcom/android/launcher3/dragndrop/DragView$b;
    }
.end annotation


# static fields
.field private static final VO:Landroid/graphics/ColorMatrix;

.field private static final VP:Landroid/graphics/ColorMatrix;

.field public static final VQ:I = 0x78

.field public static final VR:I = 0x96

.field static VS:F


# instance fields
.field private VT:Z

.field private VU:Landroid/graphics/Bitmap;

.field private final VV:I

.field private final VW:I

.field private final VX:I

.field private final VY:F

.field private VZ:Landroid/graphics/Point;

.field private Wa:Landroid/graphics/Rect;

.field private Wb:Z

.field Wc:F

.field private Wd:Z

.field We:Landroid/animation/ValueAnimator;

.field private Wf:F

.field Wg:[F

.field private Wh:Landroid/animation/ValueAnimator;

.field private Wi:I

.field private Wj:I

.field private Wk:Landroid/graphics/drawable/Drawable;

.field private Wl:Landroid/graphics/drawable/Drawable;

.field private Wm:Lcom/android/launcher3/dragndrop/DragView$b;

.field private Wn:Lcom/android/launcher3/dragndrop/DragView$b;

.field private Wo:Landroid/graphics/Path;

.field private Wp:Landroid/graphics/drawable/Drawable;

.field private Wq:Landroid/graphics/ColorMatrixColorFilter;

.field private mBitmap:Landroid/graphics/Bitmap;

.field private mLastTouchX:I

.field private mLastTouchY:I

.field mPaint:Landroid/graphics/Paint;

.field private final mTempLoc:[I

.field private final pD:Lcom/android/launcher3/Launcher;

.field private final pI:Lcom/android/launcher3/dragndrop/DragLayer;

.field final zS:Lcom/android/launcher3/dragndrop/b;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 75
    new-instance v0, Landroid/graphics/ColorMatrix;

    invoke-direct {v0}, Landroid/graphics/ColorMatrix;-><init>()V

    sput-object v0, Lcom/android/launcher3/dragndrop/DragView;->VO:Landroid/graphics/ColorMatrix;

    .line 76
    new-instance v0, Landroid/graphics/ColorMatrix;

    invoke-direct {v0}, Landroid/graphics/ColorMatrix;-><init>()V

    sput-object v0, Lcom/android/launcher3/dragndrop/DragView;->VP:Landroid/graphics/ColorMatrix;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 81
    sput v0, Lcom/android/launcher3/dragndrop/DragView;->VS:F

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/Launcher;Landroid/graphics/Bitmap;IIFF)V
    .locals 4

    .line 134
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 83
    iput-boolean v0, p0, Lcom/android/launcher3/dragndrop/DragView;->VT:Z

    const/4 v0, 0x2

    .line 91
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->mTempLoc:[I

    const/4 v1, 0x0

    .line 93
    iput-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->VZ:Landroid/graphics/Point;

    .line 94
    iput-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wa:Landroid/graphics/Rect;

    const/4 v1, 0x0

    .line 98
    iput-boolean v1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wb:Z

    const/4 v2, 0x0

    .line 99
    iput v2, p0, Lcom/android/launcher3/dragndrop/DragView;->Wc:F

    .line 100
    iput-boolean v1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wd:Z

    const/high16 v2, 0x3f800000    # 1.0f

    .line 105
    iput v2, p0, Lcom/android/launcher3/dragndrop/DragView;->Wf:F

    .line 135
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragView;->pD:Lcom/android/launcher3/Launcher;

    .line 136
    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v2

    iput-object v2, p0, Lcom/android/launcher3/dragndrop/DragView;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    .line 137
    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jC()Lcom/android/launcher3/dragndrop/b;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragView;->zS:Lcom/android/launcher3/dragndrop/b;

    .line 139
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    int-to-float p1, p1

    add-float/2addr p1, p6

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p6

    int-to-float p6, p6

    div-float/2addr p1, p6

    .line 142
    invoke-virtual {p0, p5}, Lcom/android/launcher3/dragndrop/DragView;->setScaleX(F)V

    .line 143
    invoke-virtual {p0, p5}, Lcom/android/launcher3/dragndrop/DragView;->setScaleY(F)V

    .line 146
    new-array p6, v0, [F

    fill-array-data p6, :array_0

    invoke-static {p6}, Lcom/android/launcher3/ac;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p6

    iput-object p6, p0, Lcom/android/launcher3/dragndrop/DragView;->We:Landroid/animation/ValueAnimator;

    .line 147
    iget-object p6, p0, Lcom/android/launcher3/dragndrop/DragView;->We:Landroid/animation/ValueAnimator;

    const-wide/16 v2, 0x96

    invoke-virtual {p6, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 148
    iget-object p6, p0, Lcom/android/launcher3/dragndrop/DragView;->We:Landroid/animation/ValueAnimator;

    new-instance v2, Lcom/android/launcher3/dragndrop/DragView$1;

    invoke-direct {v2, p0, p5, p1}, Lcom/android/launcher3/dragndrop/DragView$1;-><init>(Lcom/android/launcher3/dragndrop/DragView;FF)V

    invoke-virtual {p6, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 165
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragView;->We:Landroid/animation/ValueAnimator;

    new-instance p6, Lcom/android/launcher3/dragndrop/DragView$2;

    invoke-direct {p6, p0}, Lcom/android/launcher3/dragndrop/DragView$2;-><init>(Lcom/android/launcher3/dragndrop/DragView;)V

    invoke-virtual {p1, p6}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 174
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p6

    invoke-static {p2, v1, v1, p1, p6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragView;->mBitmap:Landroid/graphics/Bitmap;

    .line 175
    new-instance p1, Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p6

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    invoke-direct {p1, v1, v1, p6, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p0, p1}, Lcom/android/launcher3/dragndrop/DragView;->setDragRegion(Landroid/graphics/Rect;)V

    .line 178
    iput p3, p0, Lcom/android/launcher3/dragndrop/DragView;->VW:I

    .line 179
    iput p4, p0, Lcom/android/launcher3/dragndrop/DragView;->VX:I

    .line 181
    iput p5, p0, Lcom/android/launcher3/dragndrop/DragView;->VY:F

    .line 184
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 185
    invoke-virtual {p0, p1, p1}, Lcom/android/launcher3/dragndrop/DragView;->measure(II)V

    .line 186
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragView;->mPaint:Landroid/graphics/Paint;

    .line 188
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/DragView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/android/launcher3/ba$g;->blur_size_medium_outline:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/dragndrop/DragView;->VV:I

    .line 189
    sget-boolean p1, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz p1, :cond_0

    .line 190
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/DragView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/android/launcher3/ba$g;->drag_elevation:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/dragndrop/DragView;->setElevation(F)V

    goto :goto_0

    .line 192
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/DragView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/android/launcher3/ba$g;->drag_elevation:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    invoke-static {p0, p1}, Landroid/support/v4/view/ViewCompat;->setElevation(Landroid/view/View;F)V

    :goto_0
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static synthetic a(Lcom/android/launcher3/dragndrop/DragView;I)I
    .locals 0

    .line 74
    iput p1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wi:I

    return p1
.end method

.method static synthetic a(Lcom/android/launcher3/dragndrop/DragView;Landroid/graphics/ColorMatrixColorFilter;)Landroid/graphics/ColorMatrixColorFilter;
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wq:Landroid/graphics/ColorMatrixColorFilter;

    return-object p1
.end method

.method static synthetic a(Lcom/android/launcher3/dragndrop/DragView;Landroid/graphics/Path;)Landroid/graphics/Path;
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wo:Landroid/graphics/Path;

    return-object p1
.end method

.method private a(Lcom/android/launcher3/aa;Lcom/android/launcher3/ad;Ljava/lang/Object;)Landroid/graphics/drawable/Drawable;
    .locals 6
    .annotation build Landroid/annotation/TargetApi;
        value = 0x1a
    .end annotation

    .line 369
    invoke-virtual {p2}, Lcom/android/launcher3/ad;->kA()Lcom/android/launcher3/y;

    move-result-object v0

    iget v0, v0, Lcom/android/launcher3/y;->yQ:I

    .line 370
    iget v1, p1, Lcom/android/launcher3/aa;->ze:I

    const/4 v2, 0x6

    if-ne v1, v2, :cond_2

    .line 371
    iget-wide v1, p1, Lcom/android/launcher3/aa;->id:J

    const-wide/16 v3, -0x1

    cmp-long p1, v1, v3

    if-eqz p1, :cond_1

    instance-of p1, p3, Lcom/android/launcher3/shortcuts/e;

    if-nez p1, :cond_0

    goto :goto_0

    .line 375
    :cond_0
    check-cast p3, Lcom/android/launcher3/shortcuts/e;

    .line 376
    invoke-virtual {p2}, Lcom/android/launcher3/ad;->kw()Lcom/android/launcher3/t;

    move-result-object p1

    invoke-static {p3, p1}, Lcom/android/launcher3/graphics/LauncherIcons;->getShortcutInfoBadge(Lcom/android/launcher3/shortcuts/e;Lcom/android/launcher3/t;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 378
    iget-object p2, p0, Lcom/android/launcher3/dragndrop/DragView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p2}, Lcom/android/launcher3/Launcher;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/android/launcher3/ba$g;->profile_badge_size:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    int-to-float p3, v0

    sub-float p2, p3, p2

    div-float v3, p2, p3

    .line 380
    new-instance p2, Landroid/graphics/drawable/InsetDrawable;

    new-instance v1, Lcom/android/launcher3/n;

    invoke-direct {v1, p1}, Lcom/android/launcher3/n;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p2

    move v2, v3

    invoke-direct/range {v0 .. v5}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;FFFF)V

    return-object p2

    .line 373
    :cond_1
    :goto_0
    new-instance p1, Lcom/android/launcher3/dragndrop/DragView$a;

    invoke-direct {p1, v0}, Lcom/android/launcher3/dragndrop/DragView$a;-><init>(I)V

    return-object p1

    .line 382
    :cond_2
    iget p2, p1, Lcom/android/launcher3/aa;->ze:I

    const/4 v1, 0x2

    if-ne p2, v1, :cond_3

    .line 383
    check-cast p3, Lcom/android/launcher3/dragndrop/f;

    invoke-virtual {p3}, Lcom/android/launcher3/dragndrop/f;->pD()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1

    .line 385
    :cond_3
    iget-object p2, p0, Lcom/android/launcher3/dragndrop/DragView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p2}, Lcom/android/launcher3/Launcher;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    new-instance p3, Lcom/android/launcher3/dragndrop/DragView$a;

    invoke-direct {p3, v0}, Lcom/android/launcher3/dragndrop/DragView$a;-><init>(I)V

    iget-object p1, p1, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    .line 386
    invoke-virtual {p2, p3, p1}, Landroid/content/pm/PackageManager;->getUserBadgedIcon(Landroid/graphics/drawable/Drawable;Landroid/os/UserHandle;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method private a(Lcom/android/launcher3/aa;Lcom/android/launcher3/ad;[Ljava/lang/Object;)Landroid/graphics/drawable/Drawable;
    .locals 6

    .line 323
    iget v0, p1, Lcom/android/launcher3/aa;->ze:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 324
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v0}, Lcom/android/launcher3/compat/i;->an(Landroid/content/Context;)Lcom/android/launcher3/compat/i;

    move-result-object v0

    .line 325
    invoke-virtual {p1}, Lcom/android/launcher3/aa;->getIntent()Landroid/content/Intent;

    move-result-object v3

    iget-object p1, p1, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    invoke-virtual {v0, v3, p1}, Lcom/android/launcher3/compat/i;->b(Landroid/content/Intent;Landroid/os/UserHandle;)Lcom/android/launcher3/compat/f;

    move-result-object p1

    .line 326
    aput-object p1, p3, v2

    if-eqz p1, :cond_0

    .line 327
    invoke-virtual {p2}, Lcom/android/launcher3/ad;->kw()Lcom/android/launcher3/t;

    move-result-object p2

    .line 328
    invoke-virtual {p2, p1, v2}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/compat/f;Z)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    :cond_0
    return-object v1

    .line 329
    :cond_1
    iget v0, p1, Lcom/android/launcher3/aa;->ze:I

    const/4 v3, 0x6

    if-ne v0, v3, :cond_4

    .line 330
    instance-of v0, p1, Lcom/android/launcher3/widget/a;

    if-eqz v0, :cond_2

    .line 331
    check-cast p1, Lcom/android/launcher3/widget/a;

    iget-object p1, p1, Lcom/android/launcher3/widget/a;->afh:Lcom/android/launcher3/compat/q;

    .line 333
    aput-object p1, p3, v2

    .line 334
    invoke-virtual {p2}, Lcom/android/launcher3/ad;->kw()Lcom/android/launcher3/t;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/launcher3/compat/q;->c(Lcom/android/launcher3/t;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1

    .line 336
    :cond_2
    invoke-static {p1}, Lcom/android/launcher3/shortcuts/f;->t(Lcom/android/launcher3/aa;)Lcom/android/launcher3/shortcuts/f;

    move-result-object p1

    .line 337
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v0}, Lcom/android/launcher3/shortcuts/a;->aM(Landroid/content/Context;)Lcom/android/launcher3/shortcuts/a;

    move-result-object v0

    .line 338
    iget-object v3, p1, Lcom/android/launcher3/shortcuts/f;->componentName:Landroid/content/ComponentName;

    .line 339
    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    invoke-virtual {p1}, Lcom/android/launcher3/shortcuts/f;->getId()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v2

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    iget-object p1, p1, Lcom/android/launcher3/shortcuts/f;->yl:Landroid/os/UserHandle;

    .line 338
    invoke-virtual {v0, v3, v4, p1}, Lcom/android/launcher3/shortcuts/a;->b(Ljava/lang/String;Ljava/util/List;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object p1

    .line 340
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    return-object v1

    .line 343
    :cond_3
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    aput-object v1, p3, v2

    .line 344
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/shortcuts/e;

    .line 345
    invoke-virtual {p2}, Lcom/android/launcher3/ad;->kA()Lcom/android/launcher3/y;

    move-result-object p2

    iget p2, p2, Lcom/android/launcher3/y;->yR:I

    .line 344
    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/shortcuts/a;->a(Lcom/android/launcher3/shortcuts/e;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1

    .line 347
    :cond_4
    iget p1, p1, Lcom/android/launcher3/aa;->ze:I

    const/4 p2, 0x2

    if-ne p1, p2, :cond_5

    return-object v1

    :cond_5
    return-object v1
.end method

.method static synthetic a(Lcom/android/launcher3/dragndrop/DragView;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wp:Landroid/graphics/drawable/Drawable;

    return-object p1
.end method

.method static synthetic a(Lcom/android/launcher3/dragndrop/DragView;Lcom/android/launcher3/aa;Lcom/android/launcher3/ad;Ljava/lang/Object;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/dragndrop/DragView;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/ad;Ljava/lang/Object;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/android/launcher3/dragndrop/DragView;Lcom/android/launcher3/aa;Lcom/android/launcher3/ad;[Ljava/lang/Object;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/dragndrop/DragView;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/ad;[Ljava/lang/Object;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/android/launcher3/dragndrop/DragView;Lcom/android/launcher3/dragndrop/DragView$b;)Lcom/android/launcher3/dragndrop/DragView$b;
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wm:Lcom/android/launcher3/dragndrop/DragView$b;

    return-object p1
.end method

.method static synthetic a(Lcom/android/launcher3/dragndrop/DragView;Z)Z
    .locals 0

    .line 74
    iput-boolean p1, p0, Lcom/android/launcher3/dragndrop/DragView;->VT:Z

    return p1
.end method

.method static synthetic b(Lcom/android/launcher3/dragndrop/DragView;I)I
    .locals 0

    .line 74
    iput p1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wj:I

    return p1
.end method

.method static synthetic b(Lcom/android/launcher3/dragndrop/DragView;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wk:Landroid/graphics/drawable/Drawable;

    return-object p1
.end method

.method static synthetic b(Lcom/android/launcher3/dragndrop/DragView;Lcom/android/launcher3/dragndrop/DragView$b;)Lcom/android/launcher3/dragndrop/DragView$b;
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wn:Lcom/android/launcher3/dragndrop/DragView$b;

    return-object p1
.end method

.method private b([F)V
    .locals 4
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    .line 528
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->Wg:[F

    if-nez v0, :cond_0

    new-instance v0, Landroid/graphics/ColorMatrix;

    invoke-direct {v0}, Landroid/graphics/ColorMatrix;-><init>()V

    invoke-virtual {v0}, Landroid/graphics/ColorMatrix;->getArray()[F

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->Wg:[F

    .line 529
    :goto_0
    array-length v1, v0

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v1

    iput-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wg:[F

    .line 531
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wh:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_1

    .line 532
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wh:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 534
    :cond_1
    new-instance v1, Landroid/animation/FloatArrayEvaluator;

    iget-object v2, p0, Lcom/android/launcher3/dragndrop/DragView;->Wg:[F

    invoke-direct {v1, v2}, Landroid/animation/FloatArrayEvaluator;-><init>([F)V

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object p1, v2, v0

    invoke-static {v1, v2}, Landroid/animation/ValueAnimator;->ofObject(Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wh:Landroid/animation/ValueAnimator;

    .line 536
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wh:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x78

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 537
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wh:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/android/launcher3/dragndrop/DragView$5;

    invoke-direct {v0, p0}, Lcom/android/launcher3/dragndrop/DragView$5;-><init>(Lcom/android/launcher3/dragndrop/DragView;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 544
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wh:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method static synthetic b(Lcom/android/launcher3/dragndrop/DragView;)Z
    .locals 0

    .line 74
    iget-boolean p0, p0, Lcom/android/launcher3/dragndrop/DragView;->Wd:Z

    return p0
.end method

.method static synthetic c(Lcom/android/launcher3/dragndrop/DragView;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wl:Landroid/graphics/drawable/Drawable;

    return-object p1
.end method

.method static synthetic c(Lcom/android/launcher3/dragndrop/DragView;)Lcom/android/launcher3/Launcher;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/android/launcher3/dragndrop/DragView;->pD:Lcom/android/launcher3/Launcher;

    return-object p0
.end method

.method static synthetic d(Lcom/android/launcher3/dragndrop/DragView;)Landroid/graphics/Bitmap;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/android/launcher3/dragndrop/DragView;->mBitmap:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic e(Lcom/android/launcher3/dragndrop/DragView;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/android/launcher3/dragndrop/DragView;->Wp:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method static synthetic f(Lcom/android/launcher3/dragndrop/DragView;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/android/launcher3/dragndrop/DragView;->Wk:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method static synthetic g(Lcom/android/launcher3/dragndrop/DragView;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/android/launcher3/dragndrop/DragView;->Wl:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method static synthetic h(Lcom/android/launcher3/dragndrop/DragView;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/android/launcher3/dragndrop/DragView;->py()V

    return-void
.end method

.method static synthetic i(Lcom/android/launcher3/dragndrop/DragView;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/android/launcher3/dragndrop/DragView;->pA()V

    return-void
.end method

.method private pA()V
    .locals 2

    .line 632
    iget v0, p0, Lcom/android/launcher3/dragndrop/DragView;->mLastTouchX:I

    iget v1, p0, Lcom/android/launcher3/dragndrop/DragView;->VW:I

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wi:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Lcom/android/launcher3/dragndrop/DragView;->setTranslationX(F)V

    .line 633
    iget v0, p0, Lcom/android/launcher3/dragndrop/DragView;->mLastTouchY:I

    iget v1, p0, Lcom/android/launcher3/dragndrop/DragView;->VX:I

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wj:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Lcom/android/launcher3/dragndrop/DragView;->setTranslationY(F)V

    return-void
.end method

.method private py()V
    .locals 2
    .annotation build Landroid/annotation/TargetApi;
        value = 0x1a
    .end annotation

    .line 287
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->Wg:[F

    if-nez v0, :cond_0

    .line 288
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 290
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->Wo:Landroid/graphics/Path;

    if-eqz v0, :cond_2

    .line 291
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->Wk:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wq:Landroid/graphics/ColorMatrixColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 292
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->Wk:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wq:Landroid/graphics/ColorMatrixColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 293
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->Wp:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wq:Landroid/graphics/ColorMatrixColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    goto :goto_0

    .line 296
    :cond_0
    new-instance v0, Landroid/graphics/ColorMatrixColorFilter;

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wg:[F

    invoke-direct {v0, v1}, Landroid/graphics/ColorMatrixColorFilter;-><init>([F)V

    .line 297
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 299
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wo:Landroid/graphics/Path;

    if-eqz v1, :cond_2

    .line 300
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wq:Landroid/graphics/ColorMatrixColorFilter;

    if-eqz v1, :cond_1

    .line 301
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->Wq:Landroid/graphics/ColorMatrixColorFilter;

    sget-object v1, Lcom/android/launcher3/dragndrop/DragView;->VO:Landroid/graphics/ColorMatrix;

    invoke-virtual {v0, v1}, Landroid/graphics/ColorMatrixColorFilter;->getColorMatrix(Landroid/graphics/ColorMatrix;)V

    .line 302
    sget-object v0, Lcom/android/launcher3/dragndrop/DragView;->VP:Landroid/graphics/ColorMatrix;

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wg:[F

    invoke-virtual {v0, v1}, Landroid/graphics/ColorMatrix;->set([F)V

    .line 303
    sget-object v0, Lcom/android/launcher3/dragndrop/DragView;->VO:Landroid/graphics/ColorMatrix;

    sget-object v1, Lcom/android/launcher3/dragndrop/DragView;->VP:Landroid/graphics/ColorMatrix;

    invoke-virtual {v0, v1}, Landroid/graphics/ColorMatrix;->postConcat(Landroid/graphics/ColorMatrix;)V

    .line 305
    new-instance v0, Landroid/graphics/ColorMatrixColorFilter;

    sget-object v1, Lcom/android/launcher3/dragndrop/DragView;->VO:Landroid/graphics/ColorMatrix;

    invoke-direct {v0, v1}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    .line 308
    :cond_1
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wk:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 309
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wl:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 310
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wp:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 314
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/DragView;->invalidate()V

    return-void
.end method

.method public static setColorScale(ILandroid/graphics/ColorMatrix;)V
    .locals 4

    .line 713
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr v0, v1

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    .line 714
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v1

    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p0, v1

    .line 713
    invoke-virtual {p1, v0, v2, v3, p0}, Landroid/graphics/ColorMatrix;->setScale(FFFF)V

    return-void
.end method


# virtual methods
.method public F(II)V
    .locals 2

    if-lez p1, :cond_0

    if-lez p2, :cond_0

    .line 596
    iget v0, p0, Lcom/android/launcher3/dragndrop/DragView;->mLastTouchX:I

    if-lez v0, :cond_0

    iget v0, p0, Lcom/android/launcher3/dragndrop/DragView;->mLastTouchY:I

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->Wo:Landroid/graphics/Path;

    if-eqz v0, :cond_0

    .line 598
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->Wm:Lcom/android/launcher3/dragndrop/DragView$b;

    iget v1, p0, Lcom/android/launcher3/dragndrop/DragView;->mLastTouchX:I

    sub-int/2addr v1, p1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/dragndrop/DragView$b;->R(F)V

    .line 599
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->Wn:Lcom/android/launcher3/dragndrop/DragView$b;

    iget v1, p0, Lcom/android/launcher3/dragndrop/DragView;->mLastTouchY:I

    sub-int/2addr v1, p2

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/dragndrop/DragView$b;->R(F)V

    .line 601
    :cond_0
    iput p1, p0, Lcom/android/launcher3/dragndrop/DragView;->mLastTouchX:I

    .line 602
    iput p2, p0, Lcom/android/launcher3/dragndrop/DragView;->mLastTouchY:I

    .line 603
    invoke-direct {p0}, Lcom/android/launcher3/dragndrop/DragView;->pA()V

    return-void
.end method

.method public G(II)V
    .locals 2

    .line 614
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->We:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 617
    :cond_0
    iput p1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wi:I

    .line 618
    iput p2, p0, Lcom/android/launcher3/dragndrop/DragView;->Wj:I

    .line 619
    invoke-direct {p0}, Lcom/android/launcher3/dragndrop/DragView;->pA()V

    .line 620
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->We:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/android/launcher3/dragndrop/DragView$7;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/launcher3/dragndrop/DragView$7;-><init>(Lcom/android/launcher3/dragndrop/DragView;II)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void
.end method

.method public a(IILjava/lang/Runnable;I)V
    .locals 10

    .line 607
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->mTempLoc:[I

    iget v1, p0, Lcom/android/launcher3/dragndrop/DragView;->VW:I

    sub-int/2addr p1, v1

    const/4 v1, 0x0

    aput p1, v0, v1

    .line 608
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragView;->mTempLoc:[I

    iget v0, p0, Lcom/android/launcher3/dragndrop/DragView;->VX:I

    sub-int/2addr p2, v0

    const/4 v0, 0x1

    aput p2, p1, v0

    .line 609
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    iget-object v3, p0, Lcom/android/launcher3/dragndrop/DragView;->mTempLoc:[I

    iget v5, p0, Lcom/android/launcher3/dragndrop/DragView;->VY:F

    iget v6, p0, Lcom/android/launcher3/dragndrop/DragView;->VY:F

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    move-object v2, p0

    move-object v8, p3

    move v9, p4

    invoke-virtual/range {v1 .. v9}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Lcom/android/launcher3/dragndrop/DragView;[IFFFILjava/lang/Runnable;I)V

    return-void
.end method

.method public ba(I)V
    .locals 3

    const/4 v0, 0x2

    .line 486
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Lcom/android/launcher3/ac;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    int-to-long v1, p1

    .line 487
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 488
    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-direct {p1, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 489
    new-instance p1, Lcom/android/launcher3/dragndrop/DragView$4;

    invoke-direct {p1, p0}, Lcom/android/launcher3/dragndrop/DragView$4;-><init>(Lcom/android/launcher3/dragndrop/DragView;)V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 496
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public bh()V
    .locals 1

    const/4 v0, 0x1

    .line 583
    iput-boolean v0, p0, Lcom/android/launcher3/dragndrop/DragView;->Wd:Z

    .line 584
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->We:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->We:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 585
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->We:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    return-void
.end method

.method public getBlurSizeOutline()I
    .locals 1

    .line 643
    iget v0, p0, Lcom/android/launcher3/dragndrop/DragView;->VV:I

    return v0
.end method

.method public getDragRegion()Landroid/graphics/Rect;
    .locals 1

    .line 433
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->Wa:Landroid/graphics/Rect;

    return-object v0
.end method

.method public getDragRegionHeight()I
    .locals 1

    .line 417
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->Wa:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    return v0
.end method

.method public getDragRegionLeft()I
    .locals 1

    .line 405
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->Wa:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    return v0
.end method

.method public getDragRegionTop()I
    .locals 1

    .line 409
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->Wa:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    return v0
.end method

.method public getDragRegionWidth()I
    .locals 1

    .line 413
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->Wa:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    return v0
.end method

.method public getDragVisualizeOffset()Landroid/graphics/Point;
    .locals 1

    .line 425
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->VZ:Landroid/graphics/Point;

    return-object v0
.end method

.method public getInitialScale()F
    .locals 1

    .line 647
    iget v0, p0, Lcom/android/launcher3/dragndrop/DragView;->VY:F

    return v0
.end method

.method public getIntrinsicIconScaleFactor()F
    .locals 1

    .line 401
    iget v0, p0, Lcom/android/launcher3/dragndrop/DragView;->Wf:F

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    const/4 v0, 0x1

    .line 438
    iput-boolean v0, p0, Lcom/android/launcher3/dragndrop/DragView;->Wb:Z

    .line 440
    iget-boolean v1, p0, Lcom/android/launcher3/dragndrop/DragView;->VT:Z

    if-eqz v1, :cond_4

    .line 442
    iget v1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wc:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_0

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->VU:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/high16 v1, 0x437f0000    # 255.0f

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v0, :cond_2

    if-eqz v0, :cond_1

    .line 444
    iget v4, p0, Lcom/android/launcher3/dragndrop/DragView;->Wc:F

    sub-float v4, v3, v4

    mul-float v4, v4, v1

    float-to-int v4, v4

    goto :goto_1

    :cond_1
    const/16 v4, 0xff

    .line 445
    :goto_1
    iget-object v5, p0, Lcom/android/launcher3/dragndrop/DragView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 447
    :cond_2
    iget-object v4, p0, Lcom/android/launcher3/dragndrop/DragView;->mBitmap:Landroid/graphics/Bitmap;

    iget-object v5, p0, Lcom/android/launcher3/dragndrop/DragView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v2, v2, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    if-eqz v0, :cond_4

    .line 449
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->mPaint:Landroid/graphics/Paint;

    iget v4, p0, Lcom/android/launcher3/dragndrop/DragView;->Wc:F

    mul-float v4, v4, v1

    float-to-int v1, v4

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 451
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_3

    .line 453
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 454
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, v3

    iget-object v4, p0, Lcom/android/launcher3/dragndrop/DragView;->VU:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v1, v4

    .line 455
    iget-object v4, p0, Lcom/android/launcher3/dragndrop/DragView;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float v4, v4, v3

    iget-object v3, p0, Lcom/android/launcher3/dragndrop/DragView;->VU:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v4, v3

    .line 456
    invoke-virtual {p1, v1, v4}, Landroid/graphics/Canvas;->scale(FF)V

    .line 457
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->VU:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcom/android/launcher3/dragndrop/DragView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 458
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto :goto_2

    .line 460
    :cond_3
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 461
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, v3

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->VU:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 462
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, v3

    iget-object v3, p0, Lcom/android/launcher3/dragndrop/DragView;->VU:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v1, v3

    .line 463
    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 464
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->VU:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 465
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 470
    :cond_4
    :goto_2
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->Wo:Landroid/graphics/Path;

    if-eqz v0, :cond_5

    .line 471
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 472
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wo:Landroid/graphics/Path;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 473
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wk:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 474
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wm:Lcom/android/launcher3/dragndrop/DragView$b;

    invoke-static {v1}, Lcom/android/launcher3/dragndrop/DragView$b;->a(Lcom/android/launcher3/dragndrop/DragView$b;)F

    move-result v1

    iget-object v2, p0, Lcom/android/launcher3/dragndrop/DragView;->Wn:Lcom/android/launcher3/dragndrop/DragView$b;

    invoke-static {v2}, Lcom/android/launcher3/dragndrop/DragView$b;->a(Lcom/android/launcher3/dragndrop/DragView$b;)F

    move-result v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 475
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wl:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 476
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 477
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->Wp:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_5
    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 392
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragView;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    iget-object p2, p0, Lcom/android/launcher3/dragndrop/DragView;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/dragndrop/DragView;->setMeasuredDimension(II)V

    return-void
.end method

.method public pz()Z
    .locals 1

    .line 548
    iget-boolean v0, p0, Lcom/android/launcher3/dragndrop/DragView;->Wb:Z

    return v0
.end method

.method public remove()V
    .locals 1

    .line 637
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/DragView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 638
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/dragndrop/DragLayer;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public setAlpha(F)V
    .locals 2

    .line 553
    invoke-super {p0, p1}, Landroid/view/View;->setAlpha(F)V

    .line 554
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->mPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float p1, p1, v1

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 555
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/DragView;->invalidate()V

    return-void
.end method

.method public setColor(I)V
    .locals 2

    .line 500
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->mPaint:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    .line 501
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->mPaint:Landroid/graphics/Paint;

    :cond_0
    if-eqz p1, :cond_2

    .line 504
    new-instance v0, Landroid/graphics/ColorMatrix;

    invoke-direct {v0}, Landroid/graphics/ColorMatrix;-><init>()V

    const/4 v1, 0x0

    .line 505
    invoke-virtual {v0, v1}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 507
    new-instance v1, Landroid/graphics/ColorMatrix;

    invoke-direct {v1}, Landroid/graphics/ColorMatrix;-><init>()V

    .line 508
    invoke-static {p1, v1}, Lcom/android/launcher3/util/ac;->a(ILandroid/graphics/ColorMatrix;)V

    .line 509
    invoke-virtual {v0, v1}, Landroid/graphics/ColorMatrix;->postConcat(Landroid/graphics/ColorMatrix;)V

    .line 511
    sget-boolean p1, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz p1, :cond_1

    .line 512
    invoke-virtual {v0}, Landroid/graphics/ColorMatrix;->getArray()[F

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/launcher3/dragndrop/DragView;->b([F)V

    goto :goto_1

    .line 514
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragView;->mPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v1, v0}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 515
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/DragView;->invalidate()V

    goto :goto_1

    .line 518
    :cond_2
    sget-boolean p1, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wg:[F

    if-nez p1, :cond_3

    goto :goto_0

    .line 521
    :cond_3
    new-instance p1, Landroid/graphics/ColorMatrix;

    invoke-direct {p1}, Landroid/graphics/ColorMatrix;-><init>()V

    invoke-virtual {p1}, Landroid/graphics/ColorMatrix;->getArray()[F

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/launcher3/dragndrop/DragView;->b([F)V

    goto :goto_1

    .line 519
    :cond_4
    :goto_0
    invoke-direct {p0}, Lcom/android/launcher3/dragndrop/DragView;->py()V

    :goto_1
    return-void
.end method

.method public setCrossFadeBitmap(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 482
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragView;->VU:Landroid/graphics/Bitmap;

    return-void
.end method

.method public setDragRegion(Landroid/graphics/Rect;)V
    .locals 0

    .line 429
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wa:Landroid/graphics/Rect;

    return-void
.end method

.method public setDragVisualizeOffset(Landroid/graphics/Point;)V
    .locals 0

    .line 421
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragView;->VZ:Landroid/graphics/Point;

    return-void
.end method

.method public setIntrinsicIconScaleFactor(F)V
    .locals 0

    .line 397
    iput p1, p0, Lcom/android/launcher3/dragndrop/DragView;->Wf:F

    return-void
.end method

.method public setItemInfo(Lcom/android/launcher3/aa;)V
    .locals 2
    .annotation build Landroid/annotation/TargetApi;
        value = 0x1a
    .end annotation

    .line 202
    sget-boolean v0, Lcom/android/launcher3/bf;->Jq:Z

    if-nez v0, :cond_0

    return-void

    .line 205
    :cond_0
    iget v0, p1, Lcom/android/launcher3/aa;->ze:I

    if-eqz v0, :cond_1

    iget v0, p1, Lcom/android/launcher3/aa;->ze:I

    const/4 v1, 0x6

    if-eq v0, v1, :cond_1

    iget v0, p1, Lcom/android/launcher3/aa;->ze:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    return-void

    .line 211
    :cond_1
    invoke-static {}, Lcom/android/launcher3/LauncherModel;->lf()Landroid/os/Looper;

    move-result-object v0

    .line 212
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/android/launcher3/dragndrop/DragView$3;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/dragndrop/DragView$3;-><init>(Lcom/android/launcher3/dragndrop/DragView;Lcom/android/launcher3/aa;)V

    invoke-virtual {v1, v0}, Landroid/os/Handler;->postAtFrontOfQueue(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public show(II)V
    .locals 2

    .line 565
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/dragndrop/DragLayer;->addView(Landroid/view/View;)V

    .line 568
    new-instance v0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;-><init>(II)V

    .line 569
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    iput v1, v0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->width:I

    .line 570
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragView;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    iput v1, v0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->height:I

    const/4 v1, 0x1

    .line 571
    iput-boolean v1, v0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->VK:Z

    .line 572
    invoke-virtual {p0, v0}, Lcom/android/launcher3/dragndrop/DragView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 573
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/dragndrop/DragView;->F(II)V

    .line 575
    new-instance p1, Lcom/android/launcher3/dragndrop/DragView$6;

    invoke-direct {p1, p0}, Lcom/android/launcher3/dragndrop/DragView$6;-><init>(Lcom/android/launcher3/dragndrop/DragView;)V

    invoke-virtual {p0, p1}, Lcom/android/launcher3/dragndrop/DragView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

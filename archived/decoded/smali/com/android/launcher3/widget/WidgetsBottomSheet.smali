.class public Lcom/android/launcher3/widget/WidgetsBottomSheet;
.super Lcom/android/launcher3/AbstractFloatingView;
.source "WidgetsBottomSheet.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;
.implements Lcom/android/launcher3/dragndrop/b$a;
.implements Lcom/android/launcher3/touch/SwipeDetector$b;
.implements Lcom/android/launcher3/util/ae;
.implements Lcom/android/launcher3/w;


# instance fields
.field private Pv:Landroid/view/animation/Interpolator;

.field private Pw:Lcom/android/launcher3/touch/SwipeDetector$c;

.field private aga:Lcom/android/launcher3/touch/SwipeDetector;

.field private apg:I

.field private aph:I

.field private api:F

.field private apj:Lcom/android/launcher3/aa;

.field private apk:Landroid/animation/ObjectAnimator;

.field private apl:Landroid/view/View;

.field private pD:Lcom/android/launcher3/Launcher;

.field private wg:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 78
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/widget/WidgetsBottomSheet;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 82
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/AbstractFloatingView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 83
    invoke-virtual {p0, p2}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->setWillNotDraw(Z)V

    .line 84
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p3

    iput-object p3, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->pD:Lcom/android/launcher3/Launcher;

    .line 85
    new-array p3, p2, [Landroid/animation/PropertyValuesHolder;

    invoke-static {p0, p3}, Lcom/android/launcher3/ac;->a(Landroid/view/View;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object p3

    iput-object p3, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apk:Landroid/animation/ObjectAnimator;

    .line 88
    invoke-static {}, Lcom/android/launcher3/compat/p;->oU()Landroid/view/animation/Interpolator;

    move-result-object p3

    iput-object p3, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->Pv:Landroid/view/animation/Interpolator;

    .line 89
    new-instance p3, Lcom/android/launcher3/touch/SwipeDetector$c;

    invoke-direct {p3}, Lcom/android/launcher3/touch/SwipeDetector$c;-><init>()V

    iput-object p3, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->Pw:Lcom/android/launcher3/touch/SwipeDetector$c;

    .line 90
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3}, Landroid/graphics/Rect;-><init>()V

    iput-object p3, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->wg:Landroid/graphics/Rect;

    .line 91
    new-instance p3, Lcom/android/launcher3/touch/SwipeDetector;

    sget-object v0, Lcom/android/launcher3/touch/SwipeDetector;->ako:Lcom/android/launcher3/touch/SwipeDetector$a;

    invoke-direct {p3, p1, p0, v0}, Lcom/android/launcher3/touch/SwipeDetector;-><init>(Landroid/content/Context;Lcom/android/launcher3/touch/SwipeDetector$b;Lcom/android/launcher3/touch/SwipeDetector$a;)V

    iput-object p3, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->aga:Lcom/android/launcher3/touch/SwipeDetector;

    .line 92
    sget-boolean p3, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz p3, :cond_0

    .line 93
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    sget p3, Lcom/android/launcher3/ba$m;->gradient_bg:I

    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->pD:Lcom/android/launcher3/Launcher;

    .line 94
    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    .line 93
    invoke-virtual {p1, p3, v0, p2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/graphics/GradientView;

    iput-object p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apl:Landroid/view/View;

    goto :goto_0

    .line 96
    :cond_0
    new-instance p2, Landroid/view/View;

    invoke-direct {p2, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apl:Landroid/view/View;

    .line 97
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apl:Landroid/view/View;

    const/high16 p2, -0x67000000

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    :goto_0
    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/widget/WidgetsBottomSheet;)Lcom/android/launcher3/touch/SwipeDetector;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->aga:Lcom/android/launcher3/touch/SwipeDetector;

    return-object p0
.end method

.method private aW(Z)V
    .locals 4

    .line 190
    iget-boolean v0, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->pa:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apk:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x1

    .line 193
    iput-boolean v0, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->pa:Z

    .line 194
    iget-object v1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->pD:Lcom/android/launcher3/Launcher;

    sget v2, Lcom/android/launcher3/ba$d;->isMainColorDark:I

    invoke-static {v1, v2}, Lcom/android/launcher3/util/ac;->i(Landroid/content/Context;I)Z

    move-result v1

    .line 195
    iget-object v2, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v2}, Lcom/android/launcher3/Launcher;->gX()Lcom/android/launcher3/util/aa;

    move-result-object v2

    const/4 v3, 0x2

    if-eqz v1, :cond_1

    const/4 v0, 0x2

    :cond_1
    invoke-virtual {v2, v3, v0}, Lcom/android/launcher3/util/aa;->X(II)V

    if-eqz p1, :cond_2

    .line 199
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apk:Landroid/animation/ObjectAnimator;

    new-instance v0, Ldef/gn;

    invoke-direct {v0}, Ldef/gn;-><init>()V

    iget v1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apg:I

    int-to-float v1, v1

    .line 200
    invoke-virtual {v0, v1}, Ldef/gn;->M(F)Ldef/gn;

    move-result-object v0

    invoke-virtual {v0}, Ldef/gn;->oC()[Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    .line 199
    invoke-virtual {p1, v0}, Landroid/animation/ObjectAnimator;->setValues([Landroid/animation/PropertyValuesHolder;)V

    .line 201
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apk:Landroid/animation/ObjectAnimator;

    new-instance v0, Lcom/android/launcher3/widget/WidgetsBottomSheet$1;

    invoke-direct {v0, p0}, Lcom/android/launcher3/widget/WidgetsBottomSheet$1;-><init>(Lcom/android/launcher3/widget/WidgetsBottomSheet;)V

    invoke-virtual {p1, v0}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 207
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apk:Landroid/animation/ObjectAnimator;

    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->Pv:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, v0}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 208
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apk:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    goto :goto_0

    .line 210
    :cond_2
    iget p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apg:I

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->setTranslationY(F)V

    :goto_0
    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method static synthetic b(Lcom/android/launcher3/widget/WidgetsBottomSheet;)V
    .locals 0

    .line 60
    invoke-direct {p0}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->tA()V

    return-void
.end method

.method private e(Landroid/view/ViewGroup;)V
    .locals 3

    .line 163
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$m;->widget_list_divider:I

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    return-void
.end method

.method private f(Landroid/view/ViewGroup;)Lcom/android/launcher3/widget/WidgetCell;
    .locals 3

    .line 167
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$m;->widget_cell:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/widget/WidgetCell;

    .line 170
    invoke-virtual {v0, p0}, Lcom/android/launcher3/widget/WidgetCell;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 171
    invoke-virtual {v0, p0}, Lcom/android/launcher3/widget/WidgetCell;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 172
    invoke-virtual {v0, v2}, Lcom/android/launcher3/widget/WidgetCell;->setAnimatePreview(Z)V

    .line 174
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method public static k(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/widget/WidgetsBottomSheet;
    .locals 1

    const/4 v0, 0x4

    .line 260
    invoke-static {p0, v0}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->a(Lcom/android/launcher3/Launcher;I)Lcom/android/launcher3/AbstractFloatingView;

    move-result-object p0

    check-cast p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;

    return-object p0
.end method

.method private tA()V
    .locals 3

    const/4 v0, 0x0

    .line 239
    iput-boolean v0, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->pa:Z

    .line 240
    iget-object v1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v1

    iget-object v2, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apl:Landroid/view/View;

    invoke-virtual {v1, v2}, Lcom/android/launcher3/dragndrop/DragLayer;->removeView(Landroid/view/View;)V

    .line 241
    iget-object v1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/android/launcher3/dragndrop/DragLayer;->removeView(Landroid/view/View;)V

    .line 242
    iget-object v1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->gX()Lcom/android/launcher3/util/aa;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2, v0}, Lcom/android/launcher3/util/aa;->X(II)V

    return-void
.end method


# virtual methods
.method protected J(I)Z
    .locals 0

    and-int/lit8 p1, p1, 0x4

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method protected M(Z)V
    .locals 2

    .line 216
    iget-boolean v0, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->pa:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apk:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    if-eqz p1, :cond_2

    .line 220
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apk:Landroid/animation/ObjectAnimator;

    new-instance v0, Ldef/gn;

    invoke-direct {v0}, Ldef/gn;-><init>()V

    iget v1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->aph:I

    int-to-float v1, v1

    .line 221
    invoke-virtual {v0, v1}, Ldef/gn;->M(F)Ldef/gn;

    move-result-object v0

    invoke-virtual {v0}, Ldef/gn;->oC()[Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    .line 220
    invoke-virtual {p1, v0}, Landroid/animation/ObjectAnimator;->setValues([Landroid/animation/PropertyValuesHolder;)V

    .line 222
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apk:Landroid/animation/ObjectAnimator;

    new-instance v0, Lcom/android/launcher3/widget/WidgetsBottomSheet$2;

    invoke-direct {v0, p0}, Lcom/android/launcher3/widget/WidgetsBottomSheet$2;-><init>(Lcom/android/launcher3/widget/WidgetsBottomSheet;)V

    invoke-virtual {p1, v0}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 229
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apk:Landroid/animation/ObjectAnimator;

    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->aga:Lcom/android/launcher3/touch/SwipeDetector;

    invoke-virtual {v0}, Lcom/android/launcher3/touch/SwipeDetector;->sx()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->Pv:Landroid/view/animation/Interpolator;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->Pw:Lcom/android/launcher3/touch/SwipeDetector$c;

    :goto_0
    invoke-virtual {p1, v0}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 231
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apk:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    goto :goto_1

    .line 233
    :cond_2
    iget p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->aph:I

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->setTranslationY(F)V

    .line 234
    invoke-direct {p0}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->tA()V

    :goto_1
    return-void

    :cond_3
    :goto_2
    return-void
.end method

.method public a(Lcom/android/launcher3/m$a;Lcom/android/launcher3/dragndrop/d;)V
    .locals 0

    const/4 p1, 0x1

    .line 333
    invoke-virtual {p0, p1}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->close(Z)V

    return-void
.end method

.method public aD(Z)V
    .locals 0

    return-void
.end method

.method public b(FZ)V
    .locals 3

    const/4 v0, 0x1

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    cmpl-float p2, p1, p2

    if-gtz p2, :cond_1

    .line 300
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->getTranslationY()F

    move-result p2

    iget v1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->api:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    cmpl-float p2, p2, v1

    if-lez p2, :cond_2

    .line 301
    :cond_1
    iget-object p2, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->Pw:Lcom/android/launcher3/touch/SwipeDetector$c;

    invoke-virtual {p2, p1}, Lcom/android/launcher3/touch/SwipeDetector$c;->Y(F)V

    .line 302
    iget-object p2, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apk:Landroid/animation/ObjectAnimator;

    iget v1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->aph:I

    int-to-float v1, v1

    .line 303
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->getTranslationY()F

    move-result v2

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->api:F

    div-float/2addr v1, v2

    .line 302
    invoke-static {p1, v1}, Lcom/android/launcher3/touch/SwipeDetector;->p(FF)J

    move-result-wide v1

    invoke-virtual {p2, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 304
    invoke-virtual {p0, v0}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->close(Z)V

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    .line 306
    iput-boolean p2, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->pa:Z

    .line 307
    iget-object p2, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apk:Landroid/animation/ObjectAnimator;

    .line 308
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->getTranslationY()F

    move-result v1

    iget v2, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apg:I

    int-to-float v2, v2

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->api:F

    div-float/2addr v1, v2

    .line 307
    invoke-static {p1, v1}, Lcom/android/launcher3/touch/SwipeDetector;->p(FF)J

    move-result-wide v1

    invoke-virtual {p2, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 309
    invoke-direct {p0, v0}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->aW(Z)V

    :goto_0
    return-void
.end method

.method public d(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 315
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->aga:Lcom/android/launcher3/touch/SwipeDetector;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/touch/SwipeDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public e(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 320
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->aga:Lcom/android/launcher3/touch/SwipeDetector;

    invoke-virtual {v0}, Lcom/android/launcher3/touch/SwipeDetector;->sx()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 322
    :goto_0
    iget-object v2, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->aga:Lcom/android/launcher3/touch/SwipeDetector;

    invoke-virtual {v2, v0, v1}, Lcom/android/launcher3/touch/SwipeDetector;->d(IZ)V

    .line 324
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->aga:Lcom/android/launcher3/touch/SwipeDetector;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/touch/SwipeDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 325
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->aga:Lcom/android/launcher3/touch/SwipeDetector;

    invoke-virtual {p1}, Lcom/android/launcher3/touch/SwipeDetector;->sw()Z

    move-result p1

    return p1
.end method

.method protected gE()V
    .locals 9

    .line 128
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->pD:Lcom/android/launcher3/Launcher;

    new-instance v1, Lcom/android/launcher3/util/u;

    iget-object v2, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apj:Lcom/android/launcher3/aa;

    .line 129
    invoke-virtual {v2}, Lcom/android/launcher3/aa;->iQ()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apj:Lcom/android/launcher3/aa;

    iget-object v3, v3, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    invoke-direct {v1, v2, v3}, Lcom/android/launcher3/util/u;-><init>(Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 128
    invoke-virtual {v0, v1}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/util/u;)Ljava/util/List;

    move-result-object v0

    .line 131
    sget v1, Lcom/android/launcher3/ba$j;->widgets:I

    invoke-virtual {p0, v1}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 132
    sget v2, Lcom/android/launcher3/ba$j;->widgets_cell_list:I

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    .line 134
    invoke-virtual {v2}, Landroid/view/ViewGroup;->removeAllViews()V

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 136
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, 0x1

    if-ge v4, v5, :cond_1

    .line 137
    invoke-direct {p0, v2}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->f(Landroid/view/ViewGroup;)Lcom/android/launcher3/widget/WidgetCell;

    move-result-object v5

    .line 138
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/launcher3/model/p;

    iget-object v8, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v8}, Lcom/android/launcher3/ad;->T(Landroid/content/Context;)Lcom/android/launcher3/ad;

    move-result-object v8

    .line 139
    invoke-virtual {v8}, Lcom/android/launcher3/ad;->kz()Lcom/android/launcher3/bh;

    move-result-object v8

    .line 138
    invoke-virtual {v5, v7, v8}, Lcom/android/launcher3/widget/WidgetCell;->a(Lcom/android/launcher3/model/p;Lcom/android/launcher3/bh;)V

    .line 140
    invoke-virtual {v5}, Lcom/android/launcher3/widget/WidgetCell;->pF()V

    .line 141
    invoke-virtual {v5, v3}, Lcom/android/launcher3/widget/WidgetCell;->setVisibility(I)V

    .line 142
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v6

    if-ge v4, v5, :cond_0

    .line 143
    invoke-direct {p0, v2}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->e(Landroid/view/ViewGroup;)V

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 147
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, v6, :cond_2

    .line 150
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 151
    iput v6, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    goto :goto_1

    .line 154
    :cond_2
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v4, Lcom/android/launcher3/ba$m;->widget_list_divider:I

    invoke-virtual {v0, v4, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 156
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    const/high16 v4, 0x41800000    # 16.0f

    .line 157
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    .line 156
    invoke-static {v4, v5}, Lcom/android/launcher3/bf;->a(FLandroid/util/DisplayMetrics;)I

    move-result v4

    iput v4, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 158
    invoke-virtual {v2, v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    :goto_1
    return-void
.end method

.method public getLogContainerType()I
    .locals 1

    const/4 v0, 0x5

    return v0
.end method

.method public hk()V
    .locals 0

    return-void
.end method

.method public j(FF)Z
    .locals 1

    .line 282
    iget p2, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apg:I

    int-to-float p2, p2

    iget v0, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->aph:I

    int-to-float v0, v0

    invoke-static {p1, p2, v0}, Lcom/android/launcher3/bf;->b(FFF)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->setTranslationY(F)V

    const/4 p1, 0x1

    return p1
.end method

.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 180
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->js()Lcom/android/launcher3/widget/WidgetsContainerView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/widget/WidgetsContainerView;->tB()V

    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    .line 185
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jC()Lcom/android/launcher3/dragndrop/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/launcher3/dragndrop/b;->a(Lcom/android/launcher3/dragndrop/b$a;)V

    .line 186
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->js()Lcom/android/launcher3/widget/WidgetsContainerView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/launcher3/widget/WidgetsContainerView;->U(Landroid/view/View;)Z

    move-result p1

    return p1
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 104
    invoke-super {p0, p1, p2}, Lcom/android/launcher3/AbstractFloatingView;->onMeasure(II)V

    const/4 p1, 0x0

    .line 105
    iput p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apg:I

    .line 106
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->getMeasuredHeight()I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->aph:I

    .line 107
    iget p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->aph:I

    iget p2, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apg:I

    sub-int/2addr p1, p2

    int-to-float p1, p1

    iput p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->api:F

    return-void
.end method

.method public setInsets(Landroid/graphics/Rect;)V
    .locals 4

    .line 266
    iget v0, p1, Landroid/graphics/Rect;->left:I

    iget-object v1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->wg:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    sub-int/2addr v0, v1

    .line 267
    iget v1, p1, Landroid/graphics/Rect;->right:I

    iget-object v2, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->wg:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->right:I

    sub-int/2addr v1, v2

    .line 268
    iget v2, p1, Landroid/graphics/Rect;->bottom:I

    iget-object v3, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->wg:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v2, v3

    .line 269
    iget-object v3, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->wg:Landroid/graphics/Rect;

    invoke-virtual {v3, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 270
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->getPaddingLeft()I

    move-result p1

    add-int/2addr p1, v0

    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->getPaddingTop()I

    move-result v0

    .line 271
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->getPaddingRight()I

    move-result v3

    add-int/2addr v3, v1

    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->getPaddingBottom()I

    move-result v1

    add-int/2addr v1, v2

    .line 270
    invoke-virtual {p0, p1, v0, v3, v1}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->setPadding(IIII)V

    return-void
.end method

.method public setTranslationY(F)V
    .locals 2

    .line 289
    invoke-super {p0, p1}, Lcom/android/launcher3/AbstractFloatingView;->setTranslationY(F)V

    .line 290
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apl:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 291
    :cond_0
    iget v0, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->aph:I

    int-to-float v0, v0

    sub-float/2addr v0, p1

    iget p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->api:F

    div-float/2addr v0, p1

    const/4 p1, 0x0

    cmpg-float p1, v0, p1

    if-gtz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 293
    :goto_0
    iget-object v1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apl:Landroid/view/View;

    instance-of v1, v1, Lcom/android/launcher3/graphics/GradientView;

    if-eqz v1, :cond_2

    .line 294
    iget-object v1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apl:Landroid/view/View;

    check-cast v1, Lcom/android/launcher3/graphics/GradientView;

    invoke-virtual {v1, v0, p1}, Lcom/android/launcher3/graphics/GradientView;->setProgress(FZ)V

    :cond_2
    return-void
.end method

.method public w(Lcom/android/launcher3/aa;)V
    .locals 6

    .line 111
    iput-object p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apj:Lcom/android/launcher3/aa;

    .line 112
    sget p1, Lcom/android/launcher3/ba$j;->title:I

    invoke-virtual {p0, p1}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$q;->widgets_bottom_sheet_title:I

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apj:Lcom/android/launcher3/aa;

    iget-object v4, v4, Lcom/android/launcher3/aa;->title:Ljava/lang/CharSequence;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 115
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->gE()V

    .line 117
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object p1

    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apl:Landroid/view/View;

    invoke-virtual {p1, v0}, Lcom/android/launcher3/dragndrop/DragLayer;->addView(Landroid/view/View;)V

    .line 118
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->apl:Landroid/view/View;

    invoke-virtual {p1, v5}, Landroid/view/View;->setVisibility(I)V

    .line 119
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/launcher3/dragndrop/DragLayer;->addView(Landroid/view/View;)V

    .line 120
    invoke-virtual {p0, v5, v5}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->measure(II)V

    .line 121
    iget p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->aph:I

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->setTranslationY(F)V

    .line 122
    iput-boolean v5, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet;->pa:Z

    .line 123
    invoke-direct {p0, v2}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->aW(Z)V

    return-void
.end method

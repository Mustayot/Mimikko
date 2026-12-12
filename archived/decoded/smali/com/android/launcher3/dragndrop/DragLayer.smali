.class public Lcom/android/launcher3/dragndrop/DragLayer;
.super Lcom/android/launcher3/InsettableFrameLayout;
.source "DragLayer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/dragndrop/DragLayer$a;,
        Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;
    }
.end annotation


# static fields
.field public static final Vc:I = 0x0

.field public static final Vd:I = 0x2


# instance fields
.field private Ac:Lcom/android/launcher3/allapps/d;

.field private final Ve:[I

.field private Vf:Lcom/android/launcher3/AppWidgetResizeFrame;

.field private Vg:Landroid/animation/ValueAnimator;

.field private final Vh:Landroid/animation/TimeInterpolator;

.field Vi:Lcom/android/launcher3/dragndrop/DragView;

.field Vj:I

.field private Vk:Z

.field private final Vl:Landroid/graphics/Rect;

.field private final Vm:Landroid/graphics/Rect;

.field private Vn:Lcom/android/launcher3/dragndrop/DragLayer$a;

.field private Vo:I

.field private Vp:I

.field private final Vq:Landroid/graphics/Rect;

.field private final Vr:Ldef/ha;

.field private Vs:Lcom/android/launcher3/ay;

.field private Vt:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;

.field private Vu:Lcom/android/launcher3/util/ae;

.field mAnchorView:Landroid/view/View;

.field private final mIsRtl:Z

.field private pD:Lcom/android/launcher3/Launcher;

.field private sz:F

.field zS:Lcom/android/launcher3/dragndrop/b;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 123
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/InsettableFrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x2

    .line 74
    new-array p1, p1, [I

    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Ve:[I

    const/4 p1, 0x0

    .line 85
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vg:Landroid/animation/ValueAnimator;

    .line 86
    new-instance p2, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v0, 0x3fc00000    # 1.5f

    invoke-direct {p2, v0}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    iput-object p2, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vh:Landroid/animation/TimeInterpolator;

    .line 87
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vi:Lcom/android/launcher3/dragndrop/DragView;

    const/4 p2, 0x0

    .line 88
    iput p2, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vj:I

    .line 89
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->mAnchorView:Landroid/view/View;

    .line 91
    iput-boolean p2, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vk:Z

    .line 92
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vl:Landroid/graphics/Rect;

    .line 93
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vm:Landroid/graphics/Rect;

    const/4 v0, -0x1

    .line 98
    iput v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vp:I

    const/4 v0, 0x0

    .line 101
    iput v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->sz:F

    .line 104
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vq:Landroid/graphics/Rect;

    .line 108
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vs:Lcom/android/launcher3/ay;

    .line 126
    invoke-virtual {p0, p2}, Lcom/android/launcher3/dragndrop/DragLayer;->setMotionEventSplittingEnabled(Z)V

    const/4 p1, 0x1

    .line 127
    invoke-virtual {p0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->setChildrenDrawingOrderEnabled(Z)V

    .line 129
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/DragLayer;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-static {p1}, Lcom/android/launcher3/bf;->b(Landroid/content/res/Resources;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->mIsRtl:Z

    .line 130
    new-instance p1, Ldef/ha;

    invoke-direct {p1, p0}, Ldef/ha;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vr:Ldef/ha;

    return-void
.end method

.method private a(Landroid/view/MotionEvent;Z)Z
    .locals 4

    .line 184
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v0}, Lcom/android/launcher3/AbstractFloatingView;->b(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/AbstractFloatingView;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    if-eqz p2, :cond_4

    .line 186
    invoke-virtual {v0}, Lcom/android/launcher3/AbstractFloatingView;->getActiveTextView()Lcom/android/launcher3/ExtendedEditText;

    move-result-object p2

    const/4 v2, 0x1

    if-eqz p2, :cond_0

    .line 188
    invoke-virtual {p0, p2, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 189
    invoke-virtual {p2}, Lcom/android/launcher3/ExtendedEditText;->iu()V

    return v2

    .line 192
    :cond_0
    invoke-virtual {p0, v0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p2

    if-nez p2, :cond_4

    .line 193
    invoke-direct {p0}, Lcom/android/launcher3/dragndrop/DragLayer;->nK()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 195
    invoke-direct {p0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->r(Landroid/view/MotionEvent;)Z

    move-result p1

    if-nez p1, :cond_4

    return v2

    .line 199
    :cond_1
    iget-object p2, p0, Lcom/android/launcher3/dragndrop/DragLayer;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p2}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object p2

    .line 200
    invoke-virtual {v0}, Lcom/android/launcher3/AbstractFloatingView;->getLogContainerType()I

    move-result v3

    invoke-static {v3}, Ldef/hd;->bp(I)Ldef/hl$f;

    move-result-object v3

    .line 199
    invoke-virtual {p2, v3}, Ldef/he;->c(Ldef/hl$f;)V

    .line 201
    invoke-virtual {v0, v2}, Lcom/android/launcher3/AbstractFloatingView;->close(Z)V

    .line 205
    invoke-virtual {v0}, Lcom/android/launcher3/AbstractFloatingView;->getExtendedTouchView()Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 206
    invoke-virtual {p0, p2, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    if-nez p1, :cond_3

    :cond_2
    const/4 v1, 0x1

    :cond_3
    return v1

    :cond_4
    return v1
.end method

.method private a(Lcom/android/launcher3/folder/Folder;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 171
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method private aH(Z)V
    .locals 2

    if-eqz p1, :cond_0

    .line 328
    sget p1, Lcom/android/launcher3/ba$q;->folder_tap_to_rename:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/android/launcher3/ba$q;->folder_tap_to_close:I

    :goto_0
    const/16 v0, 0x8

    .line 330
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/DragLayer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 329
    invoke-static {p0, v0, p1}, Lcom/android/launcher3/bf;->a(Landroid/view/View;ILjava/lang/String;)V

    return-void
.end method

.method private nK()Z
    .locals 1

    .line 334
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->getAccessibilityDelegate()Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 335
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->getAccessibilityDelegate()Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->nK()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private pw()V
    .locals 3

    const/4 v0, -0x1

    .line 851
    iput v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vo:I

    .line 852
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/DragLayer;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 854
    invoke-virtual {p0, v1}, Lcom/android/launcher3/dragndrop/DragLayer;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v2, v2, Lcom/android/launcher3/dragndrop/DragView;

    if-eqz v2, :cond_0

    .line 855
    iput v1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vo:I

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 858
    :cond_1
    iput v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vp:I

    return-void
.end method

.method private r(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jw()Lcom/android/launcher3/DropTargetBar;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method


# virtual methods
.method public a(Landroid/view/View;Landroid/graphics/Rect;)F
    .locals 6

    .line 409
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Ve:[I

    const/4 v1, 0x0

    aput v1, v0, v1

    .line 410
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Ve:[I

    const/4 v2, 0x1

    aput v1, v0, v2

    .line 411
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Ve:[I

    invoke-virtual {p0, p1, v0}, Lcom/android/launcher3/dragndrop/DragLayer;->b(Landroid/view/View;[I)F

    move-result v0

    .line 413
    iget-object v3, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Ve:[I

    aget v3, v3, v1

    iget-object v4, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Ve:[I

    aget v4, v4, v2

    iget-object v5, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Ve:[I

    aget v1, v5, v1

    int-to-float v1, v1

    .line 414
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float v5, v5, v0

    add-float/2addr v1, v5

    float-to-int v1, v1

    iget-object v5, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Ve:[I

    aget v2, v5, v2

    int-to-float v2, v2

    .line 415
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    int-to-float p1, p1

    mul-float p1, p1, v0

    add-float/2addr v2, p1

    float-to-int p1, v2

    .line 413
    invoke-virtual {p2, v3, v4, v1, p1}, Landroid/graphics/Rect;->set(IIII)V

    return v0
.end method

.method public a(Landroid/view/View;[I)F
    .locals 2

    const/4 v0, 0x0

    .line 420
    aput v0, p2, v0

    const/4 v1, 0x1

    .line 421
    aput v0, p2, v1

    .line 422
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/dragndrop/DragLayer;->b(Landroid/view/View;[I)F

    move-result p1

    return p1
.end method

.method public a(Landroid/view/View;[IZ)F
    .locals 0

    .line 443
    invoke-static {p1, p0, p2, p3}, Lcom/android/launcher3/bf;->a(Landroid/view/View;Landroid/view/View;[IZ)F

    move-result p1

    return p1
.end method

.method public synthetic a(Landroid/util/AttributeSet;)Lcom/android/launcher3/InsettableFrameLayout$LayoutParams;
    .locals 0

    .line 69
    invoke-virtual {p0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->c(Landroid/util/AttributeSet;)Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method protected synthetic a(Landroid/view/ViewGroup$LayoutParams;)Lcom/android/launcher3/InsettableFrameLayout$LayoutParams;
    .locals 0

    .line 69
    invoke-virtual {p0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->b(Landroid/view/ViewGroup$LayoutParams;)Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public a(Lcom/android/launcher3/LauncherAppWidgetHostView;Lcom/android/launcher3/CellLayout;)V
    .locals 3

    .line 580
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/DragLayer;->pu()V

    .line 582
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$m;->app_widget_resize_frame:I

    const/4 v2, 0x0

    .line 583
    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/AppWidgetResizeFrame;

    iput-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vf:Lcom/android/launcher3/AppWidgetResizeFrame;

    .line 584
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vf:Lcom/android/launcher3/AppWidgetResizeFrame;

    invoke-virtual {v0, p1, p2, p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->setupForWidget(Lcom/android/launcher3/LauncherAppWidgetHostView;Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/dragndrop/DragLayer;)V

    .line 585
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vf:Lcom/android/launcher3/AppWidgetResizeFrame;

    invoke-virtual {p1}, Lcom/android/launcher3/AppWidgetResizeFrame;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->VK:Z

    .line 587
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vf:Lcom/android/launcher3/AppWidgetResizeFrame;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->addView(Landroid/view/View;)V

    .line 588
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vf:Lcom/android/launcher3/AppWidgetResizeFrame;

    invoke-virtual {p1, v2}, Lcom/android/launcher3/AppWidgetResizeFrame;->P(Z)V

    return-void
.end method

.method public a(Lcom/android/launcher3/dragndrop/DragView;IIIIFFFFFLjava/lang/Runnable;IILandroid/view/View;)V
    .locals 15

    move/from16 v0, p2

    move/from16 v1, p3

    move/from16 v2, p4

    move/from16 v3, p5

    .line 679
    new-instance v4, Landroid/graphics/Rect;

    .line 680
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/dragndrop/DragView;->getMeasuredWidth()I

    move-result v5

    add-int/2addr v5, v0

    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/dragndrop/DragView;->getMeasuredHeight()I

    move-result v6

    add-int/2addr v6, v1

    invoke-direct {v4, v0, v1, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 681
    new-instance v5, Landroid/graphics/Rect;

    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/dragndrop/DragView;->getMeasuredWidth()I

    move-result v0

    add-int/2addr v0, v2

    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/dragndrop/DragView;->getMeasuredHeight()I

    move-result v1

    add-int/2addr v1, v3

    invoke-direct {v5, v2, v3, v0, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v0, p0

    move-object/from16 v1, p1

    move-object v2, v4

    move-object v3, v5

    move/from16 v4, p6

    move/from16 v5, p7

    move/from16 v6, p8

    move/from16 v7, p9

    move/from16 v8, p10

    move/from16 v9, p13

    move-object/from16 v12, p11

    move/from16 v13, p12

    move-object/from16 v14, p14

    .line 682
    invoke-virtual/range {v0 .. v14}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Lcom/android/launcher3/dragndrop/DragView;Landroid/graphics/Rect;Landroid/graphics/Rect;FFFFFILandroid/view/animation/Interpolator;Landroid/view/animation/Interpolator;Ljava/lang/Runnable;ILandroid/view/View;)V

    return-void
.end method

.method public a(Lcom/android/launcher3/dragndrop/DragView;Landroid/animation/ValueAnimator$AnimatorUpdateListener;ILandroid/animation/TimeInterpolator;Ljava/lang/Runnable;ILandroid/view/View;)V
    .locals 1

    .line 782
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vg:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vg:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 785
    :cond_0
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vi:Lcom/android/launcher3/dragndrop/DragView;

    .line 786
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vi:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {p1}, Lcom/android/launcher3/dragndrop/DragView;->bh()V

    .line 787
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vi:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {p1}, Lcom/android/launcher3/dragndrop/DragView;->requestLayout()V

    if-eqz p7, :cond_1

    .line 791
    invoke-virtual {p7}, Landroid/view/View;->getScrollX()I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vj:I

    .line 793
    :cond_1
    iput-object p7, p0, Lcom/android/launcher3/dragndrop/DragLayer;->mAnchorView:Landroid/view/View;

    .line 796
    new-instance p1, Landroid/animation/ValueAnimator;

    invoke-direct {p1}, Landroid/animation/ValueAnimator;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vg:Landroid/animation/ValueAnimator;

    .line 797
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vg:Landroid/animation/ValueAnimator;

    invoke-virtual {p1, p4}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 798
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vg:Landroid/animation/ValueAnimator;

    int-to-long p3, p3

    invoke-virtual {p1, p3, p4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 799
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vg:Landroid/animation/ValueAnimator;

    const/4 p3, 0x2

    new-array p3, p3, [F

    fill-array-data p3, :array_0

    invoke-virtual {p1, p3}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    .line 800
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vg:Landroid/animation/ValueAnimator;

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 801
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vg:Landroid/animation/ValueAnimator;

    new-instance p2, Lcom/android/launcher3/dragndrop/DragLayer$3;

    invoke-direct {p2, p0, p5, p6}, Lcom/android/launcher3/dragndrop/DragLayer$3;-><init>(Lcom/android/launcher3/dragndrop/DragLayer;Ljava/lang/Runnable;I)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 815
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vg:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public a(Lcom/android/launcher3/dragndrop/DragView;Landroid/graphics/Rect;Landroid/graphics/Rect;FFFFFILandroid/view/animation/Interpolator;Landroid/view/animation/Interpolator;Ljava/lang/Runnable;ILandroid/view/View;)V
    .locals 18

    move-object/from16 v14, p0

    move-object/from16 v12, p2

    move-object/from16 v13, p3

    .line 715
    iget v0, v13, Landroid/graphics/Rect;->left:I

    iget v1, v12, Landroid/graphics/Rect;->left:I

    sub-int/2addr v0, v1

    int-to-double v0, v0

    iget v2, v13, Landroid/graphics/Rect;->top:I

    iget v3, v12, Landroid/graphics/Rect;->top:I

    sub-int/2addr v2, v3

    int-to-double v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    double-to-float v0, v0

    .line 716
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/dragndrop/DragLayer;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 717
    sget v2, Lcom/android/launcher3/ba$k;->config_dropAnimMaxDist:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    int-to-float v2, v2

    if-gez p9, :cond_1

    .line 721
    sget v3, Lcom/android/launcher3/ba$k;->config_dropAnimMaxDuration:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    cmpg-float v4, v0, v2

    if-gez v4, :cond_0

    int-to-float v3, v3

    .line 723
    iget-object v4, v14, Lcom/android/launcher3/dragndrop/DragLayer;->Vh:Landroid/animation/TimeInterpolator;

    div-float/2addr v0, v2

    invoke-interface {v4, v0}, Landroid/animation/TimeInterpolator;->getInterpolation(F)F

    move-result v0

    mul-float v3, v3, v0

    float-to-int v3, v3

    .line 725
    :cond_0
    sget v0, Lcom/android/launcher3/ba$k;->config_dropAnimMinDuration:I

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    move v15, v0

    goto :goto_0

    :cond_1
    move/from16 v15, p9

    :goto_0
    const/4 v0, 0x0

    if-eqz p11, :cond_3

    if-nez p10, :cond_2

    goto :goto_2

    :cond_2
    :goto_1
    move-object/from16 v16, v0

    goto :goto_3

    .line 731
    :cond_3
    :goto_2
    iget-object v0, v14, Lcom/android/launcher3/dragndrop/DragLayer;->Vh:Landroid/animation/TimeInterpolator;

    goto :goto_1

    .line 735
    :goto_3
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/dragndrop/DragView;->getAlpha()F

    move-result v11

    .line 736
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/dragndrop/DragView;->getScaleX()F

    move-result v6

    .line 737
    new-instance v17, Lcom/android/launcher3/dragndrop/DragLayer$2;

    move-object/from16 v0, v17

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p11

    move-object/from16 v4, p10

    move/from16 v5, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p4

    move-object/from16 v12, p2

    move-object/from16 v13, p3

    invoke-direct/range {v0 .. v13}, Lcom/android/launcher3/dragndrop/DragLayer$2;-><init>(Lcom/android/launcher3/dragndrop/DragLayer;Lcom/android/launcher3/dragndrop/DragView;Landroid/view/animation/Interpolator;Landroid/view/animation/Interpolator;FFFFFFFLandroid/graphics/Rect;Landroid/graphics/Rect;)V

    move-object/from16 p2, p0

    move-object/from16 p3, p1

    move-object/from16 p4, v17

    move/from16 p5, v15

    move-object/from16 p6, v16

    move-object/from16 p7, p12

    move/from16 p8, p13

    move-object/from16 p9, p14

    .line 774
    invoke-virtual/range {p2 .. p9}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Lcom/android/launcher3/dragndrop/DragView;Landroid/animation/ValueAnimator$AnimatorUpdateListener;ILandroid/animation/TimeInterpolator;Ljava/lang/Runnable;ILandroid/view/View;)V

    return-void
.end method

.method public a(Lcom/android/launcher3/dragndrop/DragView;Landroid/view/View;ILjava/lang/Runnable;Landroid/view/View;)V
    .locals 16

    move-object/from16 v15, p0

    move-object/from16 v0, p2

    .line 610
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/ShortcutAndWidgetContainer;

    .line 611
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/CellLayout$LayoutParams;

    .line 612
    invoke-virtual {v1, v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->A(Landroid/view/View;)V

    .line 614
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    move-object/from16 v3, p1

    .line 615
    invoke-virtual {v15, v3, v1}, Lcom/android/launcher3/dragndrop/DragLayer;->b(Landroid/view/View;Landroid/graphics/Rect;)V

    const/4 v4, 0x2

    .line 617
    new-array v5, v4, [I

    .line 618
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getScaleX()F

    move-result v6

    .line 619
    iget v7, v2, Lcom/android/launcher3/CellLayout$LayoutParams;->x:I

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v8

    int-to-float v8, v8

    const/high16 v9, 0x3f800000    # 1.0f

    sub-float v10, v9, v6

    mul-float v8, v8, v10

    const/high16 v11, 0x40000000    # 2.0f

    div-float/2addr v8, v11

    float-to-int v8, v8

    add-int/2addr v7, v8

    const/4 v8, 0x0

    aput v7, v5, v8

    .line 620
    iget v2, v2, Lcom/android/launcher3/CellLayout$LayoutParams;->y:I

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v7

    int-to-float v7, v7

    mul-float v7, v7, v10

    div-float/2addr v7, v11

    float-to-int v7, v7

    add-int/2addr v2, v7

    const/4 v7, 0x1

    aput v2, v5, v7

    .line 624
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-virtual {v15, v2, v5}, Lcom/android/launcher3/dragndrop/DragLayer;->b(Landroid/view/View;[I)F

    move-result v2

    mul-float v2, v2, v6

    .line 628
    aget v6, v5, v8

    .line 629
    aget v5, v5, v7

    .line 631
    instance-of v7, v0, Landroid/widget/TextView;

    if-eqz v7, :cond_1

    .line 632
    move-object v7, v0

    check-cast v7, Landroid/widget/TextView;

    .line 635
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/dragndrop/DragView;->getIntrinsicIconScaleFactor()F

    move-result v8

    div-float v8, v2, v8

    .line 640
    invoke-virtual {v7}, Landroid/widget/TextView;->getPaddingTop()I

    move-result v7

    int-to-float v7, v7

    mul-float v7, v7, v8

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    add-int/2addr v5, v7

    int-to-float v5, v5

    .line 641
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/dragndrop/DragView;->getMeasuredHeight()I

    move-result v7

    int-to-float v7, v7

    sub-float/2addr v9, v8

    mul-float v7, v7, v9

    div-float/2addr v7, v11

    sub-float/2addr v5, v7

    float-to-int v5, v5

    .line 642
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/dragndrop/DragView;->getDragVisualizeOffset()Landroid/graphics/Point;

    move-result-object v7

    if-eqz v7, :cond_0

    .line 643
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/dragndrop/DragView;->getDragVisualizeOffset()Landroid/graphics/Point;

    move-result-object v7

    iget v7, v7, Landroid/graphics/Point;->y:I

    int-to-float v7, v7

    mul-float v7, v7, v8

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    sub-int/2addr v5, v7

    .line 646
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/dragndrop/DragView;->getMeasuredWidth()I

    move-result v7

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v9

    int-to-float v9, v9

    mul-float v2, v2, v9

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    sub-int/2addr v7, v2

    div-int/2addr v7, v4

    sub-int/2addr v6, v7

    move v4, v6

    move v10, v8

    goto :goto_1

    .line 647
    :cond_1
    instance-of v7, v0, Lcom/android/launcher3/folder/FolderIcon;

    if-eqz v7, :cond_2

    .line 649
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getPaddingTop()I

    move-result v7

    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/dragndrop/DragView;->getDragRegionTop()I

    move-result v8

    sub-int/2addr v7, v8

    int-to-float v7, v7

    mul-float v7, v7, v2

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    add-int/2addr v5, v7

    int-to-float v5, v5

    .line 650
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/dragndrop/DragView;->getBlurSizeOutline()I

    move-result v7

    int-to-float v7, v7

    mul-float v7, v7, v2

    div-float/2addr v7, v11

    sub-float/2addr v5, v7

    float-to-int v5, v5

    int-to-float v5, v5

    sub-float/2addr v9, v2

    .line 651
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/dragndrop/DragView;->getMeasuredHeight()I

    move-result v7

    int-to-float v7, v7

    mul-float v9, v9, v7

    div-float/2addr v9, v11

    sub-float/2addr v5, v9

    float-to-int v5, v5

    .line 653
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/dragndrop/DragView;->getMeasuredWidth()I

    move-result v7

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v8

    int-to-float v8, v8

    mul-float v8, v8, v2

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    sub-int/2addr v7, v8

    div-int/2addr v7, v4

    sub-int/2addr v6, v7

    :goto_0
    move v10, v2

    move v4, v6

    goto :goto_1

    .line 655
    :cond_2
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/dragndrop/DragView;->getHeight()I

    move-result v7

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v8

    sub-int/2addr v7, v8

    int-to-float v7, v7

    mul-float v7, v7, v2

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    div-int/2addr v7, v4

    sub-int/2addr v5, v7

    .line 656
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/dragndrop/DragView;->getMeasuredWidth()I

    move-result v7

    .line 657
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v8

    sub-int/2addr v7, v8

    int-to-float v7, v7

    mul-float v7, v7, v2

    .line 656
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    div-int/2addr v7, v4

    sub-int/2addr v6, v7

    goto :goto_0

    .line 660
    :goto_1
    iget v2, v1, Landroid/graphics/Rect;->left:I

    .line 661
    iget v6, v1, Landroid/graphics/Rect;->top:I

    const/4 v1, 0x4

    .line 662
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 663
    new-instance v11, Lcom/android/launcher3/dragndrop/DragLayer$1;

    move-object/from16 v1, p4

    invoke-direct {v11, v15, v0, v1}, Lcom/android/launcher3/dragndrop/DragLayer$1;-><init>(Lcom/android/launcher3/dragndrop/DragLayer;Landroid/view/View;Ljava/lang/Runnable;)V

    const/high16 v7, 0x3f800000    # 1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v6

    move v6, v7

    move v7, v8

    move v8, v9

    move v9, v10

    move/from16 v13, p3

    move-object/from16 v14, p5

    .line 671
    invoke-virtual/range {v0 .. v14}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Lcom/android/launcher3/dragndrop/DragView;IIIIFFFFFLjava/lang/Runnable;IILandroid/view/View;)V

    return-void
.end method

.method public a(Lcom/android/launcher3/dragndrop/DragView;Landroid/view/View;Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 6

    const/4 v3, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    .line 605
    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Lcom/android/launcher3/dragndrop/DragView;Landroid/view/View;ILjava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method

.method public a(Lcom/android/launcher3/dragndrop/DragView;[IFFFILjava/lang/Runnable;I)V
    .locals 16

    .line 594
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    move-object/from16 v14, p0

    move-object/from16 v2, p1

    .line 595
    invoke-virtual {v14, v2, v0}, Lcom/android/launcher3/dragndrop/DragLayer;->b(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 596
    iget v3, v0, Landroid/graphics/Rect;->left:I

    .line 597
    iget v4, v0, Landroid/graphics/Rect;->top:I

    const/4 v0, 0x0

    .line 599
    aget v5, p2, v0

    const/4 v0, 0x1

    aget v6, p2, v0

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v15, 0x0

    move-object/from16 v1, p0

    move/from16 v7, p3

    move/from16 v10, p4

    move/from16 v11, p5

    move-object/from16 v12, p7

    move/from16 v13, p6

    move/from16 v14, p8

    invoke-virtual/range {v1 .. v15}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Lcom/android/launcher3/dragndrop/DragView;IIIIFFFFFLjava/lang/Runnable;IILandroid/view/View;)V

    return-void
.end method

.method public a(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 179
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vl:Landroid/graphics/Rect;

    invoke-virtual {p0, p1, v0}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/View;Landroid/graphics/Rect;)F

    .line 180
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vl:Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    float-to-int p2, p2

    invoke-virtual {p1, v0, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    return p1
.end method

.method public addChildrenForAccessibility(Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 360
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v0}, Lcom/android/launcher3/AbstractFloatingView;->b(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/AbstractFloatingView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 363
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 365
    invoke-direct {p0}, Lcom/android/launcher3/dragndrop/DragLayer;->nK()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 366
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jw()Lcom/android/launcher3/DropTargetBar;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 369
    :cond_0
    invoke-super {p0, p1}, Lcom/android/launcher3/InsettableFrameLayout;->addChildrenForAccessibility(Ljava/util/ArrayList;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public addFocusables(Ljava/util/ArrayList;II)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;II)V"
        }
    .end annotation

    .line 949
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v0}, Lcom/android/launcher3/AbstractFloatingView;->b(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/AbstractFloatingView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 951
    invoke-virtual {v0, p1, p2}, Landroid/view/View;->addFocusables(Ljava/util/ArrayList;I)V

    goto :goto_0

    .line 953
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lcom/android/launcher3/InsettableFrameLayout;->addFocusables(Ljava/util/ArrayList;II)V

    :goto_0
    return-void
.end method

.method public b(Landroid/view/View;[I)F
    .locals 1

    const/4 v0, 0x0

    .line 426
    invoke-virtual {p0, p1, p2, v0}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/View;[IZ)F

    move-result p1

    return p1
.end method

.method protected b(Landroid/view/ViewGroup$LayoutParams;)Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;
    .locals 1

    .line 501
    new-instance v0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;

    invoke-direct {v0, p1}, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public b(Landroid/view/View;Landroid/graphics/Rect;)V
    .locals 5

    const/4 v0, 0x2

    .line 455
    new-array v0, v0, [I

    .line 456
    invoke-virtual {p0, v0}, Lcom/android/launcher3/dragndrop/DragLayer;->getLocationInWindow([I)V

    const/4 v1, 0x0

    .line 457
    aget v2, v0, v1

    const/4 v3, 0x1

    .line 458
    aget v4, v0, v3

    .line 460
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 461
    aget v1, v0, v1

    .line 462
    aget v0, v0, v3

    sub-int/2addr v1, v2

    sub-int/2addr v0, v4

    .line 466
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    add-int/2addr v2, v1

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    add-int/2addr p1, v0

    invoke-virtual {p2, v1, v0, v2, p1}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method public bringChildToFront(Landroid/view/View;)V
    .locals 0

    .line 846
    invoke-super {p0, p1}, Lcom/android/launcher3/InsettableFrameLayout;->bringChildToFront(Landroid/view/View;)V

    .line 847
    invoke-direct {p0}, Lcom/android/launcher3/dragndrop/DragLayer;->pw()V

    return-void
.end method

.method public c(Landroid/util/AttributeSet;)Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;
    .locals 2

    .line 485
    new-instance v0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;

    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/DragLayer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object v0
.end method

.method public c(Landroid/view/View;[I)V
    .locals 0

    .line 451
    invoke-static {p1, p0, p2}, Lcom/android/launcher3/bf;->a(Landroid/view/View;Landroid/view/View;[I)V

    return-void
.end method

.method protected checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
    .locals 0

    .line 496
    instance-of p1, p1, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;

    return p1
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 896
    iget v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->sz:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 898
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->nf()V

    .line 922
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vr:Ldef/ha;

    invoke-virtual {v0, p1}, Ldef/ha;->draw(Landroid/graphics/Canvas;)V

    .line 923
    invoke-super {p0, p1}, Lcom/android/launcher3/InsettableFrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    .line 150
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/dragndrop/b;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-super {p0, p1}, Lcom/android/launcher3/InsettableFrameLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method public dispatchUnhandledMove(Landroid/view/View;I)Z
    .locals 3

    .line 472
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v0}, Lcom/android/launcher3/AbstractFloatingView;->b(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/AbstractFloatingView;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    .line 473
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/dragndrop/b;->dispatchUnhandledMove(Landroid/view/View;I)Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method protected synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .line 69
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/DragLayer;->pt()Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method protected synthetic generateDefaultLayoutParams()Landroid/widget/FrameLayout$LayoutParams;
    .locals 1

    .line 69
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/DragLayer;->pt()Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .locals 0

    .line 69
    invoke-virtual {p0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->c(Landroid/util/AttributeSet;)Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method protected synthetic generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .locals 0

    .line 69
    invoke-virtual {p0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->b(Landroid/view/ViewGroup$LayoutParams;)Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/FrameLayout$LayoutParams;
    .locals 0

    .line 69
    invoke-virtual {p0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->c(Landroid/util/AttributeSet;)Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public getAnimatedView()Landroid/view/View;
    .locals 1

    .line 830
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vi:Lcom/android/launcher3/dragndrop/DragView;

    return-object v0
.end method

.method public getBackgroundAlpha()F
    .locals 1

    .line 934
    iget v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->sz:F

    return v0
.end method

.method protected getChildDrawingOrder(II)I
    .locals 2

    .line 863
    iget v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vp:I

    if-eq v0, p1, :cond_0

    .line 868
    invoke-direct {p0}, Lcom/android/launcher3/dragndrop/DragLayer;->pw()V

    .line 872
    :cond_0
    iget v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vo:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    return p2

    :cond_1
    add-int/lit8 p1, p1, -0x1

    if-ne p2, p1, :cond_2

    .line 877
    iget p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vo:I

    return p1

    .line 878
    :cond_2
    iget p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vo:I

    if-ge p2, p1, :cond_3

    return p2

    :cond_3
    add-int/lit8 p2, p2, 0x1

    return p2
.end method

.method public getFocusIndicatorHelper()Ldef/ha;
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vr:Ldef/ha;

    return-object v0
.end method

.method protected synthetic iG()Lcom/android/launcher3/InsettableFrameLayout$LayoutParams;
    .locals 1

    .line 69
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/DragLayer;->pt()Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public onAccessibilityStateChanged(Z)V
    .locals 2

    .line 154
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 155
    :cond_0
    new-instance v1, Lcom/android/launcher3/ay;

    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->pD:Lcom/android/launcher3/Launcher;

    invoke-direct {v1, p1}, Lcom/android/launcher3/ay;-><init>(Lcom/android/launcher3/Launcher;)V

    :goto_0
    iput-object v1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vs:Lcom/android/launcher3/ay;

    goto :goto_1

    .line 158
    :cond_1
    iput-object v1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vs:Lcom/android/launcher3/ay;

    :goto_1
    return-void
.end method

.method public onChildViewAdded(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 835
    invoke-super {p0, p1, p2}, Lcom/android/launcher3/InsettableFrameLayout;->onChildViewAdded(Landroid/view/View;Landroid/view/View;)V

    .line 836
    invoke-direct {p0}, Lcom/android/launcher3/dragndrop/DragLayer;->pw()V

    return-void
.end method

.method public onChildViewRemoved(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 841
    invoke-direct {p0}, Lcom/android/launcher3/dragndrop/DragLayer;->pw()V

    return-void
.end method

.method public onHoverEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onInterceptHoverEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 287
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->pD:Lcom/android/launcher3/Launcher;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 290
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v0}, Lcom/android/launcher3/folder/Folder;->g(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/folder/Folder;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    .line 295
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/DragLayer;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "accessibility"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/accessibility/AccessibilityManager;

    .line 296
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z

    move-result v2

    if-eqz v2, :cond_b

    .line 297
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    const/4 v3, 0x7

    const/4 v4, 0x1

    if-eq v2, v3, :cond_6

    const/16 v3, 0x9

    if-eq v2, v3, :cond_2

    goto :goto_4

    .line 301
    :cond_2
    invoke-direct {p0, v0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Lcom/android/launcher3/folder/Folder;Landroid/view/MotionEvent;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 302
    invoke-direct {p0}, Lcom/android/launcher3/dragndrop/DragLayer;->nK()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-direct {p0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->r(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    goto :goto_1

    :cond_4
    :goto_0
    const/4 p1, 0x1

    :goto_1
    if-nez p1, :cond_5

    .line 304
    invoke-virtual {v0}, Lcom/android/launcher3/folder/Folder;->pX()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->aH(Z)V

    .line 305
    iput-boolean v4, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vk:Z

    return v4

    .line 308
    :cond_5
    iput-boolean v1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vk:Z

    goto :goto_4

    .line 311
    :cond_6
    invoke-direct {p0, v0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Lcom/android/launcher3/folder/Folder;Landroid/view/MotionEvent;)Z

    move-result v2

    if-nez v2, :cond_8

    .line 312
    invoke-direct {p0}, Lcom/android/launcher3/dragndrop/DragLayer;->nK()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-direct {p0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->r(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_7

    goto :goto_2

    :cond_7
    const/4 p1, 0x0

    goto :goto_3

    :cond_8
    :goto_2
    const/4 p1, 0x1

    :goto_3
    if-nez p1, :cond_9

    .line 313
    iget-boolean v2, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vk:Z

    if-nez v2, :cond_9

    .line 314
    invoke-virtual {v0}, Lcom/android/launcher3/folder/Folder;->pX()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->aH(Z)V

    .line 315
    iput-boolean v4, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vk:Z

    return v4

    :cond_9
    if-nez p1, :cond_a

    return v4

    .line 320
    :cond_a
    iput-boolean v1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vk:Z

    :cond_b
    :goto_4
    return v1

    :cond_c
    :goto_5
    return v1
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 215
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    .line 227
    invoke-direct {p0, p1, v2}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/MotionEvent;Z)Z

    move-result v0

    if-eqz v0, :cond_3

    return v2

    :cond_0
    if-eq v0, v2, :cond_1

    const/4 v3, 0x3

    if-ne v0, v3, :cond_3

    .line 231
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vn:Lcom/android/launcher3/dragndrop/DragLayer$a;

    if-eqz v0, :cond_2

    .line 232
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vn:Lcom/android/launcher3/dragndrop/DragLayer$a;

    invoke-interface {v0}, Lcom/android/launcher3/dragndrop/DragLayer$a;->kG()V

    .line 234
    :cond_2
    iput-object v1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vn:Lcom/android/launcher3/dragndrop/DragLayer$a;

    .line 236
    :cond_3
    iput-object v1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vu:Lcom/android/launcher3/util/ae;

    .line 238
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vf:Lcom/android/launcher3/AppWidgetResizeFrame;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vf:Lcom/android/launcher3/AppWidgetResizeFrame;

    .line 239
    invoke-virtual {v0, p1}, Lcom/android/launcher3/AppWidgetResizeFrame;->e(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 240
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vf:Lcom/android/launcher3/AppWidgetResizeFrame;

    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vu:Lcom/android/launcher3/util/ae;

    return v2

    .line 243
    :cond_4
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/DragLayer;->pu()V

    .line 246
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/dragndrop/b;->e(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 247
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->zS:Lcom/android/launcher3/dragndrop/b;

    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vu:Lcom/android/launcher3/util/ae;

    return v2

    .line 251
    :cond_5
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vt:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vt:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->e(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 252
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vt:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;

    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vu:Lcom/android/launcher3/util/ae;

    return v2

    .line 264
    :cond_6
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v0}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->k(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/widget/WidgetsBottomSheet;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 265
    invoke-virtual {v0, p1}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->e(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 266
    iput-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vu:Lcom/android/launcher3/util/ae;

    return v2

    :cond_7
    const/4 p1, 0x0

    return p1
.end method

.method protected onLayout(ZIIII)V
    .locals 3

    .line 558
    invoke-super/range {p0 .. p5}, Lcom/android/launcher3/InsettableFrameLayout;->onLayout(ZIIII)V

    .line 559
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/DragLayer;->getChildCount()I

    move-result p1

    const/4 p2, 0x0

    :goto_0
    if-ge p2, p1, :cond_1

    .line 561
    invoke-virtual {p0, p2}, Lcom/android/launcher3/dragndrop/DragLayer;->getChildAt(I)Landroid/view/View;

    move-result-object p3

    .line 562
    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p4

    check-cast p4, Landroid/widget/FrameLayout$LayoutParams;

    .line 563
    instance-of p5, p4, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;

    if-eqz p5, :cond_0

    .line 564
    check-cast p4, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;

    .line 565
    iget-boolean p5, p4, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->VK:Z

    if-eqz p5, :cond_0

    .line 566
    iget p5, p4, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->x:I

    iget v0, p4, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->y:I

    iget v1, p4, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->x:I

    iget v2, p4, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->width:I

    add-int/2addr v1, v2

    iget v2, p4, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->y:I

    iget p4, p4, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->height:I

    add-int/2addr v2, p4

    invoke-virtual {p3, p5, v0, v1, v2}, Landroid/view/View;->layout(IIII)V

    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected onRequestFocusInDescendants(ILandroid/graphics/Rect;)Z
    .locals 1

    .line 939
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v0}, Lcom/android/launcher3/AbstractFloatingView;->b(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/AbstractFloatingView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 941
    invoke-virtual {v0, p1, p2}, Landroid/view/View;->requestFocus(ILandroid/graphics/Rect;)Z

    move-result p1

    return p1

    .line 943
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/android/launcher3/InsettableFrameLayout;->onRequestFocusInDescendants(ILandroid/graphics/Rect;)Z

    move-result p1

    return p1
.end method

.method public onRequestSendAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z
    .locals 1

    .line 343
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v0}, Lcom/android/launcher3/AbstractFloatingView;->b(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/AbstractFloatingView;

    move-result-object v0

    if-eqz v0, :cond_2

    if-ne p1, v0, :cond_0

    .line 346
    invoke-super {p0, p1, p2}, Lcom/android/launcher3/InsettableFrameLayout;->onRequestSendAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result p1

    return p1

    .line 348
    :cond_0
    invoke-direct {p0}, Lcom/android/launcher3/dragndrop/DragLayer;->nK()Z

    move-result v0

    if-eqz v0, :cond_1

    instance-of v0, p1, Lcom/android/launcher3/DropTargetBar;

    if-eqz v0, :cond_1

    .line 349
    invoke-super {p0, p1, p2}, Lcom/android/launcher3/InsettableFrameLayout;->onRequestSendAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result p1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1

    .line 355
    :cond_2
    invoke-super {p0, p1, p2}, Lcom/android/launcher3/InsettableFrameLayout;->onRequestSendAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result p1

    return p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 382
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 385
    invoke-direct {p0, p1, v2}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/MotionEvent;Z)Z

    move-result v0

    if-eqz v0, :cond_3

    return v1

    :cond_0
    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    .line 389
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vn:Lcom/android/launcher3/dragndrop/DragLayer$a;

    if-eqz v0, :cond_2

    .line 390
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vn:Lcom/android/launcher3/dragndrop/DragLayer$a;

    invoke-interface {v0}, Lcom/android/launcher3/dragndrop/DragLayer$a;->kG()V

    :cond_2
    const/4 v0, 0x0

    .line 392
    iput-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vn:Lcom/android/launcher3/dragndrop/DragLayer$a;

    .line 395
    :cond_3
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vu:Lcom/android/launcher3/util/ae;

    if-eqz v0, :cond_4

    .line 396
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vu:Lcom/android/launcher3/util/ae;

    invoke-interface {v0, p1}, Lcom/android/launcher3/util/ae;->d(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_4
    return v2
.end method

.method public p(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getPageIndicator()Lcom/android/launcher3/pageindicators/PageIndicator;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected pt()Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;
    .locals 2

    .line 490
    new-instance v0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method public pu()V
    .locals 1

    .line 573
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vf:Lcom/android/launcher3/AppWidgetResizeFrame;

    if-eqz v0, :cond_0

    .line 574
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vf:Lcom/android/launcher3/AppWidgetResizeFrame;

    invoke-virtual {p0, v0}, Lcom/android/launcher3/dragndrop/DragLayer;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 575
    iput-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vf:Lcom/android/launcher3/AppWidgetResizeFrame;

    :cond_0
    return-void
.end method

.method public pv()V
    .locals 2

    .line 819
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vg:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 820
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vg:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 822
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vi:Lcom/android/launcher3/dragndrop/DragView;

    if-eqz v0, :cond_1

    .line 823
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->zS:Lcom/android/launcher3/dragndrop/b;

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vi:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/dragndrop/b;->a(Lcom/android/launcher3/dragndrop/DragView;)V

    :cond_1
    const/4 v0, 0x0

    .line 825
    iput-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vi:Lcom/android/launcher3/dragndrop/DragView;

    .line 826
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/DragLayer;->invalidate()V

    return-void
.end method

.method public px()V
    .locals 2

    .line 888
    iget v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->sz:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 889
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/DragLayer;->invalidate()V

    :cond_0
    return-void
.end method

.method public q(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 167
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->ju()Lcom/android/launcher3/Hotseat;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setBackgroundAlpha(F)V
    .locals 1

    .line 927
    iget v0, p0, Lcom/android/launcher3/dragndrop/DragLayer;->sz:F

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_0

    .line 928
    iput p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->sz:F

    .line 929
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/DragLayer;->invalidate()V

    :cond_0
    return-void
.end method

.method public setInsets(Landroid/graphics/Rect;)V
    .locals 0

    .line 478
    invoke-super {p0, p1}, Lcom/android/launcher3/InsettableFrameLayout;->setInsets(Landroid/graphics/Rect;)V

    return-void
.end method

.method public setQuickMenuTransitionController(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;)V
    .locals 0

    .line 505
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vt:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;

    return-void
.end method

.method public setTouchCompleteListener(Lcom/android/launcher3/dragndrop/DragLayer$a;)V
    .locals 0

    .line 958
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Vn:Lcom/android/launcher3/dragndrop/DragLayer$a;

    return-void
.end method

.method public setup(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/dragndrop/b;Lcom/android/launcher3/allapps/d;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->pD:Lcom/android/launcher3/Launcher;

    .line 137
    iput-object p2, p0, Lcom/android/launcher3/dragndrop/DragLayer;->zS:Lcom/android/launcher3/dragndrop/b;

    .line 138
    iput-object p3, p0, Lcom/android/launcher3/dragndrop/DragLayer;->Ac:Lcom/android/launcher3/allapps/d;

    .line 139
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/DragLayer;->pD:Lcom/android/launcher3/Launcher;

    const-string p2, "accessibility"

    invoke-virtual {p1, p2}, Lcom/android/launcher3/Launcher;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/accessibility/AccessibilityManager;

    .line 140
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result p1

    .line 141
    invoke-virtual {p0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->onAccessibilityStateChanged(Z)V

    return-void
.end method

.class public abstract Lcom/android/launcher3/BaseContainerView;
.super Landroid/widget/FrameLayout;
.source "BaseContainerView.java"

# interfaces
.implements Lcom/android/launcher3/k$a;


# static fields
.field protected static final rl:Landroid/graphics/Rect;


# instance fields
.field private mContent:Landroid/view/View;

.field protected rm:Landroid/graphics/drawable/Drawable;

.field private rn:Landroid/view/View;

.field protected ro:Lcom/android/launcher3/util/af;

.field private final rp:Landroid/graphics/PointF;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Lcom/android/launcher3/BaseContainerView;->rl:Landroid/graphics/Rect;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 55
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/BaseContainerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 59
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/BaseContainerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 65
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 52
    new-instance v0, Landroid/graphics/PointF;

    const/high16 v1, -0x40800000    # -1.0f

    invoke-direct {v0, v1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/android/launcher3/BaseContainerView;->rp:Landroid/graphics/PointF;

    .line 67
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/launcher3/BaseContainerView;->a(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private f(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 202
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x3

    const/high16 v2, -0x40800000    # -1.0f

    if-eq v0, v1, :cond_1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 213
    :pswitch_0
    iget-object v0, p0, Lcom/android/launcher3/BaseContainerView;->rp:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    cmpl-float v0, v0, v2

    if-lez v0, :cond_1

    .line 214
    invoke-virtual {p0}, Lcom/android/launcher3/BaseContainerView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    .line 215
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget-object v3, p0, Lcom/android/launcher3/BaseContainerView;->rp:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    sub-float/2addr v1, v3

    .line 216
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget-object v3, p0, Lcom/android/launcher3/BaseContainerView;->rp:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    sub-float/2addr p1, v3

    .line 217
    invoke-static {v1, p1}, Landroid/graphics/PointF;->length(FF)F

    move-result p1

    .line 218
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    int-to-float v0, v0

    cmpg-float p1, p1, v0

    if-gez p1, :cond_1

    .line 220
    invoke-virtual {p0}, Lcom/android/launcher3/BaseContainerView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/android/launcher3/Launcher;->ac(Z)Z

    return v0

    .line 205
    :pswitch_1
    invoke-virtual {p0}, Lcom/android/launcher3/BaseContainerView;->getTouchDelegateTargetView()Landroid/view/View;

    move-result-object v0

    .line 206
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v1

    int-to-float v1, v1

    .line 207
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    cmpg-float v2, v2, v1

    if-ltz v2, :cond_0

    .line 208
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr v0, v1

    cmpl-float v0, v2, v0

    if-lez v0, :cond_2

    .line 209
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/BaseContainerView;->rp:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    int-to-float p1, p1

    invoke-virtual {v0, v1, p1}, Landroid/graphics/PointF;->set(FF)V

    goto :goto_0

    .line 226
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/BaseContainerView;->rp:Landroid/graphics/PointF;

    invoke-virtual {p1, v2, v2}, Landroid/graphics/PointF;->set(FF)V

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private gZ()V
    .locals 5

    .line 124
    invoke-virtual {p0}, Lcom/android/launcher3/BaseContainerView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    .line 125
    invoke-virtual {v0}, Lcom/android/launcher3/k;->il()[I

    move-result-object v1

    const/4 v2, 0x0

    .line 127
    aget v3, v1, v2

    const/4 v4, 0x1

    .line 128
    aget v1, v1, v4

    .line 132
    invoke-virtual {v0}, Lcom/android/launcher3/k;->ih()Z

    move-result v4

    if-nez v4, :cond_0

    .line 133
    iget v2, v0, Lcom/android/launcher3/k;->vo:I

    add-int/2addr v3, v2

    .line 134
    iget v2, v0, Lcom/android/launcher3/k;->vo:I

    add-int/2addr v1, v2

    .line 135
    iget v2, v0, Lcom/android/launcher3/k;->vo:I

    move v0, v2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 137
    :goto_0
    invoke-virtual {p0, v3, v2, v1, v0}, Lcom/android/launcher3/BaseContainerView;->a(IIII)V

    return-void
.end method


# virtual methods
.method protected a(IIII)V
    .locals 8

    .line 145
    iget-object v0, p0, Lcom/android/launcher3/BaseContainerView;->rn:Landroid/view/View;

    new-instance v7, Landroid/graphics/drawable/InsetDrawable;

    iget-object v2, p0, Lcom/android/launcher3/BaseContainerView;->rm:Landroid/graphics/drawable/Drawable;

    move-object v1, v7

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;IIII)V

    invoke-virtual {v0, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 147
    iget-object v0, p0, Lcom/android/launcher3/BaseContainerView;->mContent:Landroid/view/View;

    new-instance v7, Landroid/graphics/drawable/InsetDrawable;

    iget-object v2, p0, Lcom/android/launcher3/BaseContainerView;->rm:Landroid/graphics/drawable/Drawable;

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;IIII)V

    invoke-virtual {v0, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method protected a(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 71
    instance-of v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;

    if-eqz v0, :cond_0

    .line 72
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/ColorDrawable;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/BaseContainerView;->rm:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    .line 74
    :cond_0
    sget-object v0, Lcom/android/launcher3/ba$s;->BaseContainerView:[I

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v0, p3, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 76
    sget p2, Lcom/android/launcher3/ba$s;->BaseContainerView_revealBackground:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/android/launcher3/BaseContainerView;->rm:Landroid/graphics/drawable/Drawable;

    .line 77
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    :goto_0
    return-void
.end method

.method protected a(ZIIII)V
    .locals 1

    .line 161
    invoke-virtual {p0}, Lcom/android/launcher3/BaseContainerView;->getTouchDelegateTargetView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 163
    invoke-virtual {p0}, Lcom/android/launcher3/BaseContainerView;->getRevealView()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    sget-object p3, Lcom/android/launcher3/BaseContainerView;->rl:Landroid/graphics/Rect;

    invoke-virtual {p2, p3}, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z

    .line 164
    iget-object p2, p0, Lcom/android/launcher3/BaseContainerView;->ro:Lcom/android/launcher3/util/af;

    .line 165
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result p3

    sget-object p4, Lcom/android/launcher3/BaseContainerView;->rl:Landroid/graphics/Rect;

    iget p4, p4, Landroid/graphics/Rect;->left:I

    sub-int/2addr p3, p4

    .line 166
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p4

    sget-object p5, Lcom/android/launcher3/BaseContainerView;->rl:Landroid/graphics/Rect;

    iget p5, p5, Landroid/graphics/Rect;->top:I

    sub-int/2addr p4, p5

    .line 167
    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result p5

    sget-object v0, Lcom/android/launcher3/BaseContainerView;->rl:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    add-int/2addr p5, v0

    .line 168
    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result p1

    sget-object v0, Lcom/android/launcher3/BaseContainerView;->rl:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    add-int/2addr p1, v0

    .line 164
    invoke-virtual {p2, p3, p4, p5, p1}, Lcom/android/launcher3/util/af;->setBounds(IIII)V

    :cond_0
    return-void
.end method

.method public gY()V
    .locals 0

    .line 117
    invoke-direct {p0}, Lcom/android/launcher3/BaseContainerView;->gZ()V

    return-void
.end method

.method public final getContentView()Landroid/view/View;
    .locals 1

    .line 189
    iget-object v0, p0, Lcom/android/launcher3/BaseContainerView;->mContent:Landroid/view/View;

    return-object v0
.end method

.method public final getRevealView()Landroid/view/View;
    .locals 1

    .line 193
    iget-object v0, p0, Lcom/android/launcher3/BaseContainerView;->rn:Landroid/view/View;

    return-object v0
.end method

.method public abstract getTouchDelegateTargetView()Landroid/view/View;
.end method

.method protected onAttachedToWindow()V
    .locals 2

    .line 85
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 87
    invoke-virtual {p0}, Lcom/android/launcher3/BaseContainerView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    .line 88
    invoke-virtual {v0, p0}, Lcom/android/launcher3/k;->a(Lcom/android/launcher3/k$a;)V

    .line 90
    invoke-virtual {p0}, Lcom/android/launcher3/BaseContainerView;->getTouchDelegateTargetView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 92
    new-instance v1, Lcom/android/launcher3/util/af;

    invoke-direct {v1, v0}, Lcom/android/launcher3/util/af;-><init>(Landroid/view/View;)V

    iput-object v1, p0, Lcom/android/launcher3/BaseContainerView;->ro:Lcom/android/launcher3/util/af;

    .line 93
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    iget-object v1, p0, Lcom/android/launcher3/BaseContainerView;->ro:Lcom/android/launcher3/util/af;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTouchDelegate(Landroid/view/TouchDelegate;)V

    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 99
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 101
    invoke-virtual {p0}, Lcom/android/launcher3/BaseContainerView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    .line 102
    invoke-virtual {v0, p0}, Lcom/android/launcher3/k;->b(Lcom/android/launcher3/k$a;)V

    return-void
.end method

.method protected onFinishInflate()V
    .locals 1

    .line 107
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    .line 109
    sget v0, Lcom/android/launcher3/ba$j;->main_content:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/BaseContainerView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/BaseContainerView;->mContent:Landroid/view/View;

    .line 110
    sget v0, Lcom/android/launcher3/ba$j;->reveal_view:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/BaseContainerView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/BaseContainerView;->rn:Landroid/view/View;

    .line 112
    invoke-direct {p0}, Lcom/android/launcher3/BaseContainerView;->gZ()V

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 175
    invoke-direct {p0, p1}, Lcom/android/launcher3/BaseContainerView;->f(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 155
    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    .line 157
    invoke-virtual/range {p0 .. p5}, Lcom/android/launcher3/BaseContainerView;->a(ZIIII)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ClickableViewAccessibility"
        }
    .end annotation

    .line 181
    invoke-direct {p0, p1}, Lcom/android/launcher3/BaseContainerView;->f(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setRevealDrawableColor(I)V
    .locals 1

    .line 185
    iget-object v0, p0, Lcom/android/launcher3/BaseContainerView;->rm:Landroid/graphics/drawable/Drawable;

    check-cast v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/ColorDrawable;->setColor(I)V

    return-void
.end method

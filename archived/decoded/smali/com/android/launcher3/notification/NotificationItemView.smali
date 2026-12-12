.class public Lcom/android/launcher3/notification/NotificationItemView;
.super Lcom/android/launcher3/popup/PopupItemView;
.source "NotificationItemView.java"

# interfaces
.implements Ldef/he$a;


# static fields
.field private static final KM:Landroid/graphics/Rect;


# instance fields
.field private afW:Landroid/widget/TextView;

.field private afX:Landroid/widget/TextView;

.field private afY:Lcom/android/launcher3/notification/NotificationMainView;

.field private afZ:Lcom/android/launcher3/notification/NotificationFooterLayout;

.field private aga:Lcom/android/launcher3/touch/SwipeDetector;

.field private agb:Z

.field private agc:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 54
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Lcom/android/launcher3/notification/NotificationItemView;->KM:Landroid/graphics/Rect;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 65
    invoke-direct {p0, p1, v0, v1}, Lcom/android/launcher3/notification/NotificationItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 69
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/notification/NotificationItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 73
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/popup/PopupItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 62
    iput p1, p0, Lcom/android/launcher3/notification/NotificationItemView;->agc:I

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/notification/NotificationItemView;)Landroid/view/View;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/android/launcher3/notification/NotificationItemView;->ahQ:Landroid/view/View;

    return-object p0
.end method

.method static synthetic a(Lcom/android/launcher3/notification/NotificationItemView;Z)Z
    .locals 0

    .line 52
    iput-boolean p1, p0, Lcom/android/launcher3/notification/NotificationItemView;->agb:Z

    return p1
.end method

.method static synthetic b(Lcom/android/launcher3/notification/NotificationItemView;)Lcom/android/launcher3/notification/NotificationMainView;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/android/launcher3/notification/NotificationItemView;->afY:Lcom/android/launcher3/notification/NotificationMainView;

    return-object p0
.end method


# virtual methods
.method public a(ILcom/android/launcher3/graphics/IconPalette;)V
    .locals 2
    .param p2    # Lcom/android/launcher3/graphics/IconPalette;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 133
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationItemView;->afX:Landroid/widget/TextView;

    const/4 v1, 0x1

    if-gt p1, v1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p2, :cond_2

    .line 135
    iget p1, p0, Lcom/android/launcher3/notification/NotificationItemView;->agc:I

    if-nez p1, :cond_1

    .line 137
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationItemView;->getContext()Landroid/content/Context;

    move-result-object p1

    iget p2, p2, Lcom/android/launcher3/graphics/IconPalette;->dominantColor:I

    .line 138
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationItemView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$d;->popupColorPrimary:I

    invoke-static {v0, v1}, Lcom/android/launcher3/util/ac;->h(Landroid/content/Context;I)I

    move-result v0

    .line 137
    invoke-static {p1, p2, v0}, Lcom/android/launcher3/graphics/IconPalette;->resolveContrastColor(Landroid/content/Context;II)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/notification/NotificationItemView;->agc:I

    .line 140
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationItemView;->afW:Landroid/widget/TextView;

    iget p2, p0, Lcom/android/launcher3/notification/NotificationItemView;->agc:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 141
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationItemView;->afX:Landroid/widget/TextView;

    iget p2, p0, Lcom/android/launcher3/notification/NotificationItemView;->agc:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_2
    return-void
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/aa;Ldef/hl$f;Ldef/hl$f;)V
    .locals 0

    const/16 p1, 0x8

    .line 207
    iput p1, p3, Ldef/hl$f;->ze:I

    const/16 p1, 0x9

    .line 208
    iput p1, p4, Ldef/hl$f;->containerType:I

    return-void
.end method

.method public c(IZ)Landroid/animation/Animator;
    .locals 7

    .line 109
    invoke-static {}, Lcom/android/launcher3/ac;->kt()Landroid/animation/AnimatorSet;

    move-result-object v0

    .line 111
    new-instance v4, Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/android/launcher3/notification/NotificationItemView;->ahP:Landroid/graphics/Rect;

    invoke-direct {v4, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 112
    new-instance v5, Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/android/launcher3/notification/NotificationItemView;->ahP:Landroid/graphics/Rect;

    invoke-direct {v5, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    if-eqz p2, :cond_0

    .line 114
    iget p2, v5, Landroid/graphics/Rect;->top:I

    add-int/2addr p2, p1

    iput p2, v5, Landroid/graphics/Rect;->top:I

    goto :goto_0

    .line 116
    :cond_0
    iget p2, v5, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p2, p1

    iput p2, v5, Landroid/graphics/Rect;->bottom:I

    .line 118
    :goto_0
    new-instance p2, Ldef/gq;

    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationItemView;->getBackgroundRadius()F

    move-result v2

    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationItemView;->getBackgroundRadius()F

    move-result v3

    iget v6, p0, Lcom/android/launcher3/notification/NotificationItemView;->Rq:I

    move-object v1, p2

    invoke-direct/range {v1 .. v6}, Ldef/gq;-><init>(FFLandroid/graphics/Rect;Landroid/graphics/Rect;I)V

    const/4 v1, 0x0

    .line 119
    invoke-virtual {p2, p0, v1}, Ldef/gq;->b(Landroid/view/View;Z)Landroid/animation/ValueAnimator;

    move-result-object p2

    .line 118
    invoke-virtual {v0, p2}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 121
    sget p2, Lcom/android/launcher3/ba$j;->gutter_bottom:I

    invoke-virtual {p0, p2}, Lcom/android/launcher3/notification/NotificationItemView;->findViewById(I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 122
    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_1

    .line 123
    sget-object v2, Lcom/android/launcher3/notification/NotificationItemView;->TRANSLATION_Y:Landroid/util/Property;

    const/4 v3, 0x1

    new-array v3, v3, [F

    neg-int p1, p1

    int-to-float p1, p1

    aput p1, v3, v1

    invoke-static {p2, v2, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    .line 125
    new-instance p2, Ldef/go;

    sget-object v1, Lcom/android/launcher3/notification/NotificationItemView;->TRANSLATION_Y:Landroid/util/Property;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-direct {p2, v1, v2}, Ldef/go;-><init>(Landroid/util/Property;Ljava/lang/Object;)V

    invoke-virtual {p1, p2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 126
    invoke-virtual {v0, p1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    :cond_1
    return-object v0
.end method

.method public getHeightMinusFooter()I
    .locals 3

    .line 100
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationItemView;->afZ:Lcom/android/launcher3/notification/NotificationFooterLayout;

    invoke-virtual {v0}, Lcom/android/launcher3/notification/NotificationFooterLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_0

    .line 101
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationItemView;->getHeight()I

    move-result v0

    return v0

    .line 103
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationItemView;->afZ:Lcom/android/launcher3/notification/NotificationFooterLayout;

    invoke-virtual {v0}, Lcom/android/launcher3/notification/NotificationFooterLayout;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationItemView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/android/launcher3/ba$g;->notification_empty_footer_height:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    sub-int/2addr v0, v1

    .line 105
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationItemView;->getHeight()I

    move-result v1

    sub-int/2addr v1, v0

    return v1
.end method

.method public getMainView()Lcom/android/launcher3/notification/NotificationMainView;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationItemView;->afY:Lcom/android/launcher3/notification/NotificationMainView;

    return-object v0
.end method

.method public o(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 180
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationItemView;->afY:Lcom/android/launcher3/notification/NotificationMainView;

    invoke-virtual {v0}, Lcom/android/launcher3/notification/NotificationMainView;->getNotificationInfo()Lcom/android/launcher3/notification/b;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationItemView;->afY:Lcom/android/launcher3/notification/NotificationMainView;

    .line 181
    invoke-virtual {v0}, Lcom/android/launcher3/notification/NotificationMainView;->getNotificationInfo()Lcom/android/launcher3/notification/b;

    move-result-object v0

    iget-object v0, v0, Lcom/android/launcher3/notification/b;->afQ:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 182
    iget-boolean v0, p0, Lcom/android/launcher3/notification/NotificationItemView;->agb:Z

    if-nez v0, :cond_1

    .line 184
    iput-boolean v1, p0, Lcom/android/launcher3/notification/NotificationItemView;->agb:Z

    .line 185
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationItemView;->afY:Lcom/android/launcher3/notification/NotificationMainView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/android/launcher3/notification/NotificationMainView;->setVisibility(I)V

    .line 186
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationItemView;->afY:Lcom/android/launcher3/notification/NotificationMainView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/notification/NotificationMainView;->setTranslationX(F)V

    .line 187
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationItemView;->ahQ:Landroid/view/View;

    sget-object v0, Lcom/android/launcher3/notification/NotificationItemView;->KM:Landroid/graphics/Rect;

    invoke-virtual {p1, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 188
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationItemView;->afZ:Lcom/android/launcher3/notification/NotificationFooterLayout;

    sget-object v0, Lcom/android/launcher3/notification/NotificationItemView;->KM:Landroid/graphics/Rect;

    new-instance v1, Lcom/android/launcher3/notification/NotificationItemView$1;

    invoke-direct {v1, p0}, Lcom/android/launcher3/notification/NotificationItemView$1;-><init>(Lcom/android/launcher3/notification/NotificationItemView;)V

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/notification/NotificationFooterLayout;->a(Landroid/graphics/Rect;Lcom/android/launcher3/notification/NotificationFooterLayout$a;)V

    goto :goto_1

    .line 200
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationItemView;->afZ:Lcom/android/launcher3/notification/NotificationFooterLayout;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/notification/NotificationFooterLayout;->o(Ljava/util/List;)V

    :goto_1
    return-void
.end method

.method protected onFinishInflate()V
    .locals 4

    .line 78
    invoke-super {p0}, Lcom/android/launcher3/popup/PopupItemView;->onFinishInflate()V

    .line 79
    sget v0, Lcom/android/launcher3/ba$j;->notification_text:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/notification/NotificationItemView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/launcher3/notification/NotificationItemView;->afW:Landroid/widget/TextView;

    .line 80
    sget v0, Lcom/android/launcher3/ba$j;->notification_count:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/notification/NotificationItemView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/launcher3/notification/NotificationItemView;->afX:Landroid/widget/TextView;

    .line 81
    sget v0, Lcom/android/launcher3/ba$j;->main_view:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/notification/NotificationItemView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/notification/NotificationMainView;

    iput-object v0, p0, Lcom/android/launcher3/notification/NotificationItemView;->afY:Lcom/android/launcher3/notification/NotificationMainView;

    .line 82
    sget v0, Lcom/android/launcher3/ba$j;->footer:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/notification/NotificationItemView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/notification/NotificationFooterLayout;

    iput-object v0, p0, Lcom/android/launcher3/notification/NotificationItemView;->afZ:Lcom/android/launcher3/notification/NotificationFooterLayout;

    .line 84
    new-instance v0, Lcom/android/launcher3/touch/SwipeDetector;

    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationItemView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/android/launcher3/notification/NotificationItemView;->afY:Lcom/android/launcher3/notification/NotificationMainView;

    sget-object v3, Lcom/android/launcher3/touch/SwipeDetector;->akp:Lcom/android/launcher3/touch/SwipeDetector$a;

    invoke-direct {v0, v1, v2, v3}, Lcom/android/launcher3/touch/SwipeDetector;-><init>(Landroid/content/Context;Lcom/android/launcher3/touch/SwipeDetector$b;Lcom/android/launcher3/touch/SwipeDetector$a;)V

    iput-object v0, p0, Lcom/android/launcher3/notification/NotificationItemView;->aga:Lcom/android/launcher3/touch/SwipeDetector;

    .line 85
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationItemView;->aga:Lcom/android/launcher3/touch/SwipeDetector;

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/touch/SwipeDetector;->d(IZ)V

    .line 86
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationItemView;->afY:Lcom/android/launcher3/notification/NotificationMainView;

    iget-object v1, p0, Lcom/android/launcher3/notification/NotificationItemView;->aga:Lcom/android/launcher3/touch/SwipeDetector;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/notification/NotificationMainView;->setSwipeDetector(Lcom/android/launcher3/touch/SwipeDetector;)V

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 147
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationItemView;->afY:Lcom/android/launcher3/notification/NotificationMainView;

    invoke-virtual {v0}, Lcom/android/launcher3/notification/NotificationMainView;->getNotificationInfo()Lcom/android/launcher3/notification/b;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 151
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationItemView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 152
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationItemView;->aga:Lcom/android/launcher3/touch/SwipeDetector;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/touch/SwipeDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 153
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationItemView;->aga:Lcom/android/launcher3/touch/SwipeDetector;

    invoke-virtual {p1}, Lcom/android/launcher3/touch/SwipeDetector;->sw()Z

    move-result p1

    return p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 158
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationItemView;->afY:Lcom/android/launcher3/notification/NotificationMainView;

    invoke-virtual {v0}, Lcom/android/launcher3/notification/NotificationMainView;->getNotificationInfo()Lcom/android/launcher3/notification/b;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 162
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationItemView;->aga:Lcom/android/launcher3/touch/SwipeDetector;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/touch/SwipeDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-super {p0, p1}, Lcom/android/launcher3/popup/PopupItemView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method public p(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/notification/b;",
            ">;)V"
        }
    .end annotation

    .line 166
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 170
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/notification/b;

    .line 171
    iget-object v1, p0, Lcom/android/launcher3/notification/NotificationItemView;->afY:Lcom/android/launcher3/notification/NotificationMainView;

    iget-object v2, p0, Lcom/android/launcher3/notification/NotificationItemView;->ahQ:Landroid/view/View;

    invoke-virtual {v1, v0, v2}, Lcom/android/launcher3/notification/NotificationMainView;->a(Lcom/android/launcher3/notification/b;Landroid/view/View;)V

    const/4 v0, 0x1

    .line 173
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 174
    iget-object v1, p0, Lcom/android/launcher3/notification/NotificationItemView;->afZ:Lcom/android/launcher3/notification/NotificationFooterLayout;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/notification/b;

    invoke-virtual {v1, v2}, Lcom/android/launcher3/notification/NotificationFooterLayout;->b(Lcom/android/launcher3/notification/b;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 176
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationItemView;->afZ:Lcom/android/launcher3/notification/NotificationFooterLayout;

    invoke-virtual {p1}, Lcom/android/launcher3/notification/NotificationFooterLayout;->rN()V

    return-void
.end method

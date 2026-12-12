.class public Lcom/android/launcher3/notification/NotificationMainView;
.super Landroid/widget/FrameLayout;
.source "NotificationMainView.java"

# interfaces
.implements Lcom/android/launcher3/touch/SwipeDetector$b;


# instance fields
.field private RD:Lcom/android/launcher3/notification/b;

.field private aga:Lcom/android/launcher3/touch/SwipeDetector;

.field private agt:Landroid/view/ViewGroup;

.field private mTextView:Landroid/widget/TextView;

.field private mTitleView:Landroid/widget/TextView;

.field private xa:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 55
    invoke-direct {p0, p1, v0, v1}, Lcom/android/launcher3/notification/NotificationMainView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 59
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/notification/NotificationMainView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/notification/NotificationMainView;)Lcom/android/launcher3/touch/SwipeDetector;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/android/launcher3/notification/NotificationMainView;->aga:Lcom/android/launcher3/touch/SwipeDetector;

    return-object p0
.end method


# virtual methods
.method public a(Lcom/android/launcher3/notification/b;Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x0

    .line 82
    invoke-virtual {p0, p1, p2, v0}, Lcom/android/launcher3/notification/NotificationMainView;->a(Lcom/android/launcher3/notification/b;Landroid/view/View;Z)V

    return-void
.end method

.method public a(Lcom/android/launcher3/notification/b;Landroid/view/View;Z)V
    .locals 4

    .line 94
    iput-object p1, p0, Lcom/android/launcher3/notification/NotificationMainView;->RD:Lcom/android/launcher3/notification/b;

    .line 95
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationMainView;->RD:Lcom/android/launcher3/notification/b;

    iget-object p1, p1, Lcom/android/launcher3/notification/b;->title:Ljava/lang/CharSequence;

    .line 96
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationMainView;->RD:Lcom/android/launcher3/notification/b;

    iget-object v0, v0, Lcom/android/launcher3/notification/b;->text:Ljava/lang/CharSequence;

    .line 97
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x2

    if-nez v1, :cond_0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 98
    iget-object v1, p0, Lcom/android/launcher3/notification/NotificationMainView;->mTitleView:Landroid/widget/TextView;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 99
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationMainView;->mTextView:Landroid/widget/TextView;

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 101
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/notification/NotificationMainView;->mTitleView:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 102
    iget-object v1, p0, Lcom/android/launcher3/notification/NotificationMainView;->mTitleView:Landroid/widget/TextView;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 103
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationMainView;->mTextView:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 105
    :goto_1
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationMainView;->RD:Lcom/android/launcher3/notification/b;

    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationMainView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/android/launcher3/notification/NotificationMainView;->xa:I

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/notification/b;->g(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 107
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationMainView;->RD:Lcom/android/launcher3/notification/b;

    iget-object p1, p1, Lcom/android/launcher3/notification/b;->afR:Landroid/app/PendingIntent;

    if-eqz p1, :cond_2

    .line 108
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationMainView;->RD:Lcom/android/launcher3/notification/b;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/notification/NotificationMainView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_2
    const/4 p1, 0x0

    .line 110
    invoke-virtual {p0, p1}, Lcom/android/launcher3/notification/NotificationMainView;->setTranslationX(F)V

    .line 113
    new-instance p1, Lcom/android/launcher3/aa;

    invoke-direct {p1}, Lcom/android/launcher3/aa;-><init>()V

    invoke-virtual {p0, p1}, Lcom/android/launcher3/notification/NotificationMainView;->setTag(Ljava/lang/Object;)V

    if-eqz p3, :cond_3

    .line 115
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationMainView;->agt:Landroid/view/ViewGroup;

    sget-object p2, Lcom/android/launcher3/notification/NotificationMainView;->ALPHA:Landroid/util/Property;

    new-array p3, v2, [F

    fill-array-data p3, :array_0

    invoke-static {p1, p2, p3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    const-wide/16 p2, 0x96

    invoke-virtual {p1, p2, p3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    :cond_3
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public aD(Z)V
    .locals 0

    return-void
.end method

.method public b(FZ)V
    .locals 6

    .line 156
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationMainView;->rV()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-nez v0, :cond_1

    :cond_0
    const/4 v1, 0x0

    goto :goto_2

    :cond_1
    if-eqz p2, :cond_3

    cmpg-float p2, p1, v3

    if-gez p2, :cond_2

    .line 161
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationMainView;->getWidth()I

    move-result p2

    neg-int p2, p2

    :goto_0
    int-to-float p2, p2

    move v3, p2

    goto :goto_2

    :cond_2
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationMainView;->getWidth()I

    move-result p2

    goto :goto_0

    .line 162
    :cond_3
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationMainView;->getTranslationX()F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationMainView;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    cmpl-float p2, p2, v0

    if-lez p2, :cond_0

    .line 164
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationMainView;->getTranslationX()F

    move-result p2

    cmpg-float p2, p2, v3

    if-gez p2, :cond_4

    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationMainView;->getWidth()I

    move-result p2

    neg-int p2, p2

    goto :goto_1

    :cond_4
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationMainView;->getWidth()I

    move-result p2

    :goto_1
    int-to-float v3, p2

    .line 170
    :goto_2
    new-instance p2, Lcom/android/launcher3/touch/SwipeDetector$c;

    invoke-direct {p2}, Lcom/android/launcher3/touch/SwipeDetector$c;-><init>()V

    .line 171
    invoke-virtual {p2, p1}, Lcom/android/launcher3/touch/SwipeDetector$c;->Y(F)V

    .line 174
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationMainView;->getTranslationX()F

    move-result v0

    sub-float v0, v3, v0

    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationMainView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    .line 173
    invoke-static {p1, v0}, Lcom/android/launcher3/touch/SwipeDetector;->p(FF)J

    move-result-wide v4

    .line 175
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationMainView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 176
    invoke-virtual {p1, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 177
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 178
    invoke-virtual {p1, v3}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance p2, Lcom/android/launcher3/notification/NotificationMainView$1;

    invoke-direct {p2, p0, v1}, Lcom/android/launcher3/notification/NotificationMainView$1;-><init>(Lcom/android/launcher3/notification/NotificationMainView;Z)V

    .line 179
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 187
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method public getNotificationInfo()Lcom/android/launcher3/notification/b;
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationMainView;->RD:Lcom/android/launcher3/notification/b;

    return-object v0
.end method

.method public j(FF)Z
    .locals 0

    .line 145
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationMainView;->rV()Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    .line 146
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationMainView;->getWidth()I

    move-result p2

    invoke-static {p1, p2}, Lcom/android/launcher3/touch/a;->i(FI)I

    move-result p1

    int-to-float p1, p1

    .line 145
    :goto_0
    invoke-virtual {p0, p1}, Lcom/android/launcher3/notification/NotificationMainView;->setTranslationX(F)V

    .line 147
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationMainView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const/4 p1, 0x1

    return p1
.end method

.method protected onFinishInflate()V
    .locals 4

    .line 68
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    .line 70
    sget v0, Lcom/android/launcher3/ba$j;->text_and_background:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/notification/NotificationMainView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/android/launcher3/notification/NotificationMainView;->agt:Landroid/view/ViewGroup;

    .line 71
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationMainView;->agt:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/ColorDrawable;

    .line 72
    invoke-virtual {v0}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result v1

    iput v1, p0, Lcom/android/launcher3/notification/NotificationMainView;->xa:I

    .line 73
    new-instance v1, Landroid/graphics/drawable/RippleDrawable;

    .line 74
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationMainView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/android/launcher3/util/ac;->aW(Landroid/content/Context;)I

    move-result v2

    .line 73
    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 76
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationMainView;->agt:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 77
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationMainView;->agt:Landroid/view/ViewGroup;

    sget v1, Lcom/android/launcher3/ba$j;->title:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/launcher3/notification/NotificationMainView;->mTitleView:Landroid/widget/TextView;

    .line 78
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationMainView;->agt:Landroid/view/ViewGroup;

    sget v1, Lcom/android/launcher3/ba$j;->text:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/launcher3/notification/NotificationMainView;->mTextView:Landroid/widget/TextView;

    return-void
.end method

.method public rV()Z
    .locals 1

    .line 125
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationMainView;->RD:Lcom/android/launcher3/notification/b;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationMainView;->RD:Lcom/android/launcher3/notification/b;

    iget-boolean v0, v0, Lcom/android/launcher3/notification/b;->afT:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public rW()V
    .locals 4

    .line 129
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationMainView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v0

    .line 130
    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jf()Lcom/android/launcher3/popup/a;

    move-result-object v1

    iget-object v2, p0, Lcom/android/launcher3/notification/NotificationMainView;->RD:Lcom/android/launcher3/notification/b;

    iget-object v2, v2, Lcom/android/launcher3/notification/b;->afQ:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/android/launcher3/popup/a;->cancelNotification(Ljava/lang/String;)V

    .line 132
    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object v0

    const/4 v1, 0x3

    const/4 v2, 0x4

    const/16 v3, 0x8

    invoke-virtual {v0, v1, v2, v3}, Ldef/he;->h(III)V

    return-void
.end method

.method public setSwipeDetector(Lcom/android/launcher3/touch/SwipeDetector;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/android/launcher3/notification/NotificationMainView;->aga:Lcom/android/launcher3/touch/SwipeDetector;

    return-void
.end method

.class public Lcom/aleaf/eleastictyview/AbsorbScrollView;
.super Landroid/widget/ScrollView;
.source "AbsorbScrollView.java"


# static fields
.field private static final INVALID_POINTER:I = -0x1

.field private static final TAG:Ljava/lang/String; = "AbsorbScrollView"


# instance fields
.field private lC:Z

.field private mActivePointerId:I

.field protected mIsBeingDragged:Z

.field private mLastMotionY:I

.field private mTouchSlop:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 43
    iput-boolean p1, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mIsBeingDragged:Z

    .line 45
    iput-boolean p1, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->lC:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 43
    iput-boolean p1, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mIsBeingDragged:Z

    .line 45
    iput-boolean p1, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->lC:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 56
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 43
    iput-boolean p2, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mIsBeingDragged:Z

    .line 45
    iput-boolean p2, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->lC:Z

    .line 58
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    .line 59
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    iput p1, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mTouchSlop:I

    return-void
.end method

.method private a(Landroid/view/MotionEvent;)V
    .locals 3

    .line 175
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const v1, 0xff00

    and-int/2addr v0, v1

    shr-int/lit8 v0, v0, 0x8

    .line 177
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    .line 178
    iget v2, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mActivePointerId:I

    if-ne v1, v2, :cond_1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 183
    :goto_0
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    float-to-int v1, v1

    iput v1, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mLastMotionY:I

    .line 184
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mActivePointerId:I

    :cond_1
    return-void
.end method


# virtual methods
.method protected absorbGlows(II)V
    .locals 0

    return-void
.end method

.method getScrollRange()I
    .locals 4

    .line 190
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbScrollView;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    .line 191
    invoke-virtual {p0, v1}, Lcom/aleaf/eleastictyview/AbsorbScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 193
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbScrollView;->getHeight()I

    move-result v2

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbScrollView;->getPaddingBottom()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbScrollView;->getPaddingTop()I

    move-result v3

    sub-int/2addr v2, v3

    sub-int/2addr v0, v2

    .line 192
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v1

    :cond_0
    return v1
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 65
    invoke-static {p1}, Landroid/support/v4/view/MotionEventCompat;->getActionMasked(Landroid/view/MotionEvent;)I

    move-result v0

    const/4 v1, 0x6

    if-eq v0, v1, :cond_2

    const/4 v1, 0x0

    const/4 v2, -0x1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 72
    :pswitch_0
    iget v0, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mActivePointerId:I

    if-ne v0, v2, :cond_0

    goto :goto_0

    .line 78
    :cond_0
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v1

    if-ne v1, v2, :cond_1

    const-string v1, "AbsorbScrollView"

    .line 80
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid pointerId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " in onInterceptTouchEvent"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 85
    :cond_1
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    float-to-int v0, v0

    .line 86
    iget v1, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mLastMotionY:I

    sub-int v1, v0, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    .line 87
    iget v2, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mTouchSlop:I

    if-le v1, v2, :cond_3

    const/4 v1, 0x1

    .line 88
    iput-boolean v1, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mIsBeingDragged:Z

    .line 89
    iput v0, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mLastMotionY:I

    goto :goto_0

    .line 109
    :pswitch_1
    iput-boolean v1, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mIsBeingDragged:Z

    .line 110
    iput v2, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mActivePointerId:I

    goto :goto_0

    .line 95
    :pswitch_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-int v0, v0

    .line 101
    iput v0, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mLastMotionY:I

    .line 102
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mActivePointerId:I

    goto :goto_0

    .line 113
    :cond_2
    invoke-direct {p0, p1}, Lcom/aleaf/eleastictyview/AbsorbScrollView;->a(Landroid/view/MotionEvent;)V

    .line 121
    :cond_3
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method protected onOverScrolled(IIZZ)V
    .locals 1

    const/4 v0, 0x1

    .line 207
    iput-boolean v0, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->lC:Z

    .line 208
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/ScrollView;->onOverScrolled(IIZZ)V

    const/4 p1, 0x0

    .line 209
    iput-boolean p1, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->lC:Z

    return-void
.end method

.method protected onScrollChanged(IIII)V
    .locals 0

    .line 214
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/ScrollView;->onScrollChanged(IIII)V

    .line 215
    iget-boolean p1, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mIsBeingDragged:Z

    if-nez p1, :cond_3

    iget-boolean p1, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->lC:Z

    if-eqz p1, :cond_0

    goto :goto_1

    .line 220
    :cond_0
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbScrollView;->getScrollRange()I

    move-result p1

    const/4 p3, 0x0

    if-gtz p2, :cond_1

    if-lez p4, :cond_1

    const/16 p1, -0x2710

    .line 222
    invoke-virtual {p0, p3, p1}, Lcom/aleaf/eleastictyview/AbsorbScrollView;->absorbGlows(II)V

    goto :goto_0

    :cond_1
    if-lt p2, p1, :cond_2

    if-ge p4, p1, :cond_2

    const/16 p1, 0x2710

    .line 224
    invoke-virtual {p0, p3, p1}, Lcom/aleaf/eleastictyview/AbsorbScrollView;->absorbGlows(II)V

    :cond_2
    :goto_0
    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 126
    invoke-static {p1}, Landroid/support/v4/view/MotionEventCompat;->getActionMasked(Landroid/view/MotionEvent;)I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_0

    .line 166
    :pswitch_1
    invoke-direct {p0, p1}, Lcom/aleaf/eleastictyview/AbsorbScrollView;->a(Landroid/view/MotionEvent;)V

    .line 167
    iget v0, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mActivePointerId:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mLastMotionY:I

    goto/16 :goto_0

    .line 160
    :pswitch_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    .line 161
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    float-to-int v1, v1

    iput v1, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mLastMotionY:I

    .line 162
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mActivePointerId:I

    goto :goto_0

    .line 154
    :pswitch_3
    iget-boolean v0, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mIsBeingDragged:Z

    if-eqz v0, :cond_1

    .line 155
    iput v1, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mActivePointerId:I

    .line 156
    iput-boolean v2, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mIsBeingDragged:Z

    goto :goto_0

    .line 135
    :pswitch_4
    iget v0, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mActivePointerId:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    if-ne v0, v1, :cond_0

    const-string v0, "AbsorbScrollView"

    .line 137
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid pointerId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mActivePointerId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " in onTouchEvent"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 141
    :cond_0
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    float-to-int v0, v0

    .line 142
    iget v1, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mLastMotionY:I

    sub-int/2addr v1, v0

    .line 143
    iget-boolean v0, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mIsBeingDragged:Z

    if-nez v0, :cond_1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iget v1, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mTouchSlop:I

    if-le v0, v1, :cond_1

    const/4 v0, 0x1

    .line 144
    iput-boolean v0, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mIsBeingDragged:Z

    goto :goto_0

    .line 148
    :pswitch_5
    iget-boolean v0, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mIsBeingDragged:Z

    if-eqz v0, :cond_1

    .line 149
    iput v1, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mActivePointerId:I

    .line 150
    iput-boolean v2, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mIsBeingDragged:Z

    goto :goto_0

    .line 130
    :pswitch_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mLastMotionY:I

    .line 131
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->mActivePointerId:I

    .line 171
    :cond_1
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public scrollTo(II)V
    .locals 1

    const/4 v0, 0x1

    .line 200
    iput-boolean v0, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->lC:Z

    .line 201
    invoke-super {p0, p1, p2}, Landroid/widget/ScrollView;->scrollTo(II)V

    const/4 p1, 0x0

    .line 202
    iput-boolean p1, p0, Lcom/aleaf/eleastictyview/AbsorbScrollView;->lC:Z

    return-void
.end method

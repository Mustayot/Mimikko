.class public Lcom/android/launcher3/aw;
.super Ljava/lang/Object;
.source "PinchAnimationManager.java"


# static fields
.field private static final HA:I = 0x1

.field private static final HB:I = 0x2

.field private static final Hx:I = 0x96

.field private static final Hy:Landroid/view/animation/LinearInterpolator;

.field private static final Hz:I = 0x0

.field private static final TAG:Ljava/lang/String; = "PinchAnimationManager"


# instance fields
.field private final HC:[Landroid/animation/Animator;

.field private HD:F

.field private HE:F

.field private HF:I

.field private HG:Z

.field private pD:Lcom/android/launcher3/Launcher;

.field private zQ:Lcom/android/launcher3/Workspace;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 56
    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    sput-object v0, Lcom/android/launcher3/aw;->Hy:Landroid/view/animation/LinearInterpolator;

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/Launcher;)V
    .locals 1

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    .line 62
    new-array v0, v0, [Landroid/animation/Animator;

    iput-object v0, p0, Lcom/android/launcher3/aw;->HC:[Landroid/animation/Animator;

    .line 73
    iput-object p1, p0, Lcom/android/launcher3/aw;->pD:Lcom/android/launcher3/Launcher;

    .line 74
    iget-object p1, p1, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    iput-object p1, p0, Lcom/android/launcher3/aw;->zQ:Lcom/android/launcher3/Workspace;

    .line 76
    iget-object p1, p0, Lcom/android/launcher3/aw;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->getOverviewModeShrinkFactor()F

    move-result p1

    iput p1, p0, Lcom/android/launcher3/aw;->HD:F

    .line 77
    iget-object p1, p0, Lcom/android/launcher3/aw;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->getOverviewModeTranslationY()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/android/launcher3/aw;->HE:F

    .line 78
    iget-object p1, p0, Lcom/android/launcher3/aw;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->getStateTransitionAnimation()Lcom/android/launcher3/bi;

    move-result-object p1

    iget p1, p1, Lcom/android/launcher3/bi;->MQ:I

    iput p1, p0, Lcom/android/launcher3/aw;->HF:I

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/aw;)Lcom/android/launcher3/Workspace;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/android/launcher3/aw;->zQ:Lcom/android/launcher3/Workspace;

    return-object p0
.end method

.method private a(ILandroid/animation/Animator;J)V
    .locals 1

    .line 237
    iget-object v0, p0, Lcom/android/launcher3/aw;->HC:[Landroid/animation/Animator;

    aget-object v0, v0, p1

    if-eqz v0, :cond_0

    .line 238
    iget-object v0, p0, Lcom/android/launcher3/aw;->HC:[Landroid/animation/Animator;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 240
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/aw;->HC:[Landroid/animation/Animator;

    aput-object p2, v0, p1

    .line 241
    iget-object p2, p0, Lcom/android/launcher3/aw;->HC:[Landroid/animation/Animator;

    aget-object p2, p2, p1

    sget-object v0, Lcom/android/launcher3/aw;->Hy:Landroid/view/animation/LinearInterpolator;

    invoke-virtual {p2, v0}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 242
    iget-object p2, p0, Lcom/android/launcher3/aw;->HC:[Landroid/animation/Animator;

    aget-object p1, p2, p1

    invoke-virtual {p1, p3, p4}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/Animator;->start()V

    return-void
.end method

.method private a(ILandroid/view/View;Z)V
    .locals 4

    .line 212
    sget-object v0, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v1, 0x1

    new-array v1, v1, [F

    if-eqz p3, :cond_0

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x0

    aput v2, v1, v3

    invoke-static {p2, v0, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 213
    new-instance v1, Ldef/gl;

    invoke-direct {v1, p2}, Ldef/gl;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    if-eqz p3, :cond_1

    .line 215
    invoke-virtual {p2, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 217
    :cond_1
    new-instance p3, Lcom/android/launcher3/aw$3;

    invoke-direct {p3, p0, p2}, Lcom/android/launcher3/aw$3;-><init>(Lcom/android/launcher3/aw;Landroid/view/View;)V

    invoke-virtual {v0, p3}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    :goto_1
    const-wide/16 p2, 0x96

    .line 233
    invoke-direct {p0, p1, v0, p2, p3}, Lcom/android/launcher3/aw;->a(ILandroid/animation/Animator;J)V

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/aw;Z)Z
    .locals 0

    .line 52
    iput-boolean p1, p0, Lcom/android/launcher3/aw;->HG:Z

    return p1
.end method

.method private ar(Z)V
    .locals 3

    .line 196
    iget-object v0, p0, Lcom/android/launcher3/aw;->zQ:Lcom/android/launcher3/Workspace;

    if-eqz p1, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 197
    :goto_0
    invoke-virtual {v0, p1}, Lcom/android/launcher3/Workspace;->F(F)Landroid/animation/ValueAnimator;

    move-result-object p1

    const-wide/16 v0, 0x96

    const/4 v2, 0x0

    .line 196
    invoke-direct {p0, v2, p1, v0, v1}, Lcom/android/launcher3/aw;->a(ILandroid/animation/Animator;J)V

    return-void
.end method

.method private as(Z)V
    .locals 2

    .line 201
    iget-object v0, p0, Lcom/android/launcher3/aw;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jv()Landroid/view/ViewGroup;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {p0, v1, v0, p1}, Lcom/android/launcher3/aw;->a(ILandroid/view/View;Z)V

    return-void
.end method

.method private at(Z)V
    .locals 5

    if-eqz p1, :cond_0

    .line 205
    iget-object p1, p0, Lcom/android/launcher3/aw;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->getStateTransitionAnimation()Lcom/android/launcher3/bi;

    move-result-object p1

    iget p1, p1, Lcom/android/launcher3/bi;->MO:F

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const/4 v0, 0x2

    .line 206
    iget-object v1, p0, Lcom/android/launcher3/aw;->pD:Lcom/android/launcher3/Launcher;

    .line 207
    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v1

    const-string v2, "backgroundAlpha"

    const/4 v3, 0x1

    new-array v3, v3, [F

    const/4 v4, 0x0

    aput p1, v3, v4

    invoke-static {v1, v2, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    iget v1, p0, Lcom/android/launcher3/aw;->HF:I

    int-to-long v1, v1

    .line 206
    invoke-direct {p0, v0, p1, v1, v2}, Lcom/android/launcher3/aw;->a(ILandroid/animation/Animator;J)V

    return-void
.end method

.method private d(FI)V
    .locals 6

    .line 184
    iget-object v0, p0, Lcom/android/launcher3/aw;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 186
    iget-object v3, p0, Lcom/android/launcher3/aw;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v3, v2}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/CellLayout;

    if-nez p2, :cond_0

    .line 188
    invoke-virtual {v3, p1}, Lcom/android/launcher3/CellLayout;->setBackgroundAlpha(F)V

    goto :goto_1

    :cond_0
    const-string v4, "backgroundAlpha"

    const/4 v5, 0x1

    .line 190
    new-array v5, v5, [F

    aput p1, v5, v1

    invoke-static {v3, v4, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v3

    int-to-long v4, p2

    invoke-virtual {v3, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v3

    invoke-virtual {v3}, Landroid/animation/ObjectAnimator;->start()V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public a(FFILcom/android/launcher3/ax;)V
    .locals 2

    const/4 v0, -0x1

    if-ne p3, v0, :cond_0

    .line 94
    iget p3, p0, Lcom/android/launcher3/aw;->HF:I

    :cond_0
    const/4 v0, 0x2

    .line 96
    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x1

    aput p2, v0, p1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p2

    .line 97
    new-instance v0, Lcom/android/launcher3/aw$1;

    invoke-direct {v0, p0, p4}, Lcom/android/launcher3/aw$1;-><init>(Lcom/android/launcher3/aw;Lcom/android/launcher3/ax;)V

    invoke-virtual {p2, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 107
    new-instance v0, Lcom/android/launcher3/aw$2;

    invoke-direct {v0, p0, p4}, Lcom/android/launcher3/aw$2;-><init>(Lcom/android/launcher3/aw;Lcom/android/launcher3/ax;)V

    invoke-virtual {p2, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    int-to-long p3, p3

    .line 115
    invoke-virtual {p2, p3, p4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object p2

    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->start()V

    .line 116
    iput-boolean p1, p0, Lcom/android/launcher3/aw;->HG:Z

    return-void
.end method

.method public a(FLcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    const v2, 0x3ecccccd    # 0.4f

    cmpl-float v2, p1, v2

    if-nez v2, :cond_3

    .line 151
    sget-object p1, Lcom/android/launcher3/Workspace$State;->OVERVIEW:Lcom/android/launcher3/Workspace$State;

    if-ne p2, p1, :cond_1

    .line 152
    sget-object p1, Lcom/android/launcher3/Workspace$State;->OVERVIEW:Lcom/android/launcher3/Workspace$State;

    if-ne p3, p1, :cond_0

    const/4 v0, 0x1

    :cond_0
    invoke-direct {p0, v0}, Lcom/android/launcher3/aw;->as(Z)V

    goto/16 :goto_2

    .line 153
    :cond_1
    sget-object p1, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    if-ne p2, p1, :cond_c

    .line 154
    sget-object p1, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    if-ne p3, p1, :cond_2

    const/4 v0, 0x1

    :cond_2
    invoke-direct {p0, v0}, Lcom/android/launcher3/aw;->ar(Z)V

    goto/16 :goto_2

    :cond_3
    const v2, 0x3f333333    # 0.7f

    cmpl-float v2, p1, v2

    if-nez v2, :cond_9

    .line 157
    sget-object p1, Lcom/android/launcher3/Workspace$State;->OVERVIEW:Lcom/android/launcher3/Workspace$State;

    if-ne p2, p1, :cond_6

    .line 158
    sget-object p1, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    if-ne p3, p1, :cond_4

    const/4 p1, 0x1

    goto :goto_0

    :cond_4
    const/4 p1, 0x0

    :goto_0
    invoke-direct {p0, p1}, Lcom/android/launcher3/aw;->ar(Z)V

    .line 159
    sget-object p1, Lcom/android/launcher3/Workspace$State;->OVERVIEW:Lcom/android/launcher3/Workspace$State;

    if-ne p3, p1, :cond_5

    const/4 v0, 0x1

    :cond_5
    invoke-direct {p0, v0}, Lcom/android/launcher3/aw;->at(Z)V

    goto/16 :goto_2

    .line 160
    :cond_6
    sget-object p1, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    if-ne p2, p1, :cond_c

    .line 161
    sget-object p1, Lcom/android/launcher3/Workspace$State;->OVERVIEW:Lcom/android/launcher3/Workspace$State;

    if-ne p3, p1, :cond_7

    const/4 p1, 0x1

    goto :goto_1

    :cond_7
    const/4 p1, 0x0

    :goto_1
    invoke-direct {p0, p1}, Lcom/android/launcher3/aw;->as(Z)V

    .line 162
    sget-object p1, Lcom/android/launcher3/Workspace$State;->OVERVIEW:Lcom/android/launcher3/Workspace$State;

    if-ne p3, p1, :cond_8

    const/4 v0, 0x1

    :cond_8
    invoke-direct {p0, v0}, Lcom/android/launcher3/aw;->at(Z)V

    goto :goto_2

    :cond_9
    const v2, 0x3f733333    # 0.95f

    cmpl-float v2, p1, v2

    if-nez v2, :cond_b

    .line 166
    sget-object p1, Lcom/android/launcher3/Workspace$State;->OVERVIEW:Lcom/android/launcher3/Workspace$State;

    const/4 v2, 0x5

    if-ne p2, p1, :cond_a

    sget-object p1, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    if-ne p3, p1, :cond_a

    .line 167
    iget-object p1, p0, Lcom/android/launcher3/aw;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object p1

    const/4 p2, 0x6

    iget-object p3, p0, Lcom/android/launcher3/aw;->zQ:Lcom/android/launcher3/Workspace;

    .line 169
    invoke-virtual {p3}, Lcom/android/launcher3/Workspace;->getCurrentPage()I

    move-result p3

    .line 167
    invoke-virtual {p1, v2, v0, p2, p3}, Ldef/he;->c(IIII)V

    .line 170
    iget-object p1, p0, Lcom/android/launcher3/aw;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1, v1}, Lcom/android/launcher3/Launcher;->ac(Z)Z

    .line 171
    iget-object p1, p0, Lcom/android/launcher3/aw;->zQ:Lcom/android/launcher3/Workspace;

    iget-object p2, p0, Lcom/android/launcher3/aw;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p2}, Lcom/android/launcher3/Workspace;->getCurrentPage()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/android/launcher3/Workspace;->ar(I)V

    goto :goto_2

    .line 172
    :cond_a
    sget-object p1, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    if-ne p2, p1, :cond_c

    sget-object p1, Lcom/android/launcher3/Workspace$State;->OVERVIEW:Lcom/android/launcher3/Workspace$State;

    if-ne p3, p1, :cond_c

    .line 173
    iget-object p1, p0, Lcom/android/launcher3/aw;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object p1

    iget-object p2, p0, Lcom/android/launcher3/aw;->zQ:Lcom/android/launcher3/Workspace;

    .line 175
    invoke-virtual {p2}, Lcom/android/launcher3/Workspace;->getCurrentPage()I

    move-result p2

    .line 173
    invoke-virtual {p1, v2, v0, v1, p2}, Ldef/he;->c(IIII)V

    .line 176
    iget-object p1, p0, Lcom/android/launcher3/aw;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1, v1}, Lcom/android/launcher3/Launcher;->ad(Z)V

    goto :goto_2

    :cond_b
    const-string p2, "PinchAnimationManager"

    .line 179
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Received unknown threshold to animate: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c
    :goto_2
    return-void
.end method

.method public isAnimating()Z
    .locals 1

    .line 120
    iget-boolean v0, p0, Lcom/android/launcher3/aw;->HG:Z

    return v0
.end method

.method public mm()I
    .locals 1

    .line 83
    iget v0, p0, Lcom/android/launcher3/aw;->HF:I

    return v0
.end method

.method public setAnimationProgress(F)V
    .locals 3

    .line 129
    iget v0, p0, Lcom/android/launcher3/aw;->HD:F

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v0, v1, v0

    mul-float v0, v0, p1

    iget v2, p0, Lcom/android/launcher3/aw;->HD:F

    add-float/2addr v0, v2

    sub-float/2addr v1, p1

    .line 130
    iget p1, p0, Lcom/android/launcher3/aw;->HE:F

    mul-float p1, p1, v1

    .line 131
    iget-object v2, p0, Lcom/android/launcher3/aw;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v2, v0}, Lcom/android/launcher3/Workspace;->setScaleX(F)V

    .line 132
    iget-object v2, p0, Lcom/android/launcher3/aw;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v2, v0}, Lcom/android/launcher3/Workspace;->setScaleY(F)V

    .line 133
    iget-object v0, p0, Lcom/android/launcher3/aw;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Workspace;->setTranslationY(F)V

    const/4 p1, 0x0

    .line 134
    invoke-direct {p0, v1, p1}, Lcom/android/launcher3/aw;->d(FI)V

    return-void
.end method

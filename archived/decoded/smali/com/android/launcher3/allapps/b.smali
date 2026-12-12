.class public Lcom/android/launcher3/allapps/b;
.super Ljava/lang/Object;
.source "AllAppsCaretController.java"


# static fields
.field private static final NP:F = 0.015f

.field private static final NQ:F = 0.5f

.field private static final NR:F = 0.7f


# instance fields
.field private NS:Landroid/animation/ObjectAnimator;

.field private NT:Lcom/android/launcher3/pageindicators/a;

.field private NU:F

.field private NV:Z

.field private pD:Lcom/android/launcher3/Launcher;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/pageindicators/a;Lcom/android/launcher3/Launcher;)V
    .locals 6

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p2, p0, Lcom/android/launcher3/allapps/b;->pD:Lcom/android/launcher3/Launcher;

    .line 45
    iput-object p1, p0, Lcom/android/launcher3/allapps/b;->NT:Lcom/android/launcher3/pageindicators/a;

    .line 47
    invoke-virtual {p2}, Lcom/android/launcher3/Launcher;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/android/launcher3/ba$k;->config_caretAnimationDuration:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    int-to-long p1, p1

    .line 53
    invoke-static {}, Lcom/android/launcher3/compat/p;->oU()Landroid/view/animation/Interpolator;

    move-result-object v0

    .line 55
    iget-object v1, p0, Lcom/android/launcher3/allapps/b;->NT:Lcom/android/launcher3/pageindicators/a;

    const-string v2, "caretProgress"

    const/4 v3, 0x1

    new-array v3, v3, [F

    const/4 v4, 0x0

    const/4 v5, 0x0

    aput v5, v3, v4

    invoke-static {v1, v2, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    iput-object v1, p0, Lcom/android/launcher3/allapps/b;->NS:Landroid/animation/ObjectAnimator;

    .line 56
    iget-object v1, p0, Lcom/android/launcher3/allapps/b;->NS:Landroid/animation/ObjectAnimator;

    invoke-virtual {v1, p1, p2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 57
    iget-object p1, p0, Lcom/android/launcher3/allapps/b;->NS:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1, v0}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-void
.end method

.method private H(F)V
    .locals 3

    .line 97
    iget v0, p0, Lcom/android/launcher3/allapps/b;->NU:F

    invoke-static {v0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 101
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/allapps/b;->NS:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 102
    iget-object v0, p0, Lcom/android/launcher3/allapps/b;->NS:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->cancel()V

    .line 106
    :cond_1
    iput p1, p0, Lcom/android/launcher3/allapps/b;->NU:F

    .line 107
    iget-object v0, p0, Lcom/android/launcher3/allapps/b;->NS:Landroid/animation/ObjectAnimator;

    const/4 v1, 0x1

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput p1, v1, v2

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setFloatValues([F)V

    .line 108
    iget-object p1, p0, Lcom/android/launcher3/allapps/b;->NS:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method

.method private getThreshold()F
    .locals 1

    .line 113
    iget-object v0, p0, Lcom/android/launcher3/allapps/b;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->kc()Z

    move-result v0

    if-eqz v0, :cond_0

    const/high16 v0, 0x3f000000    # 0.5f

    return v0

    .line 121
    :cond_0
    iget-boolean v0, p0, Lcom/android/launcher3/allapps/b;->NV:Z

    if-eqz v0, :cond_1

    const v0, 0x3c75c28f    # 0.015f

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public a(FFZ)V
    .locals 3

    .line 71
    invoke-direct {p0}, Lcom/android/launcher3/allapps/b;->getThreshold()F

    move-result v0

    const/high16 v1, -0x40800000    # -1.0f

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v0, v0, p1

    if-gez v0, :cond_0

    invoke-direct {p0}, Lcom/android/launcher3/allapps/b;->getThreshold()F

    move-result v0

    sub-float v0, v2, v0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/allapps/b;->pD:Lcom/android/launcher3/Launcher;

    .line 72
    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->kc()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x1

    .line 73
    iput-boolean p1, p0, Lcom/android/launcher3/allapps/b;->NV:Z

    const p1, 0x3f333333    # 0.7f

    div-float/2addr p2, p1

    .line 76
    invoke-static {p2, v2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 78
    iget-object p2, p0, Lcom/android/launcher3/allapps/b;->NT:Lcom/android/launcher3/pageindicators/a;

    invoke-virtual {p2, p1}, Lcom/android/launcher3/pageindicators/a;->T(F)V

    .line 81
    iput p1, p0, Lcom/android/launcher3/allapps/b;->NU:F

    const/4 p1, 0x0

    .line 84
    invoke-direct {p0, p1}, Lcom/android/launcher3/allapps/b;->H(F)V

    goto :goto_0

    :cond_0
    if-nez p3, :cond_2

    .line 87
    invoke-direct {p0}, Lcom/android/launcher3/allapps/b;->getThreshold()F

    move-result p2

    cmpg-float p2, p1, p2

    if-gtz p2, :cond_1

    .line 88
    invoke-direct {p0, v2}, Lcom/android/launcher3/allapps/b;->H(F)V

    goto :goto_0

    .line 89
    :cond_1
    invoke-direct {p0}, Lcom/android/launcher3/allapps/b;->getThreshold()F

    move-result p2

    sub-float/2addr v2, p2

    cmpl-float p1, p1, v2

    if-ltz p1, :cond_2

    .line 90
    invoke-direct {p0, v1}, Lcom/android/launcher3/allapps/b;->H(F)V

    :cond_2
    :goto_0
    return-void
.end method

.method public nM()V
    .locals 1

    const/4 v0, 0x0

    .line 125
    iput-boolean v0, p0, Lcom/android/launcher3/allapps/b;->NV:Z

    return-void
.end method

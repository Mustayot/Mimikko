.class Lcom/android/launcher3/folder/d;
.super Ljava/lang/Object;
.source "FolderPreviewItemAnim.java"


# static fields
.field private static aaf:Lcom/android/launcher3/folder/g;


# instance fields
.field aag:F

.field aah:F

.field private mValueAnimator:Landroid/animation/ValueAnimator;

.field ud:F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 29
    new-instance v0, Lcom/android/launcher3/folder/g;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v1, v1}, Lcom/android/launcher3/folder/g;-><init>(FFFF)V

    sput-object v0, Lcom/android/launcher3/folder/d;->aaf:Lcom/android/launcher3/folder/g;

    return-void
.end method

.method constructor <init>(Lcom/android/launcher3/folder/h;Lcom/android/launcher3/folder/g;IIIIILjava/lang/Runnable;)V
    .locals 7

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    sget-object v0, Lcom/android/launcher3/folder/d;->aaf:Lcom/android/launcher3/folder/g;

    invoke-virtual {p1, p5, p6, v0}, Lcom/android/launcher3/folder/h;->a(IILcom/android/launcher3/folder/g;)Lcom/android/launcher3/folder/g;

    .line 51
    sget-object p5, Lcom/android/launcher3/folder/d;->aaf:Lcom/android/launcher3/folder/g;

    iget p5, p5, Lcom/android/launcher3/folder/g;->scale:F

    iput p5, p0, Lcom/android/launcher3/folder/d;->ud:F

    .line 52
    sget-object p5, Lcom/android/launcher3/folder/d;->aaf:Lcom/android/launcher3/folder/g;

    iget p5, p5, Lcom/android/launcher3/folder/g;->abl:F

    iput p5, p0, Lcom/android/launcher3/folder/d;->aag:F

    .line 53
    sget-object p5, Lcom/android/launcher3/folder/d;->aaf:Lcom/android/launcher3/folder/g;

    iget p5, p5, Lcom/android/launcher3/folder/g;->abm:F

    iput p5, p0, Lcom/android/launcher3/folder/d;->aah:F

    .line 55
    sget-object p5, Lcom/android/launcher3/folder/d;->aaf:Lcom/android/launcher3/folder/g;

    invoke-virtual {p1, p3, p4, p5}, Lcom/android/launcher3/folder/h;->a(IILcom/android/launcher3/folder/g;)Lcom/android/launcher3/folder/g;

    .line 57
    sget-object p3, Lcom/android/launcher3/folder/d;->aaf:Lcom/android/launcher3/folder/g;

    iget v5, p3, Lcom/android/launcher3/folder/g;->scale:F

    .line 58
    sget-object p3, Lcom/android/launcher3/folder/d;->aaf:Lcom/android/launcher3/folder/g;

    iget v3, p3, Lcom/android/launcher3/folder/g;->abl:F

    .line 59
    sget-object p3, Lcom/android/launcher3/folder/d;->aaf:Lcom/android/launcher3/folder/g;

    iget v4, p3, Lcom/android/launcher3/folder/g;->abm:F

    const/4 p3, 0x2

    .line 61
    new-array p3, p3, [F

    fill-array-data p3, :array_0

    invoke-static {p3}, Lcom/android/launcher3/ac;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p3

    iput-object p3, p0, Lcom/android/launcher3/folder/d;->mValueAnimator:Landroid/animation/ValueAnimator;

    .line 62
    iget-object p3, p0, Lcom/android/launcher3/folder/d;->mValueAnimator:Landroid/animation/ValueAnimator;

    new-instance p4, Lcom/android/launcher3/folder/d$1;

    move-object v0, p4

    move-object v1, p0

    move-object v2, p2

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lcom/android/launcher3/folder/d$1;-><init>(Lcom/android/launcher3/folder/d;Lcom/android/launcher3/folder/g;FFFLcom/android/launcher3/folder/h;)V

    invoke-virtual {p3, p4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 72
    iget-object p1, p0, Lcom/android/launcher3/folder/d;->mValueAnimator:Landroid/animation/ValueAnimator;

    new-instance p3, Lcom/android/launcher3/folder/d$2;

    invoke-direct {p3, p0, p8, p2}, Lcom/android/launcher3/folder/d$2;-><init>(Lcom/android/launcher3/folder/d;Ljava/lang/Runnable;Lcom/android/launcher3/folder/g;)V

    invoke-virtual {p1, p3}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 81
    iget-object p1, p0, Lcom/android/launcher3/folder/d;->mValueAnimator:Landroid/animation/ValueAnimator;

    int-to-long p2, p7

    invoke-virtual {p1, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method public a(Lcom/android/launcher3/folder/d;)Z
    .locals 2

    .line 93
    iget v0, p0, Lcom/android/launcher3/folder/d;->aah:F

    iget v1, p1, Lcom/android/launcher3/folder/d;->aah:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    iget v0, p0, Lcom/android/launcher3/folder/d;->aag:F

    iget v1, p1, Lcom/android/launcher3/folder/d;->aag:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    iget v0, p0, Lcom/android/launcher3/folder/d;->ud:F

    iget p1, p1, Lcom/android/launcher3/folder/d;->ud:F

    cmpl-float p1, v0, p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public cancel()V
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/android/launcher3/folder/d;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    return-void
.end method

.method public start()V
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/android/launcher3/folder/d;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.class Lcom/android/launcher3/pageindicators/PageIndicatorDots$a;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PageIndicatorDots.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/pageindicators/PageIndicatorDots;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field private HJ:Z

.field final synthetic agV:Lcom/android/launcher3/pageindicators/PageIndicatorDots;


# direct methods
.method private constructor <init>(Lcom/android/launcher3/pageindicators/PageIndicatorDots;)V
    .locals 0

    .line 360
    iput-object p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots$a;->agV:Lcom/android/launcher3/pageindicators/PageIndicatorDots;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    const/4 p1, 0x0

    .line 362
    iput-boolean p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots$a;->HJ:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/launcher3/pageindicators/PageIndicatorDots;Lcom/android/launcher3/pageindicators/PageIndicatorDots$1;)V
    .locals 0

    .line 360
    invoke-direct {p0, p1}, Lcom/android/launcher3/pageindicators/PageIndicatorDots$a;-><init>(Lcom/android/launcher3/pageindicators/PageIndicatorDots;)V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    const/4 p1, 0x1

    .line 366
    iput-boolean p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots$a;->HJ:Z

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 371
    iget-boolean p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots$a;->HJ:Z

    if-nez p1, :cond_0

    .line 372
    iget-object p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots$a;->agV:Lcom/android/launcher3/pageindicators/PageIndicatorDots;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->a(Lcom/android/launcher3/pageindicators/PageIndicatorDots;Landroid/animation/ObjectAnimator;)Landroid/animation/ObjectAnimator;

    .line 373
    iget-object p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots$a;->agV:Lcom/android/launcher3/pageindicators/PageIndicatorDots;

    iget-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots$a;->agV:Lcom/android/launcher3/pageindicators/PageIndicatorDots;

    invoke-static {v0}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->e(Lcom/android/launcher3/pageindicators/PageIndicatorDots;)F

    move-result v0

    invoke-static {p1, v0}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->b(Lcom/android/launcher3/pageindicators/PageIndicatorDots;F)V

    :cond_0
    return-void
.end method

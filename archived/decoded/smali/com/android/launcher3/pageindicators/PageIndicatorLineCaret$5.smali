.class Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret$5;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PageIndicatorLineCaret.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->a(Landroid/animation/ValueAnimator;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aht:Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;

.field final synthetic ahu:I


# direct methods
.method constructor <init>(Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;I)V
    .locals 0

    .line 292
    iput-object p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret$5;->aht:Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;

    iput p2, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret$5;->ahu:I

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .line 295
    iget-object p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret$5;->aht:Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;

    invoke-static {p1}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->d(Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;)[Landroid/animation/ValueAnimator;

    move-result-object p1

    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret$5;->ahu:I

    const/4 v1, 0x0

    aput-object v1, p1, v0

    return-void
.end method

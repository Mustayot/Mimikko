.class Lcom/android/launcher3/widget/WidgetsBottomSheet$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "WidgetsBottomSheet.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/widget/WidgetsBottomSheet;->M(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic apm:Lcom/android/launcher3/widget/WidgetsBottomSheet;


# direct methods
.method constructor <init>(Lcom/android/launcher3/widget/WidgetsBottomSheet;)V
    .locals 0

    .line 222
    iput-object p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet$2;->apm:Lcom/android/launcher3/widget/WidgetsBottomSheet;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 225
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet$2;->apm:Lcom/android/launcher3/widget/WidgetsBottomSheet;

    invoke-static {p1}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->a(Lcom/android/launcher3/widget/WidgetsBottomSheet;)Lcom/android/launcher3/touch/SwipeDetector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/touch/SwipeDetector;->sA()V

    .line 226
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetsBottomSheet$2;->apm:Lcom/android/launcher3/widget/WidgetsBottomSheet;

    invoke-static {p1}, Lcom/android/launcher3/widget/WidgetsBottomSheet;->b(Lcom/android/launcher3/widget/WidgetsBottomSheet;)V

    return-void
.end method

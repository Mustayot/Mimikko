.class Lcom/android/launcher3/aw$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PinchAnimationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/aw;->a(ILandroid/view/View;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic HI:Lcom/android/launcher3/aw;

.field private HJ:Z

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/android/launcher3/aw;Landroid/view/View;)V
    .locals 0

    .line 217
    iput-object p1, p0, Lcom/android/launcher3/aw$3;->HI:Lcom/android/launcher3/aw;

    iput-object p2, p0, Lcom/android/launcher3/aw$3;->val$view:Landroid/view/View;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    const/4 p1, 0x0

    .line 218
    iput-boolean p1, p0, Lcom/android/launcher3/aw$3;->HJ:Z

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    const/4 p1, 0x1

    .line 222
    iput-boolean p1, p0, Lcom/android/launcher3/aw$3;->HJ:Z

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 227
    iget-boolean p1, p0, Lcom/android/launcher3/aw$3;->HJ:Z

    if-nez p1, :cond_0

    .line 228
    iget-object p1, p0, Lcom/android/launcher3/aw$3;->val$view:Landroid/view/View;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method

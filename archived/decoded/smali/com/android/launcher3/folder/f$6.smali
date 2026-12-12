.class Lcom/android/launcher3/folder/f$6;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PreviewBackground.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/folder/f;->a(FFLjava/lang/Runnable;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aaZ:Lcom/android/launcher3/folder/f;

.field final synthetic abd:Ljava/lang/Runnable;

.field final synthetic abe:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/android/launcher3/folder/f;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 0

    .line 437
    iput-object p1, p0, Lcom/android/launcher3/folder/f$6;->aaZ:Lcom/android/launcher3/folder/f;

    iput-object p2, p0, Lcom/android/launcher3/folder/f$6;->abd:Ljava/lang/Runnable;

    iput-object p3, p0, Lcom/android/launcher3/folder/f$6;->abe:Ljava/lang/Runnable;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 447
    iget-object p1, p0, Lcom/android/launcher3/folder/f$6;->abe:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 448
    iget-object p1, p0, Lcom/android/launcher3/folder/f$6;->abe:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 450
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/folder/f$6;->aaZ:Lcom/android/launcher3/folder/f;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/launcher3/folder/f;->a(Lcom/android/launcher3/folder/f;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    .line 440
    iget-object p1, p0, Lcom/android/launcher3/folder/f$6;->abd:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 441
    iget-object p1, p0, Lcom/android/launcher3/folder/f$6;->abd:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

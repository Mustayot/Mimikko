.class Lcom/android/launcher3/folder/b$4;
.super Landroid/animation/AnimatorListenerAdapter;
.source "FolderAnimationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/folder/b;->a(Landroid/animation/AnimatorSet;FII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Wr:F

.field final synthetic Zp:Lcom/android/launcher3/folder/b;

.field final synthetic Zq:Lcom/android/launcher3/BubbleTextView;

.field final synthetic Zr:F

.field final synthetic Zs:F


# direct methods
.method constructor <init>(Lcom/android/launcher3/folder/b;Lcom/android/launcher3/BubbleTextView;FFF)V
    .locals 0

    .line 339
    iput-object p1, p0, Lcom/android/launcher3/folder/b$4;->Zp:Lcom/android/launcher3/folder/b;

    iput-object p2, p0, Lcom/android/launcher3/folder/b$4;->Zq:Lcom/android/launcher3/BubbleTextView;

    iput p3, p0, Lcom/android/launcher3/folder/b$4;->Zr:F

    iput p4, p0, Lcom/android/launcher3/folder/b$4;->Zs:F

    iput p5, p0, Lcom/android/launcher3/folder/b$4;->Wr:F

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 354
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    .line 355
    iget-object p1, p0, Lcom/android/launcher3/folder/b$4;->Zq:Lcom/android/launcher3/BubbleTextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/BubbleTextView;->setTranslationX(F)V

    .line 356
    iget-object p1, p0, Lcom/android/launcher3/folder/b$4;->Zq:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {p1, v0}, Lcom/android/launcher3/BubbleTextView;->setTranslationY(F)V

    .line 357
    iget-object p1, p0, Lcom/android/launcher3/folder/b$4;->Zq:Lcom/android/launcher3/BubbleTextView;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Lcom/android/launcher3/BubbleTextView;->setScaleX(F)V

    .line 358
    iget-object p1, p0, Lcom/android/launcher3/folder/b$4;->Zq:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {p1, v0}, Lcom/android/launcher3/BubbleTextView;->setScaleY(F)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 342
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationStart(Landroid/animation/Animator;)V

    .line 344
    iget-object p1, p0, Lcom/android/launcher3/folder/b$4;->Zp:Lcom/android/launcher3/folder/b;

    invoke-static {p1}, Lcom/android/launcher3/folder/b;->b(Lcom/android/launcher3/folder/b;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 345
    iget-object p1, p0, Lcom/android/launcher3/folder/b$4;->Zq:Lcom/android/launcher3/BubbleTextView;

    iget v0, p0, Lcom/android/launcher3/folder/b$4;->Zr:F

    invoke-virtual {p1, v0}, Lcom/android/launcher3/BubbleTextView;->setTranslationX(F)V

    .line 346
    iget-object p1, p0, Lcom/android/launcher3/folder/b$4;->Zq:Lcom/android/launcher3/BubbleTextView;

    iget v0, p0, Lcom/android/launcher3/folder/b$4;->Zs:F

    invoke-virtual {p1, v0}, Lcom/android/launcher3/BubbleTextView;->setTranslationY(F)V

    .line 347
    iget-object p1, p0, Lcom/android/launcher3/folder/b$4;->Zq:Lcom/android/launcher3/BubbleTextView;

    iget v0, p0, Lcom/android/launcher3/folder/b$4;->Wr:F

    invoke-virtual {p1, v0}, Lcom/android/launcher3/BubbleTextView;->setScaleX(F)V

    .line 348
    iget-object p1, p0, Lcom/android/launcher3/folder/b$4;->Zq:Lcom/android/launcher3/BubbleTextView;

    iget v0, p0, Lcom/android/launcher3/folder/b$4;->Wr:F

    invoke-virtual {p1, v0}, Lcom/android/launcher3/BubbleTextView;->setScaleY(F)V

    :cond_0
    return-void
.end method

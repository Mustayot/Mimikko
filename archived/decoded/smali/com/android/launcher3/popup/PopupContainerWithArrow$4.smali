.class Lcom/android/launcher3/popup/PopupContainerWithArrow$4;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PopupContainerWithArrow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/popup/PopupContainerWithArrow;->i(III)Landroid/animation/Animator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

.field final synthetic ahK:I


# direct methods
.method constructor <init>(Lcom/android/launcher3/popup/PopupContainerWithArrow;I)V
    .locals 0

    .line 822
    iput-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$4;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    iput p2, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$4;->ahK:I

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .line 825
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$4;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    iget-boolean p1, p1, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahD:Z

    if-eqz p1, :cond_0

    .line 829
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$4;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$4;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    invoke-virtual {v0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getTranslationY()F

    move-result v0

    iget v1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$4;->ahK:I

    int-to-float v1, v1

    add-float/2addr v0, v1

    invoke-virtual {p1, v0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->setTranslationY(F)V

    .line 830
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$4;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    invoke-static {p1}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->c(Lcom/android/launcher3/popup/PopupContainerWithArrow;)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 832
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$4;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->a(Lcom/android/launcher3/popup/PopupContainerWithArrow;Landroid/animation/AnimatorSet;)Landroid/animation/AnimatorSet;

    return-void
.end method

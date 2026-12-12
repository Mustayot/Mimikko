.class Lcom/android/launcher3/popup/PopupContainerWithArrow$5;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PopupContainerWithArrow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/popup/PopupContainerWithArrow;->animateClose()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;


# direct methods
.method constructor <init>(Lcom/android/launcher3/popup/PopupContainerWithArrow;)V
    .locals 0

    .line 952
    iput-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$5;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 955
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$5;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahF:Landroid/animation/Animator;

    .line 956
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$5;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    invoke-static {p1}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->d(Lcom/android/launcher3/popup/PopupContainerWithArrow;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 957
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$5;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->setVisibility(I)V

    goto :goto_0

    .line 959
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$5;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    invoke-virtual {p1}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->sj()V

    :goto_0
    return-void
.end method

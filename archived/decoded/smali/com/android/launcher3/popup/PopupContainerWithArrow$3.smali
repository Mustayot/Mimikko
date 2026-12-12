.class Lcom/android/launcher3/popup/PopupContainerWithArrow$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PopupContainerWithArrow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/popup/PopupContainerWithArrow;->f(Ljava/util/Map;)V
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

    .line 740
    iput-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$3;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 743
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$3;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$3;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    invoke-static {v0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->b(Lcom/android/launcher3/popup/PopupContainerWithArrow;)Lcom/android/launcher3/notification/NotificationItemView;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->removeView(Landroid/view/View;)V

    .line 744
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$3;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->a(Lcom/android/launcher3/popup/PopupContainerWithArrow;Lcom/android/launcher3/notification/NotificationItemView;)Lcom/android/launcher3/notification/NotificationItemView;

    .line 745
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$3;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    invoke-virtual {p1}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getItemCount()I

    move-result p1

    if-nez p1, :cond_0

    .line 746
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$3;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->close(Z)V

    :cond_0
    return-void
.end method

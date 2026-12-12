.class Lcom/android/launcher3/popup/PopupContainerWithArrow$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PopupContainerWithArrow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/popup/PopupContainerWithArrow;->animateOpen()V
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

    .line 404
    iput-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$1;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .line 407
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$1;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahF:Landroid/animation/Animator;

    .line 408
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$1;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$1;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    .line 411
    invoke-virtual {v0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$q;->action_deep_shortcut:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x20

    .line 408
    invoke-static {p1, v1, v0}, Lcom/android/launcher3/bf;->a(Landroid/view/View;ILjava/lang/String;)V

    .line 412
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$1;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    sget-object v0, Lcom/android/launcher3/popup/a;->ahM:Lcom/android/launcher3/popup/b;

    invoke-static {p1, v0}, Ldef/azl;->a(Landroid/view/ViewGroup;Ljava/lang/Object;)V

    return-void
.end method

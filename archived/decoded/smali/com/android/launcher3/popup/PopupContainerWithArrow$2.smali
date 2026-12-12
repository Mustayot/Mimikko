.class Lcom/android/launcher3/popup/PopupContainerWithArrow$2;
.super Ljava/lang/Object;
.source "PopupContainerWithArrow.java"

# interfaces
.implements Lcom/android/launcher3/dragndrop/d$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/popup/PopupContainerWithArrow;->sh()Lcom/android/launcher3/dragndrop/d$a;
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

    .line 647
    iput-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$2;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/m$a;Z)V
    .locals 1

    .line 668
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$2;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    iget-object p1, p1, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahA:Lcom/android/launcher3/BubbleTextView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/android/launcher3/BubbleTextView;->setIconVisible(Z)V

    if-eqz p2, :cond_0

    .line 671
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$2;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    iget-object p1, p1, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahA:Lcom/android/launcher3/BubbleTextView;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Lcom/android/launcher3/BubbleTextView;->setVisibility(I)V

    goto :goto_0

    .line 673
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$2;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    iget-object p1, p1, Lcom/android/launcher3/popup/PopupContainerWithArrow;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object p1

    iget-object p2, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$2;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    iget-object p2, p2, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahA:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {p1, p2}, Ldef/he;->R(Landroid/view/View;)V

    .line 674
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$2;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    iget-boolean p1, p1, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahD:Z

    if-nez p1, :cond_1

    .line 676
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$2;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    iget-object p1, p1, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahA:Lcom/android/launcher3/BubbleTextView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/android/launcher3/BubbleTextView;->setVisibility(I)V

    .line 677
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$2;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    iget-object p1, p1, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahA:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {p1, p2}, Lcom/android/launcher3/BubbleTextView;->setTextVisibility(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method public d(D)Z
    .locals 3

    .line 651
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$2;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    invoke-static {v0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->a(Lcom/android/launcher3/popup/PopupContainerWithArrow;)I

    move-result v0

    int-to-double v0, v0

    cmpl-double v2, p1, v0

    if-lez v2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public i(Lcom/android/launcher3/m$a;)V
    .locals 1

    .line 656
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$2;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    iget-boolean p1, p1, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahD:Z

    if-eqz p1, :cond_0

    .line 658
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$2;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    iget-object p1, p1, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahA:Lcom/android/launcher3/BubbleTextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/BubbleTextView;->setIconVisible(Z)V

    .line 659
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$2;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    iget-object p1, p1, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahA:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {p1, v0}, Lcom/android/launcher3/BubbleTextView;->setVisibility(I)V

    goto :goto_0

    .line 662
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow$2;->ahJ:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    iget-object p1, p1, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahA:Lcom/android/launcher3/BubbleTextView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/android/launcher3/BubbleTextView;->setVisibility(I)V

    :goto_0
    return-void
.end method

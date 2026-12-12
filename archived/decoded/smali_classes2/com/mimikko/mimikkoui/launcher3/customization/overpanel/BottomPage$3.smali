.class Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "BottomPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->dJ(Z)Landroid/animation/Animator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic crl:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;)V
    .locals 0

    .line 142
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$3;->crl:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 154
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$3;->crl:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->c(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 146
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$3;->crl:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;

    .line 148
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;->getCurrentItem()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 149
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$3;->crl:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->b(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;Landroid/view/ViewGroup;)V

    return-void
.end method

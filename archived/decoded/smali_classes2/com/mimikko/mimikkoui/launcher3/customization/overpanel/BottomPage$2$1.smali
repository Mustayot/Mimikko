.class Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$2$1;
.super Ljava/lang/Object;
.source "BottomPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$2;->onAnimationStart(Landroid/animation/Animator;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic crm:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$2;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$2;)V
    .locals 0

    .line 130
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$2$1;->crm:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 133
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$2$1;->crm:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$2;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$2;->crl:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;

    .line 135
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;->getCurrentItem()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 136
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$2$1;->crm:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$2;

    iget-object v1, v1, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$2;->crl:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;

    invoke-static {v1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->a(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;Landroid/view/ViewGroup;)V

    return-void
.end method

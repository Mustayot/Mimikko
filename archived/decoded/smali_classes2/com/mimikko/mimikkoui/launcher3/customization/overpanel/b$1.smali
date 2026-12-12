.class Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b$1;
.super Ljava/lang/Object;
.source "DefaultBottomPanelAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;->a(Landroid/view/View;Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic crq:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b$1;->crq:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 81
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b$1;->crq:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;->cri:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel$a;

    if-eqz v0, :cond_0

    .line 82
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b$1;->crq:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;->cri:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel$a;

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v0, p1, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel$a;->t(Landroid/view/View;I)V

    :cond_0
    return-void
.end method

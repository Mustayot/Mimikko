.class Ldef/ayu$1;
.super Ljava/lang/Object;
.source "BottomPanelPresenter.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ayu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic crP:Ldef/ayu;


# direct methods
.method constructor <init>(Ldef/ayu;)V
    .locals 0

    .line 164
    iput-object p1, p0, Ldef/ayu$1;->crP:Ldef/ayu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public v(Landroid/view/View;I)V
    .locals 1

    const/4 v0, 0x2

    if-ne p2, v0, :cond_0

    .line 168
    iget-object p2, p0, Ldef/ayu$1;->crP:Ldef/ayu;

    invoke-static {p2}, Ldef/ayu;->a(Ldef/ayu;)Lcom/mimikko/mimikkoui/launcher3/customization/a;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->setWidgetButton(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.class public Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;
.super Landroid/support/v4/view/ViewPager;
.source "CellBottomPanel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CellBottomPanel"


# instance fields
.field private crn:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;

.field private cro:Ldef/ayu;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 26
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2}, Landroid/support/v4/view/ViewPager;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 31
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;->b(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method protected b(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 35
    new-instance p2, Ldef/ayu;

    invoke-direct {p2, p1, p0}, Ldef/ayu;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;)V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;->cro:Ldef/ayu;

    return-void
.end method

.method protected detachAllViewsFromParent()V
    .locals 1

    .line 40
    invoke-super {p0}, Landroid/support/v4/view/ViewPager;->detachAllViewsFromParent()V

    .line 41
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;->crn:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;->alG()Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 42
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;->crn:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;->alG()Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->clear()V

    :cond_0
    return-void
.end method

.method public getPresenter()Ldef/ayv;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;->cro:Ldef/ayu;

    return-object v0
.end method

.class public Lcom/mimikko/mimikkoui/launcher3/services/MimikkoAppListService;
.super Ljava/lang/Object;
.source "MimikkoAppListService.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher_core_service/IMimikkoAppListService;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAppIconPerRow()I
    .locals 1

    .line 51
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->ajr()Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->ajt()I

    move-result v0

    return v0
.end method

.method public getAppListBackgroundColor()I
    .locals 1

    .line 56
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->ajr()Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->getAppListBackgroundColor()I

    move-result v0

    return v0
.end method

.method public getAppListIconTextColor()I
    .locals 1

    .line 61
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->ajr()Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->getAppListIconTextColor()I

    move-result v0

    return v0
.end method

.method public setAppIconsPerPage(II)V
    .locals 1

    .line 25
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->ajr()Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->setAppIconsPerPage(II)V

    return-void
.end method

.method public setAppIconsPerRow(I)V
    .locals 1

    .line 15
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->ajr()Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->setAppIconsPerRow(I)V

    return-void
.end method

.method public setAppListBackgroundColor(I)V
    .locals 1

    .line 30
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->ajr()Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->setAppListBackgroundColor(I)V

    return-void
.end method

.method public setAppListBlurRadius(I)V
    .locals 1

    const/16 v0, 0x19

    .line 35
    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 36
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->ajr()Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->setAppListBlurRadius(I)V

    return-void
.end method

.method public setAppListIconTextColor(I)V
    .locals 1

    .line 41
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->ajr()Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->setAppListIconTextColor(I)V

    return-void
.end method

.method public setAppListTextSize(I)V
    .locals 1

    .line 46
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->ajr()Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->setTextSize(I)V

    return-void
.end method

.method public setRowsPerPage(I)V
    .locals 1

    .line 20
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->ajr()Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->setRowsPerPage(I)V

    return-void
.end method

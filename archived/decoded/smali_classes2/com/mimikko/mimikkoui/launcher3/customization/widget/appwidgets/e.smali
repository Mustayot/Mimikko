.class public Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/e;
.super Ljava/lang/Object;
.source "PluginMasterProxyManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "PluginMasterProxyManager"


# instance fields
.field private csD:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/app_widget_providers/IPluginProvider;",
            ">;"
        }
    .end annotation
.end field

.field private mActivity:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/e;->mActivity:Landroid/app/Activity;

    return-void
.end method

.method private alX()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/app_widget_providers/IPluginProvider;",
            ">;"
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/e;->csD:Ljava/util/List;

    if-nez v0, :cond_0

    .line 76
    const-class v0, Lcom/mimikko/mimikkoui/app_widget_providers/IPluginProvider;

    invoke-static {v0}, Ldef/ec;->l(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/e;->csD:Ljava/util/List;

    .line 77
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/e;->csD:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/app_widget_providers/IPluginProvider;

    .line 78
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/e;->mActivity:Landroid/app/Activity;

    invoke-interface {v1, v2}, Lcom/mimikko/mimikkoui/app_widget_providers/IPluginProvider;->m(Landroid/app/Activity;)V

    goto :goto_0

    .line 81
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/e;->csD:Ljava/util/List;

    return-object v0
.end method

.method private lP(I)Lcom/mimikko/mimikkoui/app_widget_providers/IPluginProvider;
    .locals 3
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 86
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/e;->alX()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/app_widget_providers/IPluginProvider;

    .line 87
    invoke-interface {v1}, Lcom/mimikko/mimikkoui/app_widget_providers/IPluginProvider;->hY()I

    move-result v2

    if-ne p1, v2, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public a(ILandroid/view/ViewGroup;Landroid/content/ComponentName;Lcom/mimikko/mimikkoui/app_widget_providers/IPluginCallback;)Landroid/view/View;
    .locals 1

    .line 66
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/e;->lP(I)Lcom/mimikko/mimikkoui/app_widget_providers/IPluginProvider;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p2, "PluginMasterProxyManager"

    .line 68
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "addPlugin, can not found IPluginMaster itemType="

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    .line 71
    :cond_0
    invoke-interface {v0, p2, p3, p4}, Lcom/mimikko/mimikkoui/app_widget_providers/IPluginProvider;->a(Landroid/view/ViewGroup;Landroid/content/ComponentName;Lcom/mimikko/mimikkoui/app_widget_providers/IPluginCallback;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public a(ILandroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;
    .locals 1

    .line 35
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/e;->lP(I)Lcom/mimikko/mimikkoui/app_widget_providers/IPluginProvider;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p2, "PluginMasterProxyManager"

    .line 37
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "restorePlugin, can not found IPluginMaster itemType="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    .line 40
    :cond_0
    invoke-interface {v0, p2, p3}, Lcom/mimikko/mimikkoui/app_widget_providers/IPluginProvider;->a(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public c(IILandroid/content/Intent;)Z
    .locals 1

    const/16 v0, 0x2016

    .line 57
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/e;->lP(I)Lcom/mimikko/mimikkoui/app_widget_providers/IPluginProvider;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, "PluginMasterProxyManager"

    const-string p2, "handleMimikkoWeatherWidgetConfig, can not found IPluginMaster "

    .line 59
    invoke-static {p1, p2}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1

    .line 62
    :cond_0
    invoke-interface {v0, p1, p2, p3}, Lcom/mimikko/mimikkoui/app_widget_providers/IPluginProvider;->onActivityResult(IILandroid/content/Intent;)Z

    move-result p1

    return p1
.end method

.method public y(ILjava/lang/String;)V
    .locals 2

    .line 45
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 48
    :cond_0
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/e;->lP(I)Lcom/mimikko/mimikkoui/app_widget_providers/IPluginProvider;

    move-result-object v0

    if-nez v0, :cond_1

    const-string p2, "PluginMasterProxyManager"

    .line 50
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "removePluginRecord, can not found IPluginMaster itemType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 53
    :cond_1
    invoke-interface {v0, p2}, Lcom/mimikko/mimikkoui/app_widget_providers/IPluginProvider;->eZ(Ljava/lang/String;)V

    return-void
.end method

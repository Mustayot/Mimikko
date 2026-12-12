.class public Lcom/mimikko/mimikkoui/servant_board_feature/provider/ServantBoardProvider;
.super Ljava/lang/Object;
.source "ServantBoardProvider.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/app_widget_providers/IPluginProvider;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/ViewGroup;Landroid/content/ComponentName;Lcom/mimikko/mimikkoui/app_widget_providers/IPluginCallback;)Landroid/view/View;
    .locals 2

    .line 31
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Ldef/bej$l;->servant_board:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 33
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p3, p2, p1}, Lcom/mimikko/mimikkoui/app_widget_providers/IPluginCallback;->a(Ljava/lang/String;Landroid/view/View;)V

    return-object p1
.end method

.method public a(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;
    .locals 2

    .line 48
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Ldef/bej$l;->servant_board:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public eZ(Ljava/lang/String;)V
    .locals 2

    .line 54
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const v1, 0x30017

    invoke-virtual {p1, v1, v0}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    return-void
.end method

.method public hY()I
    .locals 1

    const/16 v0, 0x2017

    return v0
.end method

.method public m(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

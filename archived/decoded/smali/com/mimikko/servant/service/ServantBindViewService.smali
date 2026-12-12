.class public Lcom/mimikko/servant/service/ServantBindViewService;
.super Ljava/lang/Object;
.source "ServantBindViewService.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/servant_service/IServantBindViewService;


# static fields
.field private static final TAG:Ljava/lang/String; = "ServantBindViewService"


# instance fields
.field private diG:Ldef/bkz;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private hb(Landroid/content/Context;)Ldef/bkz;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantBindViewService;->diG:Ldef/bkz;

    if-nez v0, :cond_0

    .line 74
    new-instance v0, Ldef/bkz;

    invoke-direct {v0, p1}, Ldef/bkz;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/servant/service/ServantBindViewService;->diG:Ldef/bkz;

    .line 76
    :cond_0
    iget-object p1, p0, Lcom/mimikko/servant/service/ServantBindViewService;->diG:Ldef/bkz;

    return-object p1
.end method

.method private i(Ljava/lang/Boolean;)V
    .locals 1
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30021
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    .line 69
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantBindViewService;->diG:Ldef/bkz;

    invoke-virtual {v0, p1}, Ldef/bkz;->h(Ljava/lang/Boolean;)V

    return-void
.end method


# virtual methods
.method public getServantView(Landroid/content/Context;Lcom/mimikko/mimikkoui/servant_service/IServantBindViewCallBack;)Landroid/view/View;
    .locals 2

    const-string v0, "ServantBindViewService"

    const-string v1, "in ServantUIService getOverlayView"

    .line 29
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->ap(Ljava/lang/Object;)V

    .line 31
    invoke-direct {p0, p1}, Lcom/mimikko/servant/service/ServantBindViewService;->hb(Landroid/content/Context;)Ldef/bkz;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/service/ServantBindViewService;->diG:Ldef/bkz;

    .line 32
    iget-object p1, p0, Lcom/mimikko/servant/service/ServantBindViewService;->diG:Ldef/bkz;

    invoke-virtual {p1, p2}, Ldef/bkz;->a(Lcom/mimikko/mimikkoui/servant_service/IServantBindViewCallBack;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onDestroy()V
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantBindViewService;->diG:Ldef/bkz;

    if-nez v0, :cond_0

    return-void

    .line 58
    :cond_0
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->aq(Ljava/lang/Object;)V

    .line 59
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantBindViewService;->diG:Ldef/bkz;

    invoke-virtual {v0}, Ldef/bkz;->atu()V

    return-void
.end method

.method public onPause()V
    .locals 2

    const-string v0, "ServantBindViewService"

    const-string v1, "onPause..."

    .line 46
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 47
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantBindViewService;->diG:Ldef/bkz;

    if-nez v0, :cond_0

    return-void

    .line 50
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantBindViewService;->diG:Ldef/bkz;

    invoke-virtual {v0}, Ldef/bkz;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 2

    const-string v0, "ServantBindViewService"

    const-string v1, "onResume..."

    .line 37
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantBindViewService;->diG:Ldef/bkz;

    if-nez v0, :cond_0

    return-void

    .line 41
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantBindViewService;->diG:Ldef/bkz;

    invoke-virtual {v0}, Ldef/bkz;->onResume()V

    return-void
.end method

.method public setDefault()V
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantBindViewService;->diG:Ldef/bkz;

    invoke-virtual {v0}, Ldef/bkz;->setDefault()V

    return-void
.end method

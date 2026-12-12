.class Lcom/mimikko/servant/service/ServantControllerService$3;
.super Landroid/content/BroadcastReceiver;
.source "ServantControllerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/service/ServantControllerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic diY:Lcom/mimikko/servant/service/ServantControllerService;


# direct methods
.method constructor <init>(Lcom/mimikko/servant/service/ServantControllerService;)V
    .locals 0

    .line 541
    iput-object p1, p0, Lcom/mimikko/servant/service/ServantControllerService$3;->diY:Lcom/mimikko/servant/service/ServantControllerService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    if-eqz p2, :cond_0

    const-string p1, "ServantControllerService"

    .line 546
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onReceive: action="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 547
    iget-object p1, p0, Lcom/mimikko/servant/service/ServantControllerService$3;->diY:Lcom/mimikko/servant/service/ServantControllerService;

    invoke-static {p1, p2}, Lcom/mimikko/servant/service/ServantControllerService;->a(Lcom/mimikko/servant/service/ServantControllerService;Landroid/content/Intent;)Z

    :cond_0
    return-void
.end method

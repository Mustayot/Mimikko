.class Lcom/mimikko/servant/service/ServantControllerService$2;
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

    .line 160
    iput-object p1, p0, Lcom/mimikko/servant/service/ServantControllerService$2;->diY:Lcom/mimikko/servant/service/ServantControllerService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    const-string p1, "android.intent.action.TIMEZONE_CHANGED"

    .line 163
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 164
    invoke-static {}, Lcom/mimikko/mimikkoui/servant_library/utils/d;->asE()V

    :cond_0
    return-void
.end method

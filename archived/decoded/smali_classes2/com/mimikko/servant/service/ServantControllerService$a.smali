.class Lcom/mimikko/servant/service/ServantControllerService$a;
.super Ljava/lang/Object;
.source "ServantControllerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/service/ServantControllerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field actionName:Ljava/lang/String;

.field diZ:I

.field dja:Z

.field priority:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 600
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 601
    iput v0, p0, Lcom/mimikko/servant/service/ServantControllerService$a;->diZ:I

    return-void
.end method


# virtual methods
.method public g(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V
    .locals 1
    .param p1    # Lcom/mimikko/mimikkoui/servant_service/ServantOrder;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 614
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->isNeedPlaySound()Z

    move-result v0

    iput-boolean v0, p0, Lcom/mimikko/servant/service/ServantControllerService$a;->dja:Z

    .line 615
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getPriority()I

    move-result v0

    iput v0, p0, Lcom/mimikko/servant/service/ServantControllerService$a;->priority:I

    .line 616
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getActionName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/service/ServantControllerService$a;->actionName:Ljava/lang/String;

    return-void
.end method

.method public reset()V
    .locals 1

    const/4 v0, -0x1

    .line 607
    iput v0, p0, Lcom/mimikko/servant/service/ServantControllerService$a;->diZ:I

    const/4 v0, 0x0

    .line 608
    iput-boolean v0, p0, Lcom/mimikko/servant/service/ServantControllerService$a;->dja:Z

    .line 609
    iput v0, p0, Lcom/mimikko/servant/service/ServantControllerService$a;->priority:I

    const/4 v0, 0x0

    .line 610
    iput-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService$a;->actionName:Ljava/lang/String;

    return-void
.end method

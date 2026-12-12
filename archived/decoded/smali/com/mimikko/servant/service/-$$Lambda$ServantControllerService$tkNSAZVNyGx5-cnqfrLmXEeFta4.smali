.class public final synthetic Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$tkNSAZVNyGx5-cnqfrLmXEeFta4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/servant/service/ServantControllerService;

.field private final synthetic f$1:Ljava/lang/String;

.field private final synthetic f$2:Ljava/lang/String;

.field private final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/servant/service/ServantControllerService;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$tkNSAZVNyGx5-cnqfrLmXEeFta4;->f$0:Lcom/mimikko/servant/service/ServantControllerService;

    iput-object p2, p0, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$tkNSAZVNyGx5-cnqfrLmXEeFta4;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$tkNSAZVNyGx5-cnqfrLmXEeFta4;->f$2:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$tkNSAZVNyGx5-cnqfrLmXEeFta4;->f$3:Z

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 4

    iget-object v0, p0, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$tkNSAZVNyGx5-cnqfrLmXEeFta4;->f$0:Lcom/mimikko/servant/service/ServantControllerService;

    iget-object v1, p0, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$tkNSAZVNyGx5-cnqfrLmXEeFta4;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$tkNSAZVNyGx5-cnqfrLmXEeFta4;->f$2:Ljava/lang/String;

    iget-boolean v3, p0, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$tkNSAZVNyGx5-cnqfrLmXEeFta4;->f$3:Z

    check-cast p1, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/mimikko/servant/service/ServantControllerService;->lambda$tkNSAZVNyGx5-cnqfrLmXEeFta4(Lcom/mimikko/servant/service/ServantControllerService;Ljava/lang/String;Ljava/lang/String;ZLcom/mimikko/mimikkoui/servant_service/ServantOrder;)V

    return-void
.end method

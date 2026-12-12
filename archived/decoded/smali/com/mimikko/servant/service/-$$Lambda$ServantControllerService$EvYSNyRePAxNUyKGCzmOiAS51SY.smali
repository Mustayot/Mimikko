.class public final synthetic Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$EvYSNyRePAxNUyKGCzmOiAS51SY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/servant/service/ServantControllerService;

.field private final synthetic f$1:Lcom/mimikko/mimikkoui/servant_service/ServantOrder;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/servant/service/ServantControllerService;Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$EvYSNyRePAxNUyKGCzmOiAS51SY;->f$0:Lcom/mimikko/servant/service/ServantControllerService;

    iput-object p2, p0, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$EvYSNyRePAxNUyKGCzmOiAS51SY;->f$1:Lcom/mimikko/mimikkoui/servant_service/ServantOrder;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$EvYSNyRePAxNUyKGCzmOiAS51SY;->f$0:Lcom/mimikko/servant/service/ServantControllerService;

    iget-object v1, p0, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$EvYSNyRePAxNUyKGCzmOiAS51SY;->f$1:Lcom/mimikko/mimikkoui/servant_service/ServantOrder;

    invoke-static {v0, v1}, Lcom/mimikko/servant/service/ServantControllerService;->lambda$EvYSNyRePAxNUyKGCzmOiAS51SY(Lcom/mimikko/servant/service/ServantControllerService;Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V

    return-void
.end method

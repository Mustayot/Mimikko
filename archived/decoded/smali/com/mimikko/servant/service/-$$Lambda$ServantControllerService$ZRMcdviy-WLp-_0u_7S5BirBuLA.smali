.class public final synthetic Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$ZRMcdviy-WLp-_0u_7S5BirBuLA;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/servant/service/ServantControllerService;

.field private final synthetic f$1:I

.field private final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/servant/service/ServantControllerService;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$ZRMcdviy-WLp-_0u_7S5BirBuLA;->f$0:Lcom/mimikko/servant/service/ServantControllerService;

    iput p2, p0, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$ZRMcdviy-WLp-_0u_7S5BirBuLA;->f$1:I

    iput-object p3, p0, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$ZRMcdviy-WLp-_0u_7S5BirBuLA;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$ZRMcdviy-WLp-_0u_7S5BirBuLA;->f$0:Lcom/mimikko/servant/service/ServantControllerService;

    iget v1, p0, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$ZRMcdviy-WLp-_0u_7S5BirBuLA;->f$1:I

    iget-object v2, p0, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$ZRMcdviy-WLp-_0u_7S5BirBuLA;->f$2:Ljava/lang/String;

    check-cast p1, Ljava/util/List;

    invoke-static {v0, v1, v2, p1}, Lcom/mimikko/servant/service/ServantControllerService;->lambda$ZRMcdviy-WLp-_0u_7S5BirBuLA(Lcom/mimikko/servant/service/ServantControllerService;ILjava/lang/String;Ljava/util/List;)Lcom/mimikko/mimikkoui/servant_service/ServantOrder;

    move-result-object p1

    return-object p1
.end method

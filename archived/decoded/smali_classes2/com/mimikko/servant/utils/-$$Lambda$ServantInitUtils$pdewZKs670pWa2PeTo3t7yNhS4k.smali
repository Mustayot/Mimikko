.class public final synthetic Lcom/mimikko/servant/utils/-$$Lambda$ServantInitUtils$pdewZKs670pWa2PeTo3t7yNhS4k;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/utils/-$$Lambda$ServantInitUtils$pdewZKs670pWa2PeTo3t7yNhS4k;->f$0:Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lcom/mimikko/servant/utils/-$$Lambda$ServantInitUtils$pdewZKs670pWa2PeTo3t7yNhS4k;->f$0:Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;

    check-cast p1, Lcom/mimikko/servant/models/ServantEntity;

    invoke-static {v0, p1}, Lcom/mimikko/servant/utils/ServantInitUtils;->lambda$pdewZKs670pWa2PeTo3t7yNhS4k(Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;Lcom/mimikko/servant/models/ServantEntity;)V

    return-void
.end method

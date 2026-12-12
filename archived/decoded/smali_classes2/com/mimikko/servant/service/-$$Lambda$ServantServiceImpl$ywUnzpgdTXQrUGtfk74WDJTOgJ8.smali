.class public final synthetic Lcom/mimikko/servant/service/-$$Lambda$ServantServiceImpl$ywUnzpgdTXQrUGtfk74WDJTOgJ8;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/servant/service/-$$Lambda$ServantServiceImpl$ywUnzpgdTXQrUGtfk74WDJTOgJ8;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/servant/service/-$$Lambda$ServantServiceImpl$ywUnzpgdTXQrUGtfk74WDJTOgJ8;

    invoke-direct {v0}, Lcom/mimikko/servant/service/-$$Lambda$ServantServiceImpl$ywUnzpgdTXQrUGtfk74WDJTOgJ8;-><init>()V

    sput-object v0, Lcom/mimikko/servant/service/-$$Lambda$ServantServiceImpl$ywUnzpgdTXQrUGtfk74WDJTOgJ8;->INSTANCE:Lcom/mimikko/servant/service/-$$Lambda$ServantServiceImpl$ywUnzpgdTXQrUGtfk74WDJTOgJ8;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;

    invoke-static {p1}, Lcom/mimikko/servant/service/ServantServiceImpl;->lambda$ywUnzpgdTXQrUGtfk74WDJTOgJ8(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)Lcom/mimikko/mimikkoui/servant_service/ServantRecord;

    move-result-object p1

    return-object p1
.end method

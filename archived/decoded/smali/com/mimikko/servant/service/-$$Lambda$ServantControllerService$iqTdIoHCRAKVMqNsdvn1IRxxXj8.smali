.class public final synthetic Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$iqTdIoHCRAKVMqNsdvn1IRxxXj8;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Predicate;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$iqTdIoHCRAKVMqNsdvn1IRxxXj8;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$iqTdIoHCRAKVMqNsdvn1IRxxXj8;

    invoke-direct {v0}, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$iqTdIoHCRAKVMqNsdvn1IRxxXj8;-><init>()V

    sput-object v0, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$iqTdIoHCRAKVMqNsdvn1IRxxXj8;->INSTANCE:Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$iqTdIoHCRAKVMqNsdvn1IRxxXj8;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    check-cast p1, Ljava/util/List;

    invoke-static {p1}, Lcom/mimikko/servant/service/ServantControllerService;->lambda$iqTdIoHCRAKVMqNsdvn1IRxxXj8(Ljava/util/List;)Z

    move-result p1

    return p1
.end method

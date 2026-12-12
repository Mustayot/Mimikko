.class public final synthetic Lcom/mimikko/servant/utils/-$$Lambda$g$ImXKYL2clGTv7pCjugbgnCPxoSk;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/is;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/servant/utils/-$$Lambda$g$ImXKYL2clGTv7pCjugbgnCPxoSk;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/servant/utils/-$$Lambda$g$ImXKYL2clGTv7pCjugbgnCPxoSk;

    invoke-direct {v0}, Lcom/mimikko/servant/utils/-$$Lambda$g$ImXKYL2clGTv7pCjugbgnCPxoSk;-><init>()V

    sput-object v0, Lcom/mimikko/servant/utils/-$$Lambda$g$ImXKYL2clGTv7pCjugbgnCPxoSk;->INSTANCE:Lcom/mimikko/servant/utils/-$$Lambda$g$ImXKYL2clGTv7pCjugbgnCPxoSk;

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

    check-cast p1, Lcom/mimikko/servant/beans/ServantProduct;

    invoke-static {p1}, Lcom/mimikko/servant/utils/g;->lambda$ImXKYL2clGTv7pCjugbgnCPxoSk(Lcom/mimikko/servant/beans/ServantProduct;)[Lcom/mimikko/servant/beans/ServantProductData;

    move-result-object p1

    return-object p1
.end method

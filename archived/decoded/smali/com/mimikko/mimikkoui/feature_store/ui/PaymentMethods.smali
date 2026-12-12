.class public final enum Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;
.super Ljava/lang/Enum;
.source "PaymentMethods.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum alipay:Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;

.field private static final synthetic ceT:[Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;

.field public static final enum freeOfCharge:Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;

.field public static final enum wechatPay:Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;


# instance fields
.field private channel:I

.field private pkg:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 8
    new-instance v0, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;

    const-string v1, "alipay"

    const-string v2, "com.eg.android.AlipayGphone"

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3, v3, v2}, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;->alipay:Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;

    .line 9
    new-instance v0, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;

    const-string v1, "wechatPay"

    const-string v2, "com.tencent.mm"

    const/4 v4, 0x3

    const/4 v5, 0x1

    invoke-direct {v0, v1, v5, v4, v2}, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;->wechatPay:Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;

    .line 10
    new-instance v0, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;

    const-string v1, "freeOfCharge"

    const-string v2, ""

    const/4 v6, 0x2

    const/4 v7, -0x1

    invoke-direct {v0, v1, v6, v7, v2}, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;->freeOfCharge:Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;

    .line 7
    new-array v0, v4, [Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;

    sget-object v1, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;->alipay:Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;

    aput-object v1, v0, v3

    sget-object v1, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;->wechatPay:Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;

    aput-object v1, v0, v5

    sget-object v1, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;->freeOfCharge:Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;

    aput-object v1, v0, v6

    sput-object v0, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;->ceT:[Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 14
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 15
    iput p3, p0, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;->channel:I

    .line 16
    iput-object p4, p0, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;->pkg:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;
    .locals 1

    .line 7
    const-class v0, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;

    return-object p0
.end method

.method public static values()[Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;
    .locals 1

    .line 7
    sget-object v0, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;->ceT:[Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;

    invoke-virtual {v0}, [Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;

    return-object v0
.end method


# virtual methods
.method public getChannel()I
    .locals 1

    .line 20
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;->channel:I

    return v0
.end method

.method public getPkg()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;->pkg:Ljava/lang/String;

    return-object v0
.end method

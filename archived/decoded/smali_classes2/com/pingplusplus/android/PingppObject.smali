.class public Lcom/pingplusplus/android/PingppObject;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/pingplusplus/android/PingppObject$b;
    }
.end annotation


# instance fields
.field public currentChannel:Ljava/lang/String;

.field public dataCollection:Lcom/pingplusplus/android/PingppDataCollection;

.field public ignoreResultUrl:Z

.field public ignoreTitleBar:Z

.field public isOne:Z

.field public pingppQPayHandler:Lcom/pingplusplus/android/d;

.field public pingppWxHandler:Lcom/pingplusplus/android/j;

.field public qpayErrCode:I

.field public qpayScheme:Ljava/lang/String;

.field public qqAppId:Ljava/lang/String;

.field public sdkType:Lcom/pingplusplus/android/PingppDataCollection$b;

.field public wxAppId:Ljava/lang/String;

.field public wxErrCode:I


# direct methods
.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/pingplusplus/android/PingppObject;->wxAppId:Ljava/lang/String;

    iput-object v0, p0, Lcom/pingplusplus/android/PingppObject;->qqAppId:Ljava/lang/String;

    iput-object v0, p0, Lcom/pingplusplus/android/PingppObject;->currentChannel:Ljava/lang/String;

    iput-object v0, p0, Lcom/pingplusplus/android/PingppObject;->pingppWxHandler:Lcom/pingplusplus/android/j;

    iput-object v0, p0, Lcom/pingplusplus/android/PingppObject;->pingppQPayHandler:Lcom/pingplusplus/android/d;

    const/16 v1, -0xa

    iput v1, p0, Lcom/pingplusplus/android/PingppObject;->wxErrCode:I

    iput v1, p0, Lcom/pingplusplus/android/PingppObject;->qpayErrCode:I

    sget-object v1, Lcom/pingplusplus/android/PingppDataCollection$b;->b:Lcom/pingplusplus/android/PingppDataCollection$b;

    iput-object v1, p0, Lcom/pingplusplus/android/PingppObject;->sdkType:Lcom/pingplusplus/android/PingppDataCollection$b;

    iput-object v0, p0, Lcom/pingplusplus/android/PingppObject;->qpayScheme:Ljava/lang/String;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/pingplusplus/android/PingppObject;->ignoreResultUrl:Z

    iput-boolean v0, p0, Lcom/pingplusplus/android/PingppObject;->ignoreTitleBar:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/pingplusplus/android/PingppObject$a;)V
    .locals 0

    invoke-direct {p0}, Lcom/pingplusplus/android/PingppObject;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/pingplusplus/android/PingppObject;
    .locals 1

    invoke-static {}, Lcom/pingplusplus/android/PingppObject$b;->a()Lcom/pingplusplus/android/PingppObject;

    move-result-object v0

    return-object v0
.end method

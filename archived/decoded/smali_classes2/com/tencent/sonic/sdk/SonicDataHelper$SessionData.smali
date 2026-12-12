.class Lcom/tencent/sonic/sdk/SonicDataHelper$SessionData;
.super Ljava/lang/Object;
.source "SonicDataHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/sonic/sdk/SonicDataHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SessionData"
.end annotation


# instance fields
.field cacheHitCount:I

.field eTag:Ljava/lang/String;

.field expiredTime:J

.field htmlSha1:Ljava/lang/String;

.field htmlSize:J

.field sessionId:Ljava/lang/String;

.field templateTag:Ljava/lang/String;

.field templateUpdateTime:J

.field unAvailableTime:J


# direct methods
.method constructor <init>()V
    .locals 0

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public reset()V
    .locals 3

    const-string v0, ""

    .line 154
    iput-object v0, p0, Lcom/tencent/sonic/sdk/SonicDataHelper$SessionData;->eTag:Ljava/lang/String;

    const-string v0, ""

    .line 155
    iput-object v0, p0, Lcom/tencent/sonic/sdk/SonicDataHelper$SessionData;->templateTag:Ljava/lang/String;

    const-string v0, ""

    .line 156
    iput-object v0, p0, Lcom/tencent/sonic/sdk/SonicDataHelper$SessionData;->htmlSha1:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 157
    iput-wide v0, p0, Lcom/tencent/sonic/sdk/SonicDataHelper$SessionData;->htmlSize:J

    .line 158
    iput-wide v0, p0, Lcom/tencent/sonic/sdk/SonicDataHelper$SessionData;->templateUpdateTime:J

    .line 159
    iput-wide v0, p0, Lcom/tencent/sonic/sdk/SonicDataHelper$SessionData;->expiredTime:J

    const/4 v2, 0x0

    .line 160
    iput v2, p0, Lcom/tencent/sonic/sdk/SonicDataHelper$SessionData;->cacheHitCount:I

    .line 161
    iput-wide v0, p0, Lcom/tencent/sonic/sdk/SonicDataHelper$SessionData;->unAvailableTime:J

    return-void
.end method

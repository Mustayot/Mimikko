.class public Lcom/tencent/sonic/sdk/SonicServer;
.super Ljava/lang/Object;
.source "SonicServer.java"

# interfaces
.implements Lcom/tencent/sonic/sdk/SonicSessionStream$Callback;


# static fields
.field public static final TAG:Ljava/lang/String; = "SonicSdk_SonicServer"


# instance fields
.field protected cachedResponseHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field protected final connectionImpl:Lcom/tencent/sonic/sdk/SonicSessionConnection;

.field protected dataString:Ljava/lang/String;

.field private final outputStream:Ljava/io/ByteArrayOutputStream;

.field protected final requestIntent:Landroid/content/Intent;

.field protected responseCode:I

.field protected serverRsp:Ljava/lang/String;

.field protected final session:Lcom/tencent/sonic/sdk/SonicSession;

.field protected templateString:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/tencent/sonic/sdk/SonicSession;Landroid/content/Intent;)V
    .locals 1

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->outputStream:Ljava/io/ByteArrayOutputStream;

    .line 75
    iput-object p1, p0, Lcom/tencent/sonic/sdk/SonicServer;->session:Lcom/tencent/sonic/sdk/SonicSession;

    .line 76
    iput-object p2, p0, Lcom/tencent/sonic/sdk/SonicServer;->requestIntent:Landroid/content/Intent;

    .line 77
    invoke-static {p1, p2}, Lcom/tencent/sonic/sdk/SonicSessionConnectionInterceptor;->getSonicSessionConnection(Lcom/tencent/sonic/sdk/SonicSession;Landroid/content/Intent;)Lcom/tencent/sonic/sdk/SonicSessionConnection;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/sonic/sdk/SonicServer;->connectionImpl:Lcom/tencent/sonic/sdk/SonicSessionConnection;

    return-void
.end method

.method private varargs addResponseHeaderFields(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 2

    .line 330
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 331
    invoke-static {v0, p2}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 332
    invoke-virtual {p0}, Lcom/tencent/sonic/sdk/SonicServer;->getResponseHeaderFields()Ljava/util/Map;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private isFirstLoadRequest()Z
    .locals 2

    .line 210
    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->requestIntent:Landroid/content/Intent;

    const-string v1, "eTag"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->requestIntent:Landroid/content/Intent;

    const-string v1, "template-tag"

    .line 211
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private isSonicResponse()Z
    .locals 3

    .line 191
    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->connectionImpl:Lcom/tencent/sonic/sdk/SonicSessionConnection;

    invoke-virtual {v0}, Lcom/tencent/sonic/sdk/SonicSessionConnection;->getResponseHeaderFields()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 192
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 193
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    .line 195
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 196
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 197
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, "cache-offline"

    .line 198
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "template-change"

    .line 199
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "template-tag"

    .line 200
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    :cond_1
    const/4 v0, 0x1

    return v0

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method private readServerResponse(Ljava/util/concurrent/atomic/AtomicBoolean;)Z
    .locals 7

    .line 384
    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->serverRsp:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 385
    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->connectionImpl:Lcom/tencent/sonic/sdk/SonicSessionConnection;

    invoke-virtual {v0}, Lcom/tencent/sonic/sdk/SonicSessionConnection;->getResponseStream()Ljava/io/BufferedInputStream;

    move-result-object v0

    const/4 v1, 0x6

    const/4 v2, 0x0

    if-nez v0, :cond_0

    const-string p1, "SonicSdk_SonicServer"

    .line 387
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "session("

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/tencent/sonic/sdk/SonicServer;->session:Lcom/tencent/sonic/sdk/SonicSession;

    iget-wide v3, v3, Lcom/tencent/sonic/sdk/SonicSession;->sId:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ") readServerResponse error: bufferedInputStream is null!"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v1, v0}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    return v2

    .line 392
    :cond_0
    :try_start_0
    iget-object v3, p0, Lcom/tencent/sonic/sdk/SonicServer;->session:Lcom/tencent/sonic/sdk/SonicSession;

    iget-object v3, v3, Lcom/tencent/sonic/sdk/SonicSession;->config:Lcom/tencent/sonic/sdk/SonicSessionConfig;

    iget v3, v3, Lcom/tencent/sonic/sdk/SonicSessionConfig;->READ_BUF_SIZE:I

    new-array v3, v3, [B

    const/4 v4, 0x0

    :goto_0
    const/4 v5, -0x1

    if-eqz p1, :cond_1

    .line 395
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v6

    if-nez v6, :cond_2

    :cond_1
    invoke-virtual {v0, v3}, Ljava/io/BufferedInputStream;->read([B)I

    move-result v4

    if-eq v5, v4, :cond_2

    .line 396
    iget-object v5, p0, Lcom/tencent/sonic/sdk/SonicServer;->outputStream:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v5, v3, v2, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_2
    if-ne v4, v5, :cond_3

    .line 400
    iget-object p1, p0, Lcom/tencent/sonic/sdk/SonicServer;->outputStream:Ljava/io/ByteArrayOutputStream;

    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->session:Lcom/tencent/sonic/sdk/SonicSession;

    invoke-virtual {v0}, Lcom/tencent/sonic/sdk/SonicSession;->getCharsetFromHeaders()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/sonic/sdk/SonicServer;->serverRsp:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    const-string v0, "SonicSdk_SonicServer"

    .line 403
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "session("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/tencent/sonic/sdk/SonicServer;->session:Lcom/tencent/sonic/sdk/SonicSession;

    iget-wide v4, v4, Lcom/tencent/sonic/sdk/SonicSession;->sId:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ") readServerResponse error:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "."

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    return v2

    :cond_3
    :goto_1
    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method protected connect()I
    .locals 9

    .line 88
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 90
    iget-object v2, p0, Lcom/tencent/sonic/sdk/SonicServer;->connectionImpl:Lcom/tencent/sonic/sdk/SonicSessionConnection;

    invoke-virtual {v2}, Lcom/tencent/sonic/sdk/SonicSessionConnection;->connect()I

    move-result v2

    .line 91
    iget-object v3, p0, Lcom/tencent/sonic/sdk/SonicServer;->session:Lcom/tencent/sonic/sdk/SonicSession;

    iget-object v3, v3, Lcom/tencent/sonic/sdk/SonicSession;->statistics:Lcom/tencent/sonic/sdk/SonicSessionStatistics;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iput-wide v4, v3, Lcom/tencent/sonic/sdk/SonicSessionStatistics;->connectionConnectTime:J

    const/4 v3, 0x3

    .line 92
    invoke-static {v3}, Lcom/tencent/sonic/sdk/SonicUtils;->shouldLog(I)Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v4, "SonicSdk_SonicServer"

    .line 93
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "session("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/tencent/sonic/sdk/SonicServer;->session:Lcom/tencent/sonic/sdk/SonicSession;

    iget-object v6, v6, Lcom/tencent/sonic/sdk/SonicSession;->id:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ") server connect cost = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v0

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " ms."

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v3, v0}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    :cond_0
    if-eqz v2, :cond_1

    return v2

    .line 100
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 101
    iget-object v2, p0, Lcom/tencent/sonic/sdk/SonicServer;->connectionImpl:Lcom/tencent/sonic/sdk/SonicSessionConnection;

    invoke-virtual {v2}, Lcom/tencent/sonic/sdk/SonicSessionConnection;->getResponseCode()I

    move-result v2

    iput v2, p0, Lcom/tencent/sonic/sdk/SonicServer;->responseCode:I

    .line 102
    iget-object v2, p0, Lcom/tencent/sonic/sdk/SonicServer;->session:Lcom/tencent/sonic/sdk/SonicSession;

    iget-object v2, v2, Lcom/tencent/sonic/sdk/SonicSession;->statistics:Lcom/tencent/sonic/sdk/SonicSessionStatistics;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iput-wide v4, v2, Lcom/tencent/sonic/sdk/SonicSessionStatistics;->connectionRespondTime:J

    .line 103
    invoke-static {v3}, Lcom/tencent/sonic/sdk/SonicUtils;->shouldLog(I)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "SonicSdk_SonicServer"

    .line 104
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "session("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/tencent/sonic/sdk/SonicServer;->session:Lcom/tencent/sonic/sdk/SonicSession;

    iget-object v5, v5, Lcom/tencent/sonic/sdk/SonicSession;->id:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ") server response cost = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v0

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " ms."

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v3, v0}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 107
    :cond_2
    iget v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->responseCode:I

    const/16 v1, 0x130

    const/4 v2, 0x0

    if-ne v1, v0, :cond_3

    return v2

    :cond_3
    const/16 v0, 0xc8

    .line 111
    iget v3, p0, Lcom/tencent/sonic/sdk/SonicServer;->responseCode:I

    if-eq v0, v3, :cond_4

    return v2

    :cond_4
    const-string v0, "eTag"

    .line 116
    invoke-virtual {p0, v0}, Lcom/tencent/sonic/sdk/SonicServer;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 117
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_5

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const-string v5, "w/"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 118
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v3, "w/"

    const-string v5, ""

    invoke-virtual {v0, v3, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\""

    const-string v5, ""

    .line 119
    invoke-virtual {v0, v3, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "eTag"

    .line 120
    new-array v5, v4, [Ljava/lang/String;

    aput-object v0, v5, v2

    invoke-direct {p0, v3, v5}, Lcom/tencent/sonic/sdk/SonicServer;->addResponseHeaderFields(Ljava/lang/String;[Ljava/lang/String;)V

    .line 123
    :cond_5
    iget-object v3, p0, Lcom/tencent/sonic/sdk/SonicServer;->requestIntent:Landroid/content/Intent;

    const-string v5, "eTag"

    invoke-virtual {v3, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "eTag"

    .line 124
    invoke-virtual {p0, v5}, Lcom/tencent/sonic/sdk/SonicServer;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 125
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_6

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 126
    iput v1, p0, Lcom/tencent/sonic/sdk/SonicServer;->responseCode:I

    return v2

    .line 130
    :cond_6
    invoke-direct {p0}, Lcom/tencent/sonic/sdk/SonicServer;->isSonicResponse()Z

    move-result v5

    if-nez v5, :cond_11

    iget-object v5, p0, Lcom/tencent/sonic/sdk/SonicServer;->session:Lcom/tencent/sonic/sdk/SonicSession;

    iget-object v5, v5, Lcom/tencent/sonic/sdk/SonicSession;->config:Lcom/tencent/sonic/sdk/SonicSessionConfig;

    iget-boolean v5, v5, Lcom/tencent/sonic/sdk/SonicSessionConfig;->SUPPORT_LOCAL_SERVER:Z

    if-nez v5, :cond_7

    goto/16 :goto_2

    :cond_7
    const-string v5, "cache-offline"

    .line 134
    invoke-virtual {p0, v5}, Lcom/tencent/sonic/sdk/SonicServer;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "http"

    .line 135
    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    return v2

    .line 140
    :cond_8
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_9

    const-string v5, "cache-offline"

    const-string v6, "true"

    .line 141
    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v5, v6}, Lcom/tencent/sonic/sdk/SonicServer;->addResponseHeaderFields(Ljava/lang/String;[Ljava/lang/String;)V

    .line 144
    :cond_9
    invoke-direct {p0}, Lcom/tencent/sonic/sdk/SonicServer;->isFirstLoadRequest()Z

    move-result v5

    if-eqz v5, :cond_a

    return v2

    .line 149
    :cond_a
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/16 v5, -0x385

    const/4 v6, 0x0

    if-eqz v0, :cond_c

    .line 150
    invoke-direct {p0, v6}, Lcom/tencent/sonic/sdk/SonicServer;->readServerResponse(Ljava/util/concurrent/atomic/AtomicBoolean;)Z

    .line 151
    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->serverRsp:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 152
    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->serverRsp:Ljava/lang/String;

    invoke-static {v0}, Lcom/tencent/sonic/sdk/SonicUtils;->getSHA1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v7, "eTag"

    .line 153
    new-array v8, v4, [Ljava/lang/String;

    aput-object v0, v8, v2

    invoke-direct {p0, v7, v8}, Lcom/tencent/sonic/sdk/SonicServer;->addResponseHeaderFields(Ljava/lang/String;[Ljava/lang/String;)V

    const-string v7, "sonic-html-sha1"

    .line 154
    new-array v4, v4, [Ljava/lang/String;

    aput-object v0, v4, v2

    invoke-direct {p0, v7, v4}, Lcom/tencent/sonic/sdk/SonicServer;->addResponseHeaderFields(Ljava/lang/String;[Ljava/lang/String;)V

    .line 159
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 160
    iput v1, p0, Lcom/tencent/sonic/sdk/SonicServer;->responseCode:I

    return v2

    :cond_b
    return v5

    :cond_c
    const-string v0, "template-tag"

    .line 166
    invoke-virtual {p0, v0}, Lcom/tencent/sonic/sdk/SonicServer;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 167
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 168
    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->serverRsp:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 169
    invoke-direct {p0, v6}, Lcom/tencent/sonic/sdk/SonicServer;->readServerResponse(Ljava/util/concurrent/atomic/AtomicBoolean;)Z

    .line 171
    :cond_d
    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->serverRsp:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 172
    invoke-virtual {p0}, Lcom/tencent/sonic/sdk/SonicServer;->separateTemplateAndData()V

    const-string v0, "template-tag"

    .line 173
    invoke-virtual {p0, v0}, Lcom/tencent/sonic/sdk/SonicServer;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_e
    return v5

    .line 180
    :cond_f
    :goto_0
    iget-object v1, p0, Lcom/tencent/sonic/sdk/SonicServer;->requestIntent:Landroid/content/Intent;

    const-string v3, "template-tag"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 181
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    const-string v0, "template-change"

    const-string v1, "false"

    .line 182
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/tencent/sonic/sdk/SonicServer;->addResponseHeaderFields(Ljava/lang/String;[Ljava/lang/String;)V

    goto :goto_1

    :cond_10
    const-string v0, "template-change"

    const-string v1, "true"

    .line 184
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/tencent/sonic/sdk/SonicServer;->addResponseHeaderFields(Ljava/lang/String;[Ljava/lang/String;)V

    :goto_1
    return v2

    :cond_11
    :goto_2
    return v2
.end method

.method public disconnect()V
    .locals 6

    .line 229
    :try_start_0
    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->connectionImpl:Lcom/tencent/sonic/sdk/SonicSessionConnection;

    invoke-virtual {v0}, Lcom/tencent/sonic/sdk/SonicSessionConnection;->getResponseStream()Ljava/io/BufferedInputStream;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 231
    invoke-virtual {v0}, Ljava/io/BufferedInputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "SonicSdk_SonicServer"

    const/4 v2, 0x6

    .line 234
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "session("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/tencent/sonic/sdk/SonicServer;->session:Lcom/tencent/sonic/sdk/SonicSession;

    iget-wide v4, v4, Lcom/tencent/sonic/sdk/SonicSession;->sId:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ") server disconnect error:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "."

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v2, v0}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 237
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->connectionImpl:Lcom/tencent/sonic/sdk/SonicSessionConnection;

    invoke-virtual {v0}, Lcom/tencent/sonic/sdk/SonicSessionConnection;->disconnect()V

    return-void
.end method

.method public getResponseCode()I
    .locals 1

    .line 215
    iget v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->responseCode:I

    return v0
.end method

.method public declared-synchronized getResponseData(Z)Ljava/lang/String;
    .locals 0

    monitor-enter p0

    if-eqz p1, :cond_0

    .line 347
    :try_start_0
    iget-object p1, p0, Lcom/tencent/sonic/sdk/SonicServer;->serverRsp:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 348
    invoke-direct {p0, p1}, Lcom/tencent/sonic/sdk/SonicServer;->readServerResponse(Ljava/util/concurrent/atomic/AtomicBoolean;)Z

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    .line 350
    :cond_0
    :goto_0
    iget-object p1, p0, Lcom/tencent/sonic/sdk/SonicServer;->serverRsp:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 346
    :goto_1
    monitor-exit p0

    throw p1
.end method

.method public getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 290
    invoke-virtual {p0}, Lcom/tencent/sonic/sdk/SonicServer;->getResponseHeaderFields()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 291
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v1

    if-eqz v1, :cond_1

    .line 292
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_1

    .line 293
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_1

    .line 294
    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 295
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    :goto_0
    if-ge v2, v1, :cond_0

    const/16 v3, 0x2c

    .line 296
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 297
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 299
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getResponseHeaderFields()Ljava/util/Map;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 248
    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->cachedResponseHeaders:Ljava/util/Map;

    if-nez v0, :cond_4

    .line 250
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->cachedResponseHeaders:Ljava/util/Map;

    .line 253
    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->session:Lcom/tencent/sonic/sdk/SonicSession;

    iget-object v0, v0, Lcom/tencent/sonic/sdk/SonicSession;->config:Lcom/tencent/sonic/sdk/SonicSessionConfig;

    iget-object v0, v0, Lcom/tencent/sonic/sdk/SonicSessionConfig;->customResponseHeaders:Ljava/util/Map;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->session:Lcom/tencent/sonic/sdk/SonicSession;

    iget-object v0, v0, Lcom/tencent/sonic/sdk/SonicSession;->config:Lcom/tencent/sonic/sdk/SonicSessionConfig;

    iget-object v0, v0, Lcom/tencent/sonic/sdk/SonicSessionConfig;->customResponseHeaders:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 254
    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->session:Lcom/tencent/sonic/sdk/SonicSession;

    iget-object v0, v0, Lcom/tencent/sonic/sdk/SonicSession;->config:Lcom/tencent/sonic/sdk/SonicSessionConfig;

    iget-object v0, v0, Lcom/tencent/sonic/sdk/SonicSessionConfig;->customResponseHeaders:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 255
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 256
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 257
    iget-object v3, p0, Lcom/tencent/sonic/sdk/SonicServer;->cachedResponseHeaders:Ljava/util/Map;

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-nez v3, :cond_1

    .line 259
    new-instance v3, Ljava/util/ArrayList;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 260
    iget-object v4, p0, Lcom/tencent/sonic/sdk/SonicServer;->cachedResponseHeaders:Ljava/util/Map;

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v4, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 262
    :cond_1
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 268
    :cond_2
    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->connectionImpl:Lcom/tencent/sonic/sdk/SonicSessionConnection;

    invoke-virtual {v0}, Lcom/tencent/sonic/sdk/SonicSessionConnection;->getResponseHeaderFields()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 269
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    .line 270
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    .line 271
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 272
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 273
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 274
    iget-object v3, p0, Lcom/tencent/sonic/sdk/SonicServer;->cachedResponseHeaders:Ljava/util/Map;

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v3, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 281
    :cond_4
    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->cachedResponseHeaders:Ljava/util/Map;

    return-object v0
.end method

.method public declared-synchronized getResponseStream(Ljava/util/concurrent/atomic/AtomicBoolean;)Ljava/io/InputStream;
    .locals 2

    monitor-enter p0

    .line 316
    :try_start_0
    invoke-direct {p0, p1}, Lcom/tencent/sonic/sdk/SonicServer;->readServerResponse(Ljava/util/concurrent/atomic/AtomicBoolean;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 317
    iget-object p1, p0, Lcom/tencent/sonic/sdk/SonicServer;->serverRsp:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/tencent/sonic/sdk/SonicServer;->connectionImpl:Lcom/tencent/sonic/sdk/SonicSessionConnection;

    invoke-virtual {p1}, Lcom/tencent/sonic/sdk/SonicSessionConnection;->getResponseStream()Ljava/io/BufferedInputStream;

    move-result-object v0

    .line 318
    :goto_0
    new-instance p1, Lcom/tencent/sonic/sdk/SonicSessionStream;

    iget-object v1, p0, Lcom/tencent/sonic/sdk/SonicServer;->outputStream:Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1, p0, v1, v0}, Lcom/tencent/sonic/sdk/SonicSessionStream;-><init>(Lcom/tencent/sonic/sdk/SonicSessionStream$Callback;Ljava/io/ByteArrayOutputStream;Ljava/io/BufferedInputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 320
    :cond_1
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    .line 315
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getTemplate()Ljava/lang/String;
    .locals 1

    monitor-enter p0

    .line 358
    :try_start_0
    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->templateString:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->serverRsp:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 359
    invoke-virtual {p0}, Lcom/tencent/sonic/sdk/SonicServer;->separateTemplateAndData()V

    .line 361
    :cond_0
    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->templateString:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 357
    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getUpdatedData()Ljava/lang/String;
    .locals 1

    monitor-enter p0

    .line 369
    :try_start_0
    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->dataString:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->serverRsp:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 370
    invoke-virtual {p0}, Lcom/tencent/sonic/sdk/SonicServer;->separateTemplateAndData()V

    .line 372
    :cond_0
    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->dataString:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 368
    monitor-exit p0

    throw v0
.end method

.method public onClose(ZLjava/io/ByteArrayOutputStream;)V
    .locals 5

    .line 457
    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->serverRsp:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 459
    :try_start_0
    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->session:Lcom/tencent/sonic/sdk/SonicSession;

    invoke-virtual {v0}, Lcom/tencent/sonic/sdk/SonicSession;->getCharsetFromHeaders()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->serverRsp:Ljava/lang/String;

    .line 460
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    const-string v0, "SonicSdk_SonicServer"

    const/4 v1, 0x6

    .line 462
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "session("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/tencent/sonic/sdk/SonicServer;->session:Lcom/tencent/sonic/sdk/SonicSession;

    iget-wide v3, v3, Lcom/tencent/sonic/sdk/SonicSession;->sId:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "), onClose error:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "."

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, v1, p2}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 465
    :cond_0
    :goto_0
    iget-object p2, p0, Lcom/tencent/sonic/sdk/SonicServer;->session:Lcom/tencent/sonic/sdk/SonicSession;

    invoke-virtual {p2, p0, p1}, Lcom/tencent/sonic/sdk/SonicSession;->onServerClosed(Lcom/tencent/sonic/sdk/SonicServer;Z)V

    return-void
.end method

.method protected separateTemplateAndData()V
    .locals 7

    .line 412
    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->serverRsp:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 413
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 414
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 416
    iget-object v2, p0, Lcom/tencent/sonic/sdk/SonicServer;->session:Lcom/tencent/sonic/sdk/SonicSession;

    iget-object v2, v2, Lcom/tencent/sonic/sdk/SonicSession;->id:Ljava/lang/String;

    iget-object v3, p0, Lcom/tencent/sonic/sdk/SonicServer;->serverRsp:Ljava/lang/String;

    invoke-static {v2, v3, v0, v1}, Lcom/tencent/sonic/sdk/SonicUtils;->separateTemplateAndData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 417
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->templateString:Ljava/lang/String;

    .line 418
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v3

    :goto_0
    const-string v1, "eTag"

    .line 421
    invoke-virtual {p0, v1}, Lcom/tencent/sonic/sdk/SonicServer;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "template-tag"

    .line 422
    invoke-virtual {p0, v2}, Lcom/tencent/sonic/sdk/SonicServer;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 424
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_1

    .line 425
    iget-object v1, p0, Lcom/tencent/sonic/sdk/SonicServer;->serverRsp:Ljava/lang/String;

    invoke-static {v1}, Lcom/tencent/sonic/sdk/SonicUtils;->getSHA1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v1, "eTag"

    .line 426
    new-array v4, v6, [Ljava/lang/String;

    aput-object v3, v4, v5

    invoke-direct {p0, v1, v4}, Lcom/tencent/sonic/sdk/SonicServer;->addResponseHeaderFields(Ljava/lang/String;[Ljava/lang/String;)V

    const-string v1, "sonic-html-sha1"

    .line 427
    new-array v4, v6, [Ljava/lang/String;

    aput-object v3, v4, v5

    invoke-direct {p0, v1, v4}, Lcom/tencent/sonic/sdk/SonicServer;->addResponseHeaderFields(Ljava/lang/String;[Ljava/lang/String;)V

    move-object v1, v3

    .line 430
    :cond_1
    iget-object v4, p0, Lcom/tencent/sonic/sdk/SonicServer;->templateString:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 431
    iget-object v2, p0, Lcom/tencent/sonic/sdk/SonicServer;->serverRsp:Ljava/lang/String;

    iput-object v2, p0, Lcom/tencent/sonic/sdk/SonicServer;->templateString:Ljava/lang/String;

    const-string v2, "template-tag"

    .line 432
    new-array v4, v6, [Ljava/lang/String;

    aput-object v1, v4, v5

    invoke-direct {p0, v2, v4}, Lcom/tencent/sonic/sdk/SonicServer;->addResponseHeaderFields(Ljava/lang/String;[Ljava/lang/String;)V

    goto :goto_1

    .line 433
    :cond_2
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "template-tag"

    .line 434
    new-array v2, v6, [Ljava/lang/String;

    iget-object v4, p0, Lcom/tencent/sonic/sdk/SonicServer;->templateString:Ljava/lang/String;

    invoke-static {v4}, Lcom/tencent/sonic/sdk/SonicUtils;->getSHA1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v5

    invoke-direct {p0, v1, v2}, Lcom/tencent/sonic/sdk/SonicServer;->addResponseHeaderFields(Ljava/lang/String;[Ljava/lang/String;)V

    .line 437
    :cond_3
    :goto_1
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 439
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "data"

    .line 440
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 441
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 442
    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->serverRsp:Ljava/lang/String;

    invoke-static {v0}, Lcom/tencent/sonic/sdk/SonicUtils;->getSHA1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "sonic-html-sha1"

    .line 443
    new-array v3, v6, [Ljava/lang/String;

    aput-object v0, v3, v5

    invoke-direct {p0, v2, v3}, Lcom/tencent/sonic/sdk/SonicServer;->addResponseHeaderFields(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_4
    const-string v0, "html-sha1"

    const-string v2, "sonic-html-sha1"

    .line 445
    invoke-virtual {p0, v2}, Lcom/tencent/sonic/sdk/SonicServer;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "template-tag"

    const-string v2, "template-tag"

    .line 446
    invoke-virtual {p0, v2}, Lcom/tencent/sonic/sdk/SonicServer;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 447
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/sonic/sdk/SonicServer;->dataString:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    const-string v1, "SonicSdk_SonicServer"

    const/4 v2, 0x6

    .line 449
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "session("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/tencent/sonic/sdk/SonicServer;->session:Lcom/tencent/sonic/sdk/SonicSession;

    iget-wide v4, v4, Lcom/tencent/sonic/sdk/SonicSession;->sId:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ") parse server response data error:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "."

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v2, v0}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    :cond_5
    :goto_2
    return-void
.end method

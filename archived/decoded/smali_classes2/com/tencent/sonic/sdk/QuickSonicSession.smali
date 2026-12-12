.class public Lcom/tencent/sonic/sdk/QuickSonicSession;
.super Lcom/tencent/sonic/sdk/SonicSession;
.source "QuickSonicSession.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# static fields
.field private static final CLIENT_CORE_MSG_BEGIN:I = 0x4

.field private static final CLIENT_CORE_MSG_CONNECTION_ERROR:I = 0x9

.field private static final CLIENT_CORE_MSG_DATA_UPDATE:I = 0x7

.field private static final CLIENT_CORE_MSG_END:I = 0xb

.field private static final CLIENT_CORE_MSG_FIRST_LOAD:I = 0x6

.field private static final CLIENT_CORE_MSG_PRE_LOAD:I = 0x5

.field private static final CLIENT_CORE_MSG_SERVICE_UNAVAILABLE:I = 0xa

.field private static final CLIENT_CORE_MSG_TEMPLATE_CHANGE:I = 0x8

.field private static final FIRST_LOAD_NO_DATA:I = 0x1

.field private static final FIRST_LOAD_WITH_DATA:I = 0x2

.field private static final PRE_LOAD_NO_CACHE:I = 0x1

.field private static final PRE_LOAD_WITH_CACHE:I = 0x2

.field private static final TAG:Ljava/lang/String; = "SonicSdk_QuickSonicSession"

.field private static final TEMPLATE_CHANGE_REFRESH:I = 0x1


# instance fields
.field private pendingClientCoreMessage:Landroid/os/Message;

.field private final wasLoadDataInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final wasLoadUrlInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/tencent/sonic/sdk/SonicSessionConfig;)V
    .locals 0

    .line 145
    invoke-direct {p0, p1, p2, p3}, Lcom/tencent/sonic/sdk/SonicSession;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/tencent/sonic/sdk/SonicSessionConfig;)V

    .line 136
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->wasLoadUrlInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 141
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->wasLoadDataInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method private handleClientCoreMessage_ConnectionError(Landroid/os/Message;)V
    .locals 2

    .line 208
    iget-object p1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->wasLoadUrlInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x4

    .line 209
    invoke-static {p1}, Lcom/tencent/sonic/sdk/SonicUtils;->shouldLog(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "SonicSdk_QuickSonicSession"

    const-string v1, "handleClientCoreMessage_ConnectionError: load src url."

    .line 210
    invoke-static {v0, p1, v1}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 212
    :cond_0
    iget-object p1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sessionClient:Lcom/tencent/sonic/sdk/SonicSessionClient;

    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->srcUrl:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/tencent/sonic/sdk/SonicSessionClient;->loadUrl(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_1
    return-void
.end method

.method private handleClientCoreMessage_DataUpdate(Landroid/os/Message;)V
    .locals 11

    .line 312
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Ljava/lang/String;

    .line 313
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "_diff_data_"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 314
    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->wasLoadDataInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const/16 v8, 0x130

    const/4 v1, 0x1

    const/4 v2, 0x4

    const/16 v9, 0xc8

    if-eqz v0, :cond_1

    .line 315
    iput-object p1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->pendingDiffData:Ljava/lang/String;

    .line 316
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "SonicSdk_QuickSonicSession"

    const-string v0, "handleClientCoreMessage_DataUpdate:try to notify web callback."

    .line 317
    invoke-static {p1, v2, v0}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 318
    invoke-virtual {p0, v9, v9, v1}, Lcom/tencent/sonic/sdk/QuickSonicSession;->setResult(IIZ)V

    goto :goto_0

    :cond_0
    const-string p1, "SonicSdk_QuickSonicSession"

    const-string v0, "handleClientCoreMessage_DataUpdate:diffData is null, cache-offline = store , do not refresh."

    .line 320
    invoke-static {p1, v2, v0}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 321
    invoke-virtual {p0, v9, v8, v1}, Lcom/tencent/sonic/sdk/QuickSonicSession;->setResult(IIZ)V

    :goto_0
    return-void

    .line 325
    :cond_1
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 v0, 0x0

    const/4 v10, 0x0

    if-nez p1, :cond_3

    const-string p1, "SonicSdk_QuickSonicSession"

    .line 326
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleClientCoreMessage_DataUpdate:oh yeah data update hit 304, now clear pending data ->"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->pendingDiffData:Ljava/lang/String;

    if-eqz v5, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v2, v1}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 327
    iput-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->pendingDiffData:Ljava/lang/String;

    .line 328
    iget-object v1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sessionClient:Lcom/tencent/sonic/sdk/SonicSessionClient;

    iget-object v2, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->srcUrl:Ljava/lang/String;

    const-string v4, "text/html"

    invoke-virtual {p0}, Lcom/tencent/sonic/sdk/QuickSonicSession;->getCharsetFromHeaders()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->srcUrl:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/tencent/sonic/sdk/QuickSonicSession;->getHeaders()Ljava/util/HashMap;

    move-result-object v7

    invoke-virtual/range {v1 .. v7}, Lcom/tencent/sonic/sdk/SonicSessionClient;->loadDataWithBaseUrlAndHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V

    .line 329
    invoke-virtual {p0, v9, v8, v10}, Lcom/tencent/sonic/sdk/QuickSonicSession;->setResult(IIZ)V

    return-void

    :cond_3
    const-string p1, "SonicSdk_QuickSonicSession"

    const/4 v1, 0x6

    const-string v2, "handleClientCoreMessage_DataUpdate error:call load url."

    .line 333
    invoke-static {p1, v1, v2}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 334
    iget-object p1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sessionClient:Lcom/tencent/sonic/sdk/SonicSessionClient;

    iget-object v1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->srcUrl:Ljava/lang/String;

    invoke-virtual {p1, v1, v0}, Lcom/tencent/sonic/sdk/SonicSessionClient;->loadUrl(Ljava/lang/String;Landroid/os/Bundle;)V

    const/16 p1, 0x3e8

    .line 335
    invoke-virtual {p0, v9, p1, v10}, Lcom/tencent/sonic/sdk/QuickSonicSession;->setResult(IIZ)V

    return-void
.end method

.method private handleClientCoreMessage_FirstLoad(Landroid/os/Message;)V
    .locals 12

    .line 276
    iget v0, p1, Landroid/os/Message;->arg1:I

    const/4 v1, 0x4

    const/4 v2, 0x1

    const/16 v3, 0x3e8

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 287
    :pswitch_0
    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->wasLoadUrlInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "SonicSdk_QuickSonicSession"

    .line 288
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "session("

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ") handleClientCoreMessage_FirstLoad:oh yeah, first load hit 304."

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 289
    iget-object v5, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sessionClient:Lcom/tencent/sonic/sdk/SonicSessionClient;

    iget-object v6, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->srcUrl:Ljava/lang/String;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v7, p1

    check-cast v7, Ljava/lang/String;

    const-string v8, "text/html"

    .line 290
    invoke-virtual {p0}, Lcom/tencent/sonic/sdk/QuickSonicSession;->getCharsetFromHeaders()Ljava/lang/String;

    move-result-object v9

    iget-object v10, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->srcUrl:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/tencent/sonic/sdk/QuickSonicSession;->getHeaders()Ljava/util/HashMap;

    move-result-object v11

    .line 289
    invoke-virtual/range {v5 .. v11}, Lcom/tencent/sonic/sdk/SonicSessionClient;->loadDataWithBaseUrlAndHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V

    const/16 p1, 0x130

    .line 291
    invoke-virtual {p0, v3, p1, v4}, Lcom/tencent/sonic/sdk/QuickSonicSession;->setResult(IIZ)V

    goto :goto_0

    :cond_0
    const-string p1, "SonicSdk_QuickSonicSession"

    .line 293
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "session("

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ") FIRST_LOAD_WITH_DATA load url was invoked."

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v1, v0}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 294
    invoke-virtual {p0, v3, v3, v2}, Lcom/tencent/sonic/sdk/QuickSonicSession;->setResult(IIZ)V

    goto :goto_0

    .line 278
    :pswitch_1
    iget-object p1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->wasInterceptInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "SonicSdk_QuickSonicSession"

    .line 279
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "session("

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ") handleClientCoreMessage_FirstLoad:FIRST_LOAD_NO_DATA."

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v1, v0}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 280
    invoke-virtual {p0, v3, v3, v2}, Lcom/tencent/sonic/sdk/QuickSonicSession;->setResult(IIZ)V

    goto :goto_0

    :cond_1
    const-string p1, "SonicSdk_QuickSonicSession"

    const/4 v0, 0x6

    .line 282
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "session("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ") handleClientCoreMessage_FirstLoad:url was not invoked."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private handleClientCoreMessage_PreLoad(Landroid/os/Message;)V
    .locals 7

    .line 239
    iget v0, p1, Landroid/os/Message;->arg1:I

    const/4 v1, 0x6

    const/4 v2, 0x4

    const/4 v3, 0x1

    const/4 v4, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 250
    :pswitch_0
    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->wasLoadDataInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v4, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "SonicSdk_QuickSonicSession"

    .line 251
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "session("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ") handleClientCoreMessage_PreLoad:PRE_LOAD_WITH_CACHE load data."

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v2, v1}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 252
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, Ljava/lang/String;

    .line 253
    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sessionClient:Lcom/tencent/sonic/sdk/SonicSessionClient;

    iget-object v1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->srcUrl:Ljava/lang/String;

    const-string v3, "text/html"

    sget-object v4, Lcom/tencent/sonic/sdk/SonicUtils;->DEFAULT_CHARSET:Ljava/lang/String;

    iget-object v5, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->srcUrl:Ljava/lang/String;

    .line 254
    invoke-virtual {p0}, Lcom/tencent/sonic/sdk/QuickSonicSession;->getCacheHeaders()Ljava/util/HashMap;

    move-result-object v6

    .line 253
    invoke-virtual/range {v0 .. v6}, Lcom/tencent/sonic/sdk/SonicSessionClient;->loadDataWithBaseUrlAndHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V

    goto :goto_0

    :cond_0
    const-string p1, "SonicSdk_QuickSonicSession"

    .line 256
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "session("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ") handleClientCoreMessage_PreLoad:wasLoadDataInvoked = true."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v1, v0}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_0

    .line 241
    :pswitch_1
    iget-object p1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->wasLoadUrlInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v4, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "SonicSdk_QuickSonicSession"

    .line 242
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "session("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ") handleClientCoreMessage_PreLoad:PRE_LOAD_NO_CACHE load url."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v2, v0}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 243
    iget-object p1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sessionClient:Lcom/tencent/sonic/sdk/SonicSessionClient;

    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->srcUrl:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/tencent/sonic/sdk/SonicSessionClient;->loadUrl(Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_0

    :cond_1
    const-string p1, "SonicSdk_QuickSonicSession"

    .line 245
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "session("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ") handleClientCoreMessage_PreLoad:wasLoadUrlInvoked = true."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v1, v0}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private handleClientCoreMessage_ServiceUnavailable(Landroid/os/Message;)V
    .locals 2

    .line 223
    iget-object p1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->wasLoadUrlInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x4

    .line 224
    invoke-static {p1}, Lcom/tencent/sonic/sdk/SonicUtils;->shouldLog(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "SonicSdk_QuickSonicSession"

    const-string v1, "handleClientCoreMessage_ServiceUnavailable:load src url."

    .line 225
    invoke-static {v0, p1, v1}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 227
    :cond_0
    iget-object p1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sessionClient:Lcom/tencent/sonic/sdk/SonicSessionClient;

    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->srcUrl:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/tencent/sonic/sdk/SonicSessionClient;->loadUrl(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_1
    return-void
.end method

.method private handleClientCoreMessage_TemplateChange(Landroid/os/Message;)V
    .locals 14

    const-string v0, "SonicSdk_QuickSonicSession"

    .line 349
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleClientCoreMessage_TemplateChange wasLoadDataInvoked = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->wasLoadDataInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ",msg arg1 = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    invoke-static {v0, v2, v1}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 351
    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->wasLoadDataInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const/16 v1, 0x130

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0x7d0

    if-eqz v0, :cond_3

    .line 352
    iget v0, p1, Landroid/os/Message;->arg1:I

    const/4 v6, 0x1

    if-ne v6, v0, :cond_2

    .line 353
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v9, p1

    check-cast v9, Ljava/lang/String;

    .line 354
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "SonicSdk_QuickSonicSession"

    .line 355
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleClientCoreMessage_TemplateChange:load url with preload=2, webCallback is null? ->"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->diffDataCallback:Lcom/tencent/sonic/sdk/SonicDiffDataCallback;

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    :goto_0
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v2, v0}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 356
    iget-object p1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sessionClient:Lcom/tencent/sonic/sdk/SonicSessionClient;

    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->srcUrl:Ljava/lang/String;

    invoke-virtual {p1, v0, v3}, Lcom/tencent/sonic/sdk/SonicSessionClient;->loadUrl(Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_1

    :cond_1
    const-string p1, "SonicSdk_QuickSonicSession"

    const-string v0, "handleClientCoreMessage_TemplateChange:load data."

    .line 358
    invoke-static {p1, v2, v0}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 359
    iget-object v7, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sessionClient:Lcom/tencent/sonic/sdk/SonicSessionClient;

    iget-object v8, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->srcUrl:Ljava/lang/String;

    const-string v10, "text/html"

    .line 360
    invoke-virtual {p0}, Lcom/tencent/sonic/sdk/QuickSonicSession;->getCharsetFromHeaders()Ljava/lang/String;

    move-result-object v11

    iget-object v12, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->srcUrl:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/tencent/sonic/sdk/QuickSonicSession;->getHeaders()Ljava/util/HashMap;

    move-result-object v13

    .line 359
    invoke-virtual/range {v7 .. v13}, Lcom/tencent/sonic/sdk/SonicSessionClient;->loadDataWithBaseUrlAndHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V

    .line 362
    :goto_1
    invoke-virtual {p0, v5, v5, v4}, Lcom/tencent/sonic/sdk/QuickSonicSession;->setResult(IIZ)V

    goto :goto_2

    :cond_2
    const-string p1, "SonicSdk_QuickSonicSession"

    const-string v0, "handleClientCoreMessage_TemplateChange:not refresh."

    .line 364
    invoke-static {p1, v2, v0}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 365
    invoke-virtual {p0, v5, v1, v6}, Lcom/tencent/sonic/sdk/QuickSonicSession;->setResult(IIZ)V

    goto :goto_2

    :cond_3
    const-string v0, "SonicSdk_QuickSonicSession"

    const-string v6, "handleClientCoreMessage_TemplateChange:oh yeah template change hit 304."

    .line 368
    invoke-static {v0, v2, v6}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 369
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 370
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v8, p1

    check-cast v8, Ljava/lang/String;

    .line 371
    iget-object v6, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sessionClient:Lcom/tencent/sonic/sdk/SonicSessionClient;

    iget-object v7, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->srcUrl:Ljava/lang/String;

    const-string v9, "text/html"

    .line 372
    invoke-virtual {p0}, Lcom/tencent/sonic/sdk/QuickSonicSession;->getCharsetFromHeaders()Ljava/lang/String;

    move-result-object v10

    iget-object v11, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->srcUrl:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/tencent/sonic/sdk/QuickSonicSession;->getHeaders()Ljava/util/HashMap;

    move-result-object v12

    .line 371
    invoke-virtual/range {v6 .. v12}, Lcom/tencent/sonic/sdk/SonicSessionClient;->loadDataWithBaseUrlAndHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V

    .line 373
    invoke-virtual {p0, v5, v1, v4}, Lcom/tencent/sonic/sdk/QuickSonicSession;->setResult(IIZ)V

    goto :goto_2

    :cond_4
    const-string p1, "SonicSdk_QuickSonicSession"

    const/4 v0, 0x6

    const-string v1, "handleClientCoreMessage_TemplateChange error:call load url."

    .line 375
    invoke-static {p1, v0, v1}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 376
    iget-object p1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sessionClient:Lcom/tencent/sonic/sdk/SonicSessionClient;

    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->srcUrl:Ljava/lang/String;

    invoke-virtual {p1, v0, v3}, Lcom/tencent/sonic/sdk/SonicSessionClient;->loadUrl(Ljava/lang/String;Landroid/os/Bundle;)V

    const/16 p1, 0x3e8

    .line 377
    invoke-virtual {p0, v5, p1, v4}, Lcom/tencent/sonic/sdk/QuickSonicSession;->setResult(IIZ)V

    .line 380
    :goto_2
    iput-object v3, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->diffDataCallback:Lcom/tencent/sonic/sdk/SonicDiffDataCallback;

    .line 381
    iget-object p1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->mainHandler:Landroid/os/Handler;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method


# virtual methods
.method protected clearSessionData()V
    .locals 1

    .line 772
    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->pendingClientCoreMessage:Landroid/os/Message;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 773
    iput-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->pendingClientCoreMessage:Landroid/os/Message;

    :cond_0
    return-void
.end method

.method protected handleFlow_DataUpdate(Ljava/lang/String;)V
    .locals 20

    move-object/from16 v1, p0

    const-string v0, "SonicSdk_QuickSonicSession"

    .line 656
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "session("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ") handleFlow_DataUpdate: start."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    invoke-static {v0, v3, v2}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    const/4 v2, 0x6

    .line 661
    :try_start_0
    invoke-static/range {p1 .. p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v4, 0x0

    const/4 v6, 0x1

    if-eqz v0, :cond_0

    .line 662
    iget-object v0, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->server:Lcom/tencent/sonic/sdk/SonicServer;

    invoke-virtual {v0, v6}, Lcom/tencent/sonic/sdk/SonicServer;->getResponseData(Z)Ljava/lang/String;

    move-result-object v0

    const/4 v7, 0x0

    goto :goto_0

    .line 664
    :cond_0
    iget-object v0, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->server:Lcom/tencent/sonic/sdk/SonicServer;

    invoke-virtual {v0, v4}, Lcom/tencent/sonic/sdk/SonicServer;->getResponseData(Z)Ljava/lang/String;

    move-result-object v0

    move-object v7, v0

    move-object/from16 v0, p1

    .line 667
    :goto_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_1

    const-string v0, "SonicSdk_QuickSonicSession"

    const-string v3, "handleFlow_DataUpdate:getResponseData error."

    .line 668
    invoke-static {v0, v2, v3}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    return-void

    .line 673
    :cond_1
    iget-object v8, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->server:Lcom/tencent/sonic/sdk/SonicServer;

    const-string v9, "eTag"

    invoke-virtual {v8, v9}, Lcom/tencent/sonic/sdk/SonicServer;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 674
    iget-object v8, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->server:Lcom/tencent/sonic/sdk/SonicServer;

    const-string v9, "template-tag"

    invoke-virtual {v8, v9}, Lcom/tencent/sonic/sdk/SonicServer;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 676
    iget-object v8, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->server:Lcom/tencent/sonic/sdk/SonicServer;

    const-string v9, "cache-offline"

    invoke-virtual {v8, v9}, Lcom/tencent/sonic/sdk/SonicServer;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 678
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    .line 679
    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v14, "data"

    .line 680
    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v14

    const-string v15, "html-sha1"

    .line 681
    invoke-virtual {v13, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 683
    iget-object v15, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->id:Ljava/lang/String;

    invoke-static {v15, v14}, Lcom/tencent/sonic/sdk/SonicUtils;->getDiffData(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v15

    .line 685
    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    if-eqz v15, :cond_2

    const-string v5, "_diff_data_"

    .line 687
    invoke-virtual {v15}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    const-string v5, "SonicSdk_QuickSonicSession"

    const-string v6, "handleFlow_DataUpdate:getDiffData error."

    .line 689
    invoke-static {v5, v2, v6}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 690
    invoke-static {}, Lcom/tencent/sonic/sdk/SonicEngine;->getInstance()Lcom/tencent/sonic/sdk/SonicEngine;

    move-result-object v5

    invoke-virtual {v5}, Lcom/tencent/sonic/sdk/SonicEngine;->getRuntime()Lcom/tencent/sonic/sdk/SonicRuntime;

    move-result-object v5

    iget-object v6, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->sessionClient:Lcom/tencent/sonic/sdk/SonicSessionClient;

    iget-object v2, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->srcUrl:Ljava/lang/String;

    const/16 v3, -0x3ee

    invoke-virtual {v5, v6, v2, v3}, Lcom/tencent/sonic/sdk/SonicRuntime;->notifyError(Lcom/tencent/sonic/sdk/SonicSessionClient;Ljava/lang/String;I)V

    :goto_1
    const/4 v2, 0x3

    .line 692
    invoke-static {v2}, Lcom/tencent/sonic/sdk/SonicUtils;->shouldLog(I)Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v3, "SonicSdk_QuickSonicSession"

    .line 693
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleFlow_DataUpdate:getDiffData cost "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    const/4 v6, 0x0

    sub-long v9, v18, v9

    invoke-virtual {v5, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, " ms."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v2, v5}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 697
    :cond_3
    iget-object v3, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->wasLoadDataInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    const/4 v5, 0x7

    if-eqz v3, :cond_6

    const/4 v3, 0x4

    .line 698
    invoke-static {v3}, Lcom/tencent/sonic/sdk/SonicUtils;->shouldLog(I)Z

    move-result v6

    if-eqz v6, :cond_4

    const-string v6, "SonicSdk_QuickSonicSession"

    const-string v9, "handleFlow_DataUpdate:loadData was invoked, quick notify web data update."

    .line 699
    invoke-static {v6, v3, v9}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 701
    :cond_4
    iget-object v3, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v3, v5}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    const-string v6, "store"

    .line 702
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    .line 703
    invoke-virtual {v3, v4}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 705
    :cond_5
    iget-object v4, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v4, v3}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    const/16 v17, 0x1

    goto :goto_2

    :cond_6
    const/16 v17, 0x0

    .line 709
    :goto_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 710
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 711
    iget-object v6, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->id:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    invoke-static {v6, v14, v13, v7}, Lcom/tencent/sonic/sdk/SonicUtils;->buildHtml(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    .line 714
    :cond_7
    invoke-static {v2}, Lcom/tencent/sonic/sdk/SonicUtils;->shouldLog(I)Z

    move-result v6

    if-eqz v6, :cond_8

    const-string v6, "SonicSdk_QuickSonicSession"

    .line 715
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "handleFlow_DataUpdate:buildHtml cost "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    const/4 v10, 0x0

    sub-long v3, v18, v3

    invoke-virtual {v9, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " ms."

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v2, v3}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 718
    :cond_8
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 719
    invoke-static {}, Lcom/tencent/sonic/sdk/SonicEngine;->getInstance()Lcom/tencent/sonic/sdk/SonicEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/tencent/sonic/sdk/SonicEngine;->getRuntime()Lcom/tencent/sonic/sdk/SonicRuntime;

    move-result-object v2

    iget-object v3, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->sessionClient:Lcom/tencent/sonic/sdk/SonicSessionClient;

    iget-object v4, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->srcUrl:Ljava/lang/String;

    const/16 v6, -0x3f0

    invoke-virtual {v2, v3, v4, v6}, Lcom/tencent/sonic/sdk/SonicRuntime;->notifyError(Lcom/tencent/sonic/sdk/SonicSessionClient;Ljava/lang/String;I)V

    :cond_9
    if-nez v17, :cond_a

    .line 723
    iget-object v2, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->mainHandler:Landroid/os/Handler;

    const/4 v3, 0x5

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeMessages(I)V

    .line 724
    iget-object v2, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v2, v5}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    .line 725
    iput-object v7, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 726
    iget-object v3, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v3, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 729
    :cond_a
    iget-object v2, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->sessionCallbackList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_b
    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    .line 730
    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/tencent/sonic/sdk/SonicSessionCallback;

    if-eqz v3, :cond_b

    .line 732
    invoke-interface {v3, v0}, Lcom/tencent/sonic/sdk/SonicSessionCallback;->onSessionDataUpdated(Ljava/lang/String;)V

    goto :goto_3

    :cond_c
    if-eqz v15, :cond_11

    if-eqz v7, :cond_11

    .line 736
    iget-object v0, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->config:Lcom/tencent/sonic/sdk/SonicSessionConfig;

    iget-boolean v0, v0, Lcom/tencent/sonic/sdk/SonicSessionConfig;->SUPPORT_CACHE_CONTROL:Z

    iget-object v2, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->server:Lcom/tencent/sonic/sdk/SonicServer;

    invoke-virtual {v2}, Lcom/tencent/sonic/sdk/SonicServer;->getResponseHeaderFields()Ljava/util/Map;

    move-result-object v2

    invoke-static {v0, v8, v2}, Lcom/tencent/sonic/sdk/SonicUtils;->needSaveData(ZLjava/lang/String;Ljava/util/Map;)Z

    move-result v0

    if-nez v0, :cond_d

    goto/16 :goto_5

    :cond_d
    const/4 v0, 0x2

    const/4 v2, 0x1

    .line 742
    invoke-virtual {v1, v2, v0, v2}, Lcom/tencent/sonic/sdk/QuickSonicSession;->switchState(IIZ)Z

    .line 744
    invoke-static {}, Ljava/lang/Thread;->yield()V

    .line 746
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 747
    iget-object v0, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->server:Lcom/tencent/sonic/sdk/SonicServer;

    invoke-virtual {v0}, Lcom/tencent/sonic/sdk/SonicServer;->getResponseHeaderFields()Ljava/util/Map;

    move-result-object v0

    .line 749
    iget-object v4, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->sessionCallbackList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_e
    :goto_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/ref/WeakReference;

    .line 750
    invoke-virtual {v5}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/tencent/sonic/sdk/SonicSessionCallback;

    if-eqz v5, :cond_e

    .line 752
    invoke-virtual {v14}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v8, 0x0

    invoke-interface {v5, v7, v8, v6}, Lcom/tencent/sonic/sdk/SonicSessionCallback;->onSessionSaveCache(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 755
    :cond_f
    iget-object v4, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->id:Ljava/lang/String;

    invoke-virtual {v14}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v4, v7, v6, v5, v0}, Lcom/tencent/sonic/sdk/SonicUtils;->saveSessionFiles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move-result v4

    if-eqz v4, :cond_10

    .line 756
    new-instance v4, Ljava/io/File;

    iget-object v5, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->id:Ljava/lang/String;

    invoke-static {v5}, Lcom/tencent/sonic/sdk/SonicFileUtils;->getSonicHtmlPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v14

    .line 757
    iget-object v10, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->id:Ljava/lang/String;

    move-object/from16 v16, v0

    invoke-static/range {v10 .. v16}, Lcom/tencent/sonic/sdk/SonicUtils;->saveSonicData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;)V

    const-string v0, "SonicSdk_QuickSonicSession"

    .line 758
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "session("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ") handleFlow_DataUpdate: finish save session cache, cost "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const/4 v7, 0x0

    sub-long/2addr v5, v2

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " ms."

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    invoke-static {v0, v3, v2}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_6

    :cond_10
    const-string v0, "SonicSdk_QuickSonicSession"

    .line 760
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "session("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ") handleFlow_DataUpdate: save session files fail."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x6

    invoke-static {v0, v3, v2}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 761
    invoke-static {}, Lcom/tencent/sonic/sdk/SonicEngine;->getInstance()Lcom/tencent/sonic/sdk/SonicEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tencent/sonic/sdk/SonicEngine;->getRuntime()Lcom/tencent/sonic/sdk/SonicRuntime;

    move-result-object v0

    iget-object v2, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->sessionClient:Lcom/tencent/sonic/sdk/SonicSessionClient;

    iget-object v3, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->srcUrl:Ljava/lang/String;

    const/16 v4, -0x3ec

    invoke-virtual {v0, v2, v3, v4}, Lcom/tencent/sonic/sdk/SonicRuntime;->notifyError(Lcom/tencent/sonic/sdk/SonicSessionClient;Ljava/lang/String;I)V

    goto :goto_6

    :cond_11
    :goto_5
    const-string v0, "SonicSdk_QuickSonicSession"

    .line 737
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "session("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ") handleFlow_DataUpdate: clean session cache."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    invoke-static {v0, v3, v2}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 738
    iget-object v0, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->id:Ljava/lang/String;

    invoke-static {v0}, Lcom/tencent/sonic/sdk/SonicUtils;->removeSessionCache(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v2, "SonicSdk_QuickSonicSession"

    .line 765
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "session("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, v1, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ") handleFlow_DataUpdate error:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x6

    invoke-static {v2, v3, v0}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    :goto_6
    return-void
.end method

.method protected handleFlow_FirstLoad()V
    .locals 8

    .line 612
    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->server:Lcom/tencent/sonic/sdk/SonicServer;

    iget-object v1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->wasInterceptInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1}, Lcom/tencent/sonic/sdk/SonicServer;->getResponseStream(Ljava/util/concurrent/atomic/AtomicBoolean;)Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->pendingWebResourceStream:Ljava/io/InputStream;

    .line 613
    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->pendingWebResourceStream:Ljava/io/InputStream;

    const/4 v1, 0x6

    if-nez v0, :cond_0

    const-string v0, "SonicSdk_QuickSonicSession"

    .line 614
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "session("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ") handleFlow_FirstLoad error:server.getResponseStream is null!"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    return-void

    .line 618
    :cond_0
    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->server:Lcom/tencent/sonic/sdk/SonicServer;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/tencent/sonic/sdk/SonicServer;->getResponseData(Z)Ljava/lang/String;

    move-result-object v0

    .line 621
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    const-string v4, "SonicSdk_QuickSonicSession"

    .line 622
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "session("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v6, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, ") handleFlow_FirstLoad:hasCompletionData="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, "."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x4

    invoke-static {v4, v6, v5}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 624
    iget-object v4, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->mainHandler:Landroid/os/Handler;

    const/4 v5, 0x5

    invoke-virtual {v4, v5}, Landroid/os/Handler;->removeMessages(I)V

    .line 625
    iget-object v4, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v4, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 626
    iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    const/4 v4, 0x2

    if-eqz v2, :cond_1

    const/4 v5, 0x2

    goto :goto_0

    :cond_1
    const/4 v5, 0x1

    .line 627
    :goto_0
    iput v5, v1, Landroid/os/Message;->arg1:I

    .line 628
    iget-object v5, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v5, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 629
    iget-object v1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sessionCallbackList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/ref/WeakReference;

    .line 630
    invoke-virtual {v5}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/tencent/sonic/sdk/SonicSessionCallback;

    if-eqz v5, :cond_2

    .line 632
    invoke-interface {v5, v0}, Lcom/tencent/sonic/sdk/SonicSessionCallback;->onSessionFirstLoad(Ljava/lang/String;)V

    goto :goto_1

    .line 636
    :cond_3
    iget-object v1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->server:Lcom/tencent/sonic/sdk/SonicServer;

    const-string v5, "cache-offline"

    invoke-virtual {v1, v5}, Lcom/tencent/sonic/sdk/SonicServer;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 637
    iget-object v5, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->config:Lcom/tencent/sonic/sdk/SonicSessionConfig;

    iget-boolean v5, v5, Lcom/tencent/sonic/sdk/SonicSessionConfig;->SUPPORT_CACHE_CONTROL:Z

    iget-object v7, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->server:Lcom/tencent/sonic/sdk/SonicServer;

    invoke-virtual {v7}, Lcom/tencent/sonic/sdk/SonicServer;->getResponseHeaderFields()Ljava/util/Map;

    move-result-object v7

    invoke-static {v5, v1, v7}, Lcom/tencent/sonic/sdk/SonicUtils;->needSaveData(ZLjava/lang/String;Ljava/util/Map;)Z

    move-result v5

    if-eqz v5, :cond_4

    if-eqz v2, :cond_5

    .line 638
    iget-object v1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->wasLoadUrlInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_5

    iget-object v1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->wasInterceptInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_5

    .line 639
    invoke-virtual {p0, v3, v4, v3}, Lcom/tencent/sonic/sdk/QuickSonicSession;->switchState(IIZ)Z

    .line 640
    invoke-virtual {p0, v0}, Lcom/tencent/sonic/sdk/QuickSonicSession;->postTaskToSaveSonicCache(Ljava/lang/String;)V

    goto :goto_2

    :cond_4
    const-string v0, "SonicSdk_QuickSonicSession"

    .line 643
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "session("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ") handleFlow_FirstLoad:offline->"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " , so do not need cache to file."

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v6, v1}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    :cond_5
    :goto_2
    return-void
.end method

.method protected handleFlow_HttpError(I)V
    .locals 2

    .line 494
    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->config:Lcom/tencent/sonic/sdk/SonicSessionConfig;

    iget-boolean v0, v0, Lcom/tencent/sonic/sdk/SonicSessionConfig;->RELOAD_IN_BAD_NETWORK:Z

    if-eqz v0, :cond_0

    .line 495
    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->mainHandler:Landroid/os/Handler;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 496
    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->mainHandler:Landroid/os/Handler;

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 497
    iput p1, v0, Landroid/os/Message;->arg1:I

    .line 498
    iget-object v1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 500
    :cond_0
    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sessionCallbackList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 501
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tencent/sonic/sdk/SonicSessionCallback;

    if-eqz v1, :cond_1

    .line 503
    invoke-interface {v1, p1}, Lcom/tencent/sonic/sdk/SonicSessionCallback;->onSessionHttpError(I)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method protected handleFlow_LoadLocalCache(Ljava/lang/String;)V
    .locals 6

    .line 392
    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->mainHandler:Landroid/os/Handler;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 393
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x2

    .line 394
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 395
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const-string v1, "SonicSdk_QuickSonicSession"

    const/4 v2, 0x4

    .line 397
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "session("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ") runSonicFlow has no cache, do first load flow."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    const/4 v1, 0x1

    .line 398
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 400
    :goto_0
    iget-object v1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 402
    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sessionCallbackList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 403
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tencent/sonic/sdk/SonicSessionCallback;

    if-eqz v1, :cond_1

    .line 405
    invoke-interface {v1, p1}, Lcom/tencent/sonic/sdk/SonicSessionCallback;->onSessionLoadLocalCache(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    return-void
.end method

.method protected handleFlow_ServiceUnavailable()V
    .locals 2

    .line 509
    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->mainHandler:Landroid/os/Handler;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 510
    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->mainHandler:Landroid/os/Handler;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 511
    iget-object v1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method protected handleFlow_TemplateChange(Ljava/lang/String;)V
    .locals 11

    const/4 v0, 0x3

    :try_start_0
    const-string v1, "SonicSdk_QuickSonicSession"

    const-string v2, "handleFlow_TemplateChange."

    const/4 v3, 0x4

    .line 532
    invoke-static {v1, v3, v2}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 534
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 537
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 538
    iget-object p1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->server:Lcom/tencent/sonic/sdk/SonicServer;

    iget-object v4, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->wasOnPageFinishInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v4}, Lcom/tencent/sonic/sdk/SonicServer;->getResponseStream(Ljava/util/concurrent/atomic/AtomicBoolean;)Ljava/io/InputStream;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->pendingWebResourceStream:Ljava/io/InputStream;

    .line 539
    iget-object p1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->pendingWebResourceStream:Ljava/io/InputStream;

    if-nez p1, :cond_0

    const-string p1, "SonicSdk_QuickSonicSession"

    const/4 v1, 0x6

    .line 540
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "session("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ") handleFlow_TemplateChange error:server.getResponseStream = null!"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v1, v2}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    return-void

    .line 544
    :cond_0
    iget-object p1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->server:Lcom/tencent/sonic/sdk/SonicServer;

    iget-object v4, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->clientIsReload:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v4

    invoke-virtual {p1, v4}, Lcom/tencent/sonic/sdk/SonicServer;->getResponseData(Z)Ljava/lang/String;

    move-result-object p1

    .line 547
    :cond_1
    iget-object v4, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->server:Lcom/tencent/sonic/sdk/SonicServer;

    const-string v5, "cache-offline"

    invoke-virtual {v4, v5}, Lcom/tencent/sonic/sdk/SonicServer;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 549
    iget-object v5, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->clientIsReload:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v5

    const/4 v6, 0x1

    if-nez v5, :cond_3

    .line 551
    iget-object v5, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->mainHandler:Landroid/os/Handler;

    const/4 v7, 0x5

    invoke-virtual {v5, v7}, Landroid/os/Handler;->removeMessages(I)V

    .line 552
    iget-object v5, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->mainHandler:Landroid/os/Handler;

    const/16 v7, 0x8

    invoke-virtual {v5, v7}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v5

    .line 553
    iput-object p1, v5, Landroid/os/Message;->obj:Ljava/lang/Object;

    const-string v7, "store"

    .line 554
    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    .line 555
    iput v6, v5, Landroid/os/Message;->arg1:I

    .line 557
    :cond_2
    iget-object v7, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v7, v5}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 559
    :cond_3
    iget-object v5, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v5, v6}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v5

    const/16 v7, 0x7d0

    .line 560
    iput v7, v5, Landroid/os/Message;->arg1:I

    .line 561
    iput v7, v5, Landroid/os/Message;->arg2:I

    .line 562
    iget-object v7, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v7, v5}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 565
    :goto_0
    iget-object v5, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sessionCallbackList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v5}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_4
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/ref/WeakReference;

    .line 566
    invoke-virtual {v7}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/tencent/sonic/sdk/SonicSessionCallback;

    if-eqz v7, :cond_4

    .line 568
    invoke-interface {v7, p1}, Lcom/tencent/sonic/sdk/SonicSessionCallback;->onSessionTemplateChanged(Ljava/lang/String;)V

    goto :goto_1

    .line 572
    :cond_5
    invoke-static {v0}, Lcom/tencent/sonic/sdk/SonicUtils;->shouldLog(I)Z

    move-result v5

    if-eqz v5, :cond_6

    const-string v5, "SonicSdk_QuickSonicSession"

    .line 573
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "session("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v8, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, ") read byte stream cost "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    const/4 v10, 0x0

    sub-long/2addr v8, v1

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " ms, wasInterceptInvoked: "

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->wasInterceptInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v0, v1}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 577
    :cond_6
    iget-object v1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->config:Lcom/tencent/sonic/sdk/SonicSessionConfig;

    iget-boolean v1, v1, Lcom/tencent/sonic/sdk/SonicSessionConfig;->SUPPORT_CACHE_CONTROL:Z

    iget-object v2, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->server:Lcom/tencent/sonic/sdk/SonicServer;

    invoke-virtual {v2}, Lcom/tencent/sonic/sdk/SonicServer;->getResponseHeaderFields()Ljava/util/Map;

    move-result-object v2

    invoke-static {v1, v4, v2}, Lcom/tencent/sonic/sdk/SonicUtils;->needSaveData(ZLjava/lang/String;Ljava/util/Map;)Z

    move-result v1

    if-eqz v1, :cond_7

    const/4 v1, 0x2

    .line 578
    invoke-virtual {p0, v6, v1, v6}, Lcom/tencent/sonic/sdk/QuickSonicSession;->switchState(IIZ)Z

    .line 579
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9

    .line 580
    invoke-virtual {p0, p1}, Lcom/tencent/sonic/sdk/QuickSonicSession;->postTaskToSaveSonicCache(Ljava/lang/String;)V

    goto :goto_2

    :cond_7
    const-string p1, "false"

    .line 582
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 583
    iget-object p1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->id:Ljava/lang/String;

    invoke-static {p1}, Lcom/tencent/sonic/sdk/SonicUtils;->removeSessionCache(Ljava/lang/String;)V

    const-string p1, "SonicSdk_QuickSonicSession"

    const-string v1, "handleClientCoreMessage_TemplateChange:offline mode is \'false\', so clean cache."

    .line 584
    invoke-static {p1, v3, v1}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_2

    :cond_8
    const-string p1, "SonicSdk_QuickSonicSession"

    .line 586
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "session("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ") handleFlow_TemplateChange:offline->"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " , so do not need cache to file."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v3, v1}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    const-string v1, "SonicSdk_QuickSonicSession"

    .line 590
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "session("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ") handleFlow_TemplateChange error:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, v0, p1}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    :cond_9
    :goto_2
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)Z
    .locals 6

    .line 152
    invoke-super {p0, p1}, Lcom/tencent/sonic/sdk/SonicSession;->handleMessage(Landroid/os/Message;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 156
    :cond_0
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x4

    if-ge v2, v0, :cond_1

    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v3, 0xb

    if-ge v0, v3, :cond_1

    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->clientIsReady:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    .line 157
    invoke-static {p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->pendingClientCoreMessage:Landroid/os/Message;

    const-string v0, "SonicSdk_QuickSonicSession"

    .line 158
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "session("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ") handleMessage: client not ready, core msg = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "."

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v2, p1}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    return v1

    .line 162
    :cond_1
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    const/4 v0, 0x3

    .line 191
    invoke-static {v0}, Lcom/tencent/sonic/sdk/SonicUtils;->shouldLog(I)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "SonicSdk_QuickSonicSession"

    .line 192
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "session("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ") can not  recognize refresh type: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, v0, p1}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_1

    .line 173
    :pswitch_1
    invoke-direct {p0, p1}, Lcom/tencent/sonic/sdk/QuickSonicSession;->handleClientCoreMessage_ServiceUnavailable(Landroid/os/Message;)V

    goto :goto_0

    .line 170
    :pswitch_2
    invoke-direct {p0, p1}, Lcom/tencent/sonic/sdk/QuickSonicSession;->handleClientCoreMessage_ConnectionError(Landroid/os/Message;)V

    goto :goto_0

    .line 179
    :pswitch_3
    invoke-direct {p0, p1}, Lcom/tencent/sonic/sdk/QuickSonicSession;->handleClientCoreMessage_TemplateChange(Landroid/os/Message;)V

    goto :goto_0

    .line 176
    :pswitch_4
    invoke-direct {p0, p1}, Lcom/tencent/sonic/sdk/QuickSonicSession;->handleClientCoreMessage_DataUpdate(Landroid/os/Message;)V

    goto :goto_0

    .line 167
    :pswitch_5
    invoke-direct {p0, p1}, Lcom/tencent/sonic/sdk/QuickSonicSession;->handleClientCoreMessage_FirstLoad(Landroid/os/Message;)V

    goto :goto_0

    .line 164
    :pswitch_6
    invoke-direct {p0, p1}, Lcom/tencent/sonic/sdk/QuickSonicSession;->handleClientCoreMessage_PreLoad(Landroid/os/Message;)V

    goto :goto_0

    .line 185
    :pswitch_7
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/tencent/sonic/sdk/SonicDiffDataCallback;

    iput-object p1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->diffDataCallback:Lcom/tencent/sonic/sdk/SonicDiffDataCallback;

    .line 186
    iget p1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->srcResultCode:I

    iget v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->finalResultCode:I

    invoke-virtual {p0, p1, v0, v1}, Lcom/tencent/sonic/sdk/QuickSonicSession;->setResult(IIZ)V

    goto :goto_0

    .line 182
    :pswitch_8
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {p0, v0, p1, v1}, Lcom/tencent/sonic/sdk/QuickSonicSession;->setResult(IIZ)V

    :goto_0
    return v1

    :cond_2
    :goto_1
    const/4 p1, 0x0

    return p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_0
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public onClientReady()Z
    .locals 7

    .line 427
    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->clientIsReady:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "SonicSdk_QuickSonicSession"

    const/4 v3, 0x4

    .line 428
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "session("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ") onClientReady: have pending client core message ? -> "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->pendingClientCoreMessage:Landroid/os/Message;

    if-eqz v5, :cond_0

    const/4 v2, 0x1

    :cond_0
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "."

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v3, v2}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 429
    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->pendingClientCoreMessage:Landroid/os/Message;

    if-eqz v0, :cond_1

    .line 430
    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->pendingClientCoreMessage:Landroid/os/Message;

    const/4 v2, 0x0

    .line 431
    iput-object v2, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->pendingClientCoreMessage:Landroid/os/Message;

    .line 432
    invoke-virtual {p0, v0}, Lcom/tencent/sonic/sdk/QuickSonicSession;->handleMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 433
    :cond_1
    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sessionState:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-nez v0, :cond_2

    .line 434
    invoke-virtual {p0}, Lcom/tencent/sonic/sdk/QuickSonicSession;->start()V

    :cond_2
    :goto_0
    return v1

    :cond_3
    return v2
.end method

.method protected onRequestResource(Ljava/lang/String;)Ljava/lang/Object;
    .locals 12

    .line 442
    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->wasInterceptInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_9

    invoke-virtual {p0, p1}, Lcom/tencent/sonic/sdk/QuickSonicSession;->isMatchCurrentUrl(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 446
    :cond_0
    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->wasInterceptInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    const/4 v4, 0x6

    if-nez v0, :cond_1

    const-string v0, "SonicSdk_QuickSonicSession"

    .line 447
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "session("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ")  onClientRequestResource error:Intercept was already invoked, url = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v4, p1}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    return-object v1

    :cond_1
    const/4 v0, 0x3

    .line 451
    invoke-static {v0}, Lcom/tencent/sonic/sdk/SonicUtils;->shouldLog(I)Z

    move-result v5

    if-eqz v5, :cond_2

    const-string v5, "SonicSdk_QuickSonicSession"

    .line 452
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "session("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v7, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, ")  onClientRequestResource:url = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, v0, p1}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 455
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 456
    iget-object p1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sessionState:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p1

    const/4 v7, 0x4

    if-ne p1, v3, :cond_4

    .line 457
    iget-object p1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sessionState:Ljava/util/concurrent/atomic/AtomicInteger;

    monitor-enter p1

    .line 459
    :try_start_0
    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sessionState:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-ne v0, v3, :cond_3

    const-string v0, "SonicSdk_QuickSonicSession"

    .line 460
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "session("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v9, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, ") now wait for pendingWebResourceStream!"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v7, v8}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 461
    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sessionState:Ljava/util/concurrent/atomic/AtomicInteger;

    const-wide/16 v8, 0x7530

    invoke-virtual {v0, v8, v9}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v0

    :try_start_1
    const-string v8, "SonicSdk_QuickSonicSession"

    .line 464
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "session("

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v10, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v9, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v10, ") wait for pendingWebResourceStream failed"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v4, v0}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 466
    :cond_3
    :goto_0
    monitor-exit p1

    goto :goto_2

    :goto_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 468
    :cond_4
    invoke-static {v0}, Lcom/tencent/sonic/sdk/SonicUtils;->shouldLog(I)Z

    move-result p1

    if-eqz p1, :cond_5

    const-string p1, "SonicSdk_QuickSonicSession"

    .line 469
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "session("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v9, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, ") is not in running state: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sessionState:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {p1, v0, v8}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    :cond_5
    :goto_2
    const-string p1, "SonicSdk_QuickSonicSession"

    .line 473
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "session("

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v8, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, ") have pending stream? -> "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->pendingWebResourceStream:Ljava/io/InputStream;

    if-eqz v8, :cond_6

    const/4 v2, 0x1

    :cond_6
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", cost "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v5

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "ms."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v7, v0}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 475
    iget-object p1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->pendingWebResourceStream:Ljava/io/InputStream;

    if-eqz p1, :cond_8

    .line 477
    invoke-virtual {p0}, Lcom/tencent/sonic/sdk/QuickSonicSession;->isDestroyedOrWaitingForDestroy()Z

    move-result p1

    if-nez p1, :cond_7

    .line 478
    iget-object p1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->srcUrl:Ljava/lang/String;

    invoke-static {p1}, Lcom/tencent/sonic/sdk/SonicUtils;->getMime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 479
    invoke-static {}, Lcom/tencent/sonic/sdk/SonicEngine;->getInstance()Lcom/tencent/sonic/sdk/SonicEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tencent/sonic/sdk/SonicEngine;->getRuntime()Lcom/tencent/sonic/sdk/SonicRuntime;

    move-result-object v0

    .line 480
    invoke-virtual {p0}, Lcom/tencent/sonic/sdk/QuickSonicSession;->getCharsetFromHeaders()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->pendingWebResourceStream:Ljava/io/InputStream;

    invoke-virtual {p0}, Lcom/tencent/sonic/sdk/QuickSonicSession;->getHeaders()Ljava/util/HashMap;

    move-result-object v4

    .line 479
    invoke-virtual {v0, p1, v2, v3, v4}, Lcom/tencent/sonic/sdk/SonicRuntime;->createWebResourceResponse(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;Ljava/util/Map;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_3

    :cond_7
    const-string p1, "SonicSdk_QuickSonicSession"

    .line 483
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "session("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ") onClientRequestResource error: session is destroyed!"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v4, v0}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    move-object p1, v1

    .line 486
    :goto_3
    iput-object v1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->pendingWebResourceStream:Ljava/io/InputStream;

    return-object p1

    :cond_8
    return-object v1

    :cond_9
    :goto_4
    return-object v1
.end method

.method public onWebReady(Lcom/tencent/sonic/sdk/SonicDiffDataCallback;)Z
    .locals 6

    const-string v0, "SonicSdk_QuickSonicSession"

    .line 411
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "session("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ") onWebReady: webCallback has set ? ->"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->diffDataCallback:Lcom/tencent/sonic/sdk/SonicDiffDataCallback;

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    invoke-static {v0, v2, v1}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 413
    iget-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->diffDataCallback:Lcom/tencent/sonic/sdk/SonicDiffDataCallback;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 414
    iput-object v0, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->diffDataCallback:Lcom/tencent/sonic/sdk/SonicDiffDataCallback;

    const-string v0, "SonicSdk_QuickSonicSession"

    const/4 v1, 0x5

    .line 415
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "session("

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->sId:J

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ") onWebReady: call more than once."

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    .line 418
    :cond_1
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x2

    .line 419
    iput v1, v0, Landroid/os/Message;->what:I

    .line 420
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 421
    iget-object p1, p0, Lcom/tencent/sonic/sdk/QuickSonicSession;->mainHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return v3
.end method

.class public Ldef/asi;
.super Ljava/lang/Object;
.source "APSServiceCore.java"

# interfaces
.implements Lcom/amap/api/location/c;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/asi$a;,
        Ldef/asi$b;
    }
.end annotation


# instance fields
.field a:Landroid/content/Context;

.field bEp:Ldef/arc;

.field private bFZ:Landroid/os/Messenger;

.field private bGa:Ldef/asi$b;

.field private bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

.field private bGc:Lcom/amap/api/location/AMapLocation;

.field private volatile bGd:Ldef/arh;

.field private bGe:Ljava/net/ServerSocket;

.field private bGf:Z

.field private bGg:Ljava/net/Socket;

.field private bGh:Ldef/asi$a;

.field c:Ljava/lang/String;

.field private d:Z

.field private e:Z

.field private f:Z

.field private g:Z

.field private h:Ljava/lang/String;

.field private k:J

.field private l:Ljava/lang/String;

.field private m:J

.field private p:J

.field private q:I

.field private s:Z

.field private t:Z

.field private u:Ljava/lang/String;

.field private v:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ldef/asi;->d:Z

    iput-boolean v0, p0, Ldef/asi;->e:Z

    iput-boolean v0, p0, Ldef/asi;->f:Z

    iput-boolean v0, p0, Ldef/asi;->g:Z

    const/4 v1, 0x0

    iput-object v1, p0, Ldef/asi;->h:Ljava/lang/String;

    iput-object v1, p0, Ldef/asi;->bGa:Ldef/asi$b;

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Ldef/asi;->k:J

    const-string v4, ""

    iput-object v4, p0, Ldef/asi;->l:Ljava/lang/String;

    iput-wide v2, p0, Ldef/asi;->m:J

    iput-object v1, p0, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iput-object v1, p0, Ldef/asi;->bGc:Lcom/amap/api/location/AMapLocation;

    iput-wide v2, p0, Ldef/asi;->p:J

    iput v0, p0, Ldef/asi;->q:I

    iput-object v1, p0, Ldef/asi;->bGd:Ldef/arh;

    iput-object v1, p0, Ldef/asi;->bEp:Ldef/arc;

    iput-boolean v0, p0, Ldef/asi;->s:Z

    const/4 v2, 0x1

    iput-boolean v2, p0, Ldef/asi;->t:Z

    const-string v2, ""

    iput-object v2, p0, Ldef/asi;->u:Ljava/lang/String;

    iput-object v1, p0, Ldef/asi;->v:Ljava/lang/String;

    iput-object v1, p0, Ldef/asi;->bGe:Ljava/net/ServerSocket;

    iput-boolean v0, p0, Ldef/asi;->bGf:Z

    iput-object v1, p0, Ldef/asi;->bGg:Ljava/net/Socket;

    iput-object v1, p0, Ldef/asi;->bGh:Ldef/asi$a;

    iput-object v1, p0, Ldef/asi;->c:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Ldef/asi;->a:Landroid/content/Context;

    return-void
.end method

.method static synthetic a(Ldef/asi;)Ldef/arh;
    .locals 0

    iget-object p0, p0, Ldef/asi;->bGd:Ldef/arh;

    return-object p0
.end method

.method static synthetic a(Ldef/asi;Ldef/arh;)Ldef/arh;
    .locals 0

    iput-object p1, p0, Ldef/asi;->bGd:Ldef/arh;

    return-object p1
.end method

.method private a(Landroid/os/Bundle;)V
    .locals 2

    :try_start_0
    iget-boolean v0, p0, Ldef/asi;->f:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Ldef/asi;->a:Landroid/content/Context;

    invoke-static {v0}, Ldef/asj;->a(Landroid/content/Context;)V

    if-eqz p1, :cond_1

    const-string v0, "extraJson"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/asi;->v:Ljava/lang/String;

    :cond_1
    iget-object p1, p0, Ldef/asi;->v:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    iget-object v0, p0, Ldef/asi;->a:Landroid/content/Context;

    invoke-static {p1}, Ldef/asj;->b(Lcom/amap/api/location/AMapLocationClientOption;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/asi;->v:Ljava/lang/String;

    :cond_2
    const/4 p1, 0x1

    iput-boolean p1, p0, Ldef/asi;->f:Z

    new-instance p1, Lorg/json/JSONObject;

    iget-object v0, p0, Ldef/asi;->v:Ljava/lang/String;

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Ldef/asi;->bEp:Ldef/arc;

    invoke-virtual {v0, p1}, Ldef/arc;->a(Lorg/json/JSONObject;)V

    iget-object p1, p0, Ldef/asi;->bEp:Ldef/arc;

    iget-object v0, p0, Ldef/asi;->a:Landroid/content/Context;

    invoke-virtual {p1, v0}, Ldef/arc;->a(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    iput-boolean v0, p0, Ldef/asi;->t:Z

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/asi;->u:Ljava/lang/String;

    const-string v0, "APSServiceCore"

    const-string v1, "init"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Landroid/os/Messenger;)V
    .locals 2

    :try_start_0
    iget-object v0, p0, Ldef/asi;->a:Landroid/content/Context;

    invoke-static {v0}, Ldef/arz;->bR(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x64

    iput v1, v0, Landroid/os/Message;->what:I

    invoke-virtual {p1, v0}, Landroid/os/Messenger;->send(Landroid/os/Message;)V

    :cond_0
    invoke-static {}, Ldef/arz;->a()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Ldef/asi;->bGh:Ldef/asi$a;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Ldef/asi$a;->sendEmptyMessage(I)Z

    :cond_1
    invoke-static {}, Ldef/arz;->c()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-static {}, Ldef/arz;->d()I

    move-result p1

    const/4 v0, 0x2

    if-le p1, v0, :cond_2

    iget-object p1, p0, Ldef/asi;->bGh:Ldef/asi$a;

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Ldef/asi$a;->sendEmptyMessage(I)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    return-void

    :catch_0
    move-exception p1

    const-string v0, "APSServiceCore"

    const-string v1, "checkConfig"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static a(Landroid/os/Messenger;ILandroid/os/Bundle;)V
    .locals 1

    :try_start_0
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iput p1, v0, Landroid/os/Message;->what:I

    invoke-virtual {p0, v0}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string p1, "APSServiceCore"

    const-string p2, "sendMessage"

    invoke-static {p0, p1, p2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Landroid/os/Messenger;Lcom/autonavi/aps/amapapi/model/AMapLocationServer;I)V
    .locals 3

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "locationJson"

    const/4 v2, 0x1

    invoke-virtual {p2, v2}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->H(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "originalLocType"

    invoke-virtual {v0, p2, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    invoke-static {p1, v2, v0}, Ldef/asi;->a(Landroid/os/Messenger;ILandroid/os/Bundle;)V

    return-void
.end method

.method static synthetic a(Ldef/asi;Landroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/asi;->a(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic a(Ldef/asi;Landroid/os/Messenger;)V
    .locals 1

    :try_start_0
    invoke-direct {p0, p1}, Ldef/asi;->b(Landroid/os/Messenger;)V

    iget-object p1, p0, Ldef/asi;->a:Landroid/content/Context;

    invoke-static {p1}, Ldef/arz;->f(Landroid/content/Context;)V

    const/4 p1, 0x1

    iget-object v0, p0, Ldef/asi;->a:Landroid/content/Context;

    invoke-direct {p0, p1, v0}, Ldef/asi;->a(ZLandroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string p1, "APSServiceCore"

    const-string v0, "doCallOtherSer"

    invoke-static {p0, p1, v0}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Ldef/asi;Landroid/os/Messenger;Landroid/os/Bundle;)V
    .locals 2

    if-eqz p2, :cond_3

    :try_start_0
    invoke-virtual {p2}, Landroid/os/Bundle;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Ldef/asi;->g:Z

    if-eqz v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldef/asi;->g:Z

    invoke-direct {p0, p1}, Ldef/asi;->b(Landroid/os/Messenger;)V

    iget-object v0, p0, Ldef/asi;->a:Landroid/content/Context;

    invoke-static {v0}, Ldef/arz;->f(Landroid/content/Context;)V

    const/4 v0, 0x0

    iget-object v1, p0, Ldef/asi;->a:Landroid/content/Context;

    invoke-direct {p0, v0, v1}, Ldef/asi;->a(ZLandroid/content/Context;)V

    invoke-direct {p0, p1}, Ldef/asi;->a(Landroid/os/Messenger;)V

    iget-wide v0, p0, Ldef/asi;->p:J

    invoke-static {v0, v1}, Ldef/arz;->a(J)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "1"

    const-string v0, "isCacheLoc"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide p1

    iput-wide p1, p0, Ldef/asi;->p:J

    iget-object p1, p0, Ldef/asi;->bEp:Ldef/arc;

    invoke-virtual {p1}, Ldef/arc;->b()V

    :cond_2
    invoke-direct {p0}, Ldef/asi;->c()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string p1, "APSServiceCore"

    const-string p2, "doInitAuth"

    invoke-static {p0, p1, p2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method

.method static synthetic a(Ldef/asi;Landroid/os/Messenger;Lcom/autonavi/aps/amapapi/model/AMapLocationServer;I)V
    .locals 0

    const/4 p3, 0x0

    invoke-direct {p0, p1, p2, p3}, Ldef/asi;->a(Landroid/os/Messenger;Lcom/autonavi/aps/amapapi/model/AMapLocationServer;I)V

    return-void
.end method

.method private a(ZLandroid/content/Context;)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Ldef/asi;->bEp:Ldef/arc;

    invoke-virtual {v0, p1, p2}, Ldef/arc;->a(ZLandroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private b(Landroid/os/Messenger;)V
    .locals 3

    :try_start_0
    iget-object v0, p0, Ldef/asi;->bEp:Ldef/arc;

    iget-object v1, p0, Ldef/asi;->a:Landroid/content/Context;

    invoke-virtual {v0, v1}, Ldef/arc;->b(Landroid/content/Context;)V

    invoke-static {}, Ldef/arz;->p()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "ngpsAble"

    invoke-static {}, Ldef/arz;->Wy()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const/4 v1, 0x7

    invoke-static {p1, v1, v0}, Ldef/asi;->a(Landroid/os/Messenger;ILandroid/os/Bundle;)V

    const/4 p1, 0x0

    invoke-static {p1}, Ldef/arz;->a(Z)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception p1

    const-string v0, "APSServiceCore"

    const-string v1, "initAuth"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic b(Ldef/asi;)V
    .locals 3

    :try_start_0
    iget v0, p0, Ldef/asi;->q:I

    invoke-static {}, Ldef/arz;->b()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget v0, p0, Ldef/asi;->q:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldef/asi;->q:I

    iget-object v0, p0, Ldef/asi;->bEp:Ldef/arc;

    invoke-virtual {v0}, Ldef/arc;->b()V

    iget-object p0, p0, Ldef/asi;->bGh:Ldef/asi$a;

    const/4 v0, 0x4

    const-wide/16 v1, 0x7d0

    invoke-virtual {p0, v0, v1, v2}, Ldef/asi$a;->sendEmptyMessageDelayed(IJ)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception p0

    const-string v0, "APSServiceCore"

    const-string v1, "doGpsFusion"

    invoke-static {p0, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic b(Ldef/asi;Landroid/os/Messenger;Landroid/os/Bundle;)V
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v0, p2

    if-eqz v0, :cond_10

    :try_start_0
    invoke-virtual/range {p2 .. p2}, Landroid/os/Bundle;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_8

    :cond_0
    iget-boolean v3, v1, Ldef/asi;->t:Z

    const/4 v4, 0x0

    if-nez v3, :cond_1

    const/16 v0, 0x9

    iget-object v3, v1, Ldef/asi;->u:Ljava/lang/String;

    invoke-static {v0, v3}, Ldef/asi;->q(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object v0

    iput-object v0, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iget-object v0, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-direct {v1, v2, v0, v4}, Ldef/asi;->a(Landroid/os/Messenger;Lcom/autonavi/aps/amapapi/model/AMapLocationServer;I)V

    return-void

    :cond_1
    const-string v3, "extraJson"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "e"

    const-wide/16 v6, 0x0

    invoke-virtual {v0, v5, v6, v7}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;D)D

    move-result-wide v8

    const-string v5, "f"

    const/4 v10, 0x0

    invoke-virtual {v0, v5, v10}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result v5
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_4

    const-wide/16 v11, 0x0

    if-eqz v3, :cond_4

    :try_start_1
    iget-object v0, v1, Ldef/asi;->l:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    iput-wide v11, v1, Ldef/asi;->m:J

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    iget-object v13, v1, Ldef/asi;->bEp:Ldef/arc;

    if-eqz v13, :cond_3

    iget-object v13, v1, Ldef/asi;->bEp:Ldef/arc;

    invoke-virtual {v13, v0}, Ldef/arc;->a(Lorg/json/JSONObject;)V

    const-string v13, "isKillProcess"

    invoke-virtual {v0, v13, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v13

    const/4 v14, 0x1

    if-ne v13, v14, :cond_2

    goto :goto_0

    :cond_2
    const/4 v14, 0x0

    :goto_0
    iput-boolean v14, v1, Ldef/asi;->d:Z

    const-string v13, "sensorEnable"

    invoke-virtual {v0, v13, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, v1, Ldef/asi;->e:Z
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    :try_start_3
    const-string v13, "APSServiceCore"

    const-string v14, "setExtra"

    invoke-static {v0, v13, v14}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_1
    iput-object v3, v1, Ldef/asi;->l:Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1

    :catch_1
    :cond_4
    :try_start_4
    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v13

    iget-object v0, v1, Ldef/asi;->bGd:Ldef/arh;

    if-eqz v0, :cond_6

    iget-boolean v0, v1, Ldef/asi;->e:Z

    if-eqz v0, :cond_5

    iget-object v0, v1, Ldef/asi;->bGd:Ldef/arh;

    invoke-virtual {v0}, Ldef/arh;->a()V

    goto :goto_2

    :cond_5
    iget-object v0, v1, Ldef/asi;->bGd:Ldef/arh;

    invoke-virtual {v0}, Ldef/arh;->c()V

    :cond_6
    :goto_2
    iget-object v0, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    const/4 v3, 0x4

    if-eqz v0, :cond_7

    iget-object v0, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->getErrorCode()I

    move-result v0

    if-nez v0, :cond_7

    iget-wide v11, v1, Ldef/asi;->m:J

    const/4 v0, 0x0

    sub-long/2addr v13, v11

    const-wide/16 v11, 0x258

    cmp-long v0, v13, v11

    if-gez v0, :cond_7

    iget-object v0, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-direct {v1, v2, v0, v3}, Ldef/asi;->a(Landroid/os/Messenger;Lcom/autonavi/aps/amapapi/model/AMapLocationServer;I)V

    goto/16 :goto_7

    :cond_7
    new-instance v11, Ldef/asb;

    invoke-direct {v11}, Ldef/asb;-><init>()V

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v12

    invoke-virtual {v11, v12, v13}, Ldef/asb;->a(J)V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_4

    const/16 v12, 0x8

    :try_start_5
    iget-object v0, v1, Ldef/asi;->bEp:Ldef/arc;

    invoke-virtual {v0}, Ldef/arc;->VX()Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object v0

    iput-object v0, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iget-object v0, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    if-eqz v0, :cond_8

    iget-object v0, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->fS()I

    move-result v0
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_3

    move v13, v0

    goto :goto_3

    :cond_8
    const/4 v13, 0x0

    :goto_3
    :try_start_6
    iget-object v0, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-virtual {v11, v0}, Ldef/asb;->a(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)V

    iget-object v0, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    if-eqz v0, :cond_9

    iget-object v0, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->getTime()J

    move-result-wide v14

    goto :goto_4

    :cond_9
    const-wide/16 v14, 0x0

    :goto_4
    iget-object v0, v1, Ldef/asi;->bEp:Ldef/arc;

    iget-object v3, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    new-array v4, v4, [Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Ldef/arc;->a(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;[Ljava/lang/String;)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object v0

    iput-object v0, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iget-object v0, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-virtual {v0, v14, v15}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->setTime(J)V

    iget-boolean v0, v1, Ldef/asi;->e:Z

    if-eqz v0, :cond_a

    iget-object v0, v1, Ldef/asi;->bGd:Ldef/arh;

    if-eqz v0, :cond_a

    iget-object v0, v1, Ldef/asi;->bGd:Ldef/arh;

    invoke-virtual {v0, v5}, Ldef/arh;->a(F)V

    iget-object v0, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iget-object v3, v1, Ldef/asi;->bGd:Ldef/arh;

    invoke-virtual {v3, v8, v9}, Ldef/arh;->b(D)D

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->setAltitude(D)V

    iget-object v0, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iget-object v3, v1, Ldef/asi;->bGd:Ldef/arh;

    invoke-virtual {v3}, Ldef/arh;->Wi()F

    move-result v3

    invoke-virtual {v0, v3}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->setBearing(F)V

    iget-object v0, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iget-object v3, v1, Ldef/asi;->bGd:Ldef/arh;

    invoke-virtual {v3}, Ldef/arh;->Wj()D

    move-result-wide v3

    double-to-float v3, v3

    invoke-virtual {v0, v3}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->setSpeed(F)V

    goto :goto_6

    :cond_a
    iget-object v0, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-virtual {v0, v6, v7}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->setAltitude(D)V

    iget-object v0, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-virtual {v0, v10}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->setBearing(F)V

    iget-object v0, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-virtual {v0, v10}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->setSpeed(F)V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_2

    goto :goto_6

    :catch_2
    move-exception v0

    goto :goto_5

    :catch_3
    move-exception v0

    const/4 v13, 0x0

    :goto_5
    :try_start_7
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v12, v3}, Ldef/asi;->q(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object v3

    iput-object v3, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    const-string v3, "APSServiceCore"

    const-string v4, "run part2"

    invoke-static {v0, v3, v4}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_6
    move v4, v13

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v5

    invoke-virtual {v11, v5, v6}, Ldef/asb;->b(J)V

    iget-object v0, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    if-eqz v0, :cond_b

    iget-object v0, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->getErrorCode()I

    move-result v0

    if-nez v0, :cond_b

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v5

    iput-wide v5, v1, Ldef/asi;->m:J

    :cond_b
    iget-object v0, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    if-nez v0, :cond_c

    const-string v0, "loc is null"

    invoke-static {v12, v0}, Ldef/asi;->q(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object v0

    iput-object v0, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    :cond_c
    iget-object v0, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-direct {v1, v2, v0, v4}, Ldef/asi;->a(Landroid/os/Messenger;Lcom/autonavi/aps/amapapi/model/AMapLocationServer;I)V

    iget-object v0, v1, Ldef/asi;->a:Landroid/content/Context;

    invoke-static {v0, v11}, Ldef/asc;->a(Landroid/content/Context;Ldef/asb;)V

    :goto_7
    invoke-direct/range {p0 .. p1}, Ldef/asi;->b(Landroid/os/Messenger;)V

    iget-object v0, v1, Ldef/asi;->bEp:Ldef/arc;

    invoke-virtual {v0}, Ldef/arc;->d()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-direct/range {p0 .. p1}, Ldef/asi;->a(Landroid/os/Messenger;)V

    :cond_d
    iget-wide v2, v1, Ldef/asi;->p:J

    invoke-static {v2, v3}, Ldef/arz;->a(J)Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, v1, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    if-eqz v0, :cond_f

    const/4 v0, 0x2

    if-eq v4, v0, :cond_e

    const/4 v2, 0x4

    if-ne v4, v2, :cond_f

    :cond_e
    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v2

    iput-wide v2, v1, Ldef/asi;->p:J

    iget-object v0, v1, Ldef/asi;->bEp:Ldef/arc;

    invoke-virtual {v0}, Ldef/arc;->b()V

    :cond_f
    invoke-direct/range {p0 .. p0}, Ldef/asi;->c()V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_4

    return-void

    :catch_4
    move-exception v0

    const-string v1, "APSServiceCore"

    const-string v2, "doLocation"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    :goto_8
    return-void
.end method

.method private c()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Ldef/asi;->bEp:Ldef/arc;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/asi;->bEp:Ldef/arc;

    invoke-virtual {v0}, Ldef/arc;->f()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception v0

    const-string v1, "APSServiceCore"

    const-string v2, "startColl"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic c(Ldef/asi;)V
    .locals 3

    :try_start_0
    invoke-static {}, Ldef/arz;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/asi;->bEp:Ldef/arc;

    :goto_0
    invoke-virtual {v0}, Ldef/arc;->b()V

    goto :goto_1

    :cond_0
    iget-object v0, p0, Ldef/asi;->a:Landroid/content/Context;

    invoke-static {v0}, Ldef/asf;->bR(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Ldef/asi;->bEp:Ldef/arc;

    goto :goto_0

    :cond_1
    :goto_1
    iget-object p0, p0, Ldef/asi;->bGh:Ldef/asi$a;

    const/4 v0, 0x5

    invoke-static {}, Ldef/arz;->d()I

    move-result v1

    mul-int/lit16 v1, v1, 0x3e8

    int-to-long v1, v1

    invoke-virtual {p0, v0, v1, v2}, Ldef/asi$a;->sendEmptyMessageDelayed(IJ)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "APSServiceCore"

    const-string v1, "doOffFusion"

    invoke-static {p0, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic d(Ldef/asi;)V
    .locals 3

    :try_start_0
    iget-object v0, p0, Ldef/asi;->a:Landroid/content/Context;

    iget-wide v1, p0, Ldef/asi;->k:J

    invoke-static {v0, v1, v2}, Ldef/arz;->a(Landroid/content/Context;J)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Ldef/asf;->a()J

    move-result-wide v0

    iput-wide v0, p0, Ldef/asi;->k:J

    iget-object p0, p0, Ldef/asi;->bEp:Ldef/arc;

    invoke-virtual {p0}, Ldef/arc;->b()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception p0

    const-string v0, "APSServiceCore"

    const-string v1, "doNGps"

    invoke-static {p0, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic e(Ldef/asi;)V
    .locals 6

    :try_start_0
    iget-object v0, p0, Ldef/asi;->bGh:Ldef/asi$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/asi;->bGh:Ldef/asi$a;

    invoke-virtual {v0, v1}, Ldef/asi$a;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_0
    iget-object v0, p0, Ldef/asi;->a:Landroid/content/Context;

    invoke-static {v0}, Ldef/asc;->a(Landroid/content/Context;)V

    iget-object v0, p0, Ldef/asi;->bGa:Ldef/asi$b;

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    const/16 v3, 0x12

    if-lt v0, v3, :cond_1

    :try_start_1
    iget-object v0, p0, Ldef/asi;->bGa:Ldef/asi$b;

    const-class v3, Landroid/os/HandlerThread;

    const-string v4, "quitSafely"

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v0, v3, v4, v5}, Ldef/aqh;->a(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    :try_start_2
    iget-object v0, p0, Ldef/asi;->bGa:Ldef/asi$b;

    :goto_0
    invoke-virtual {v0}, Ldef/asi$b;->quit()Z

    goto :goto_1

    :cond_1
    iget-object v0, p0, Ldef/asi;->bGa:Ldef/asi$b;

    goto :goto_0

    :cond_2
    :goto_1
    iput-object v1, p0, Ldef/asi;->bGa:Ldef/asi$b;

    iput-object v1, p0, Ldef/asi;->bGh:Ldef/asi$a;

    iget-object v0, p0, Ldef/asi;->bGd:Ldef/arh;

    if-eqz v0, :cond_3

    iget-object v0, p0, Ldef/asi;->bGd:Ldef/arh;

    invoke-virtual {v0}, Ldef/arh;->f()V

    :cond_3
    invoke-virtual {p0}, Ldef/asi;->b()V

    iput-boolean v2, p0, Ldef/asi;->f:Z

    iput-boolean v2, p0, Ldef/asi;->g:Z

    iget-object v0, p0, Ldef/asi;->bEp:Ldef/arc;

    invoke-virtual {v0}, Ldef/arc;->c()V

    invoke-static {}, Ldef/aph;->a()V

    iget-boolean p0, p0, Ldef/asi;->d:Z

    if-eqz p0, :cond_4

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p0

    invoke-static {p0}, Landroid/os/Process;->killProcess(I)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    :cond_4
    return-void

    :catch_1
    move-exception p0

    const-string v0, "APSServiceCore"

    const-string v1, "threadDestroy"

    invoke-static {p0, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private g(Ljava/net/Socket;)V
    .locals 12

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/16 v0, 0x7530

    :try_start_0
    const-string v1, "jsonp1"
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_10

    const/4 v2, 0x0

    const/4 v3, 0x1

    :try_start_1
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    const-string v7, "UTF-8"

    invoke-direct {v5, v6, v7}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_7
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    :try_start_2
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_4

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_4

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_4

    array-length v6, v5

    if-le v6, v3, :cond_4

    aget-object v5, v5, v3

    const-string v6, "\\?"

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_4

    array-length v6, v5

    if-le v6, v3, :cond_4

    aget-object v5, v5, v3

    const-string v6, "&"

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_4

    array-length v6, v5
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_6
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-lez v6, :cond_4

    const/4 v6, 0x0

    move-object v7, v1

    const/4 v0, 0x0

    const/16 v1, 0x7530

    :goto_0
    :try_start_3
    array-length v8, v5

    if-ge v0, v8, :cond_3

    aget-object v8, v5, v0

    const-string v9, "="

    invoke-virtual {v8, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_2

    array-length v9, v8

    if-le v9, v3, :cond_2

    const-string v9, "to"

    aget-object v10, v8, v6

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    aget-object v1, v8, v3

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    :cond_1
    const-string v9, "callback"

    aget-object v10, v8, v6

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    aget-object v8, v8, v3
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-object v7, v8

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    move v0, v1

    move-object v1, v7

    goto :goto_1

    :catch_0
    move-exception v0

    move-object v1, v7

    goto/16 :goto_a

    :cond_4
    :goto_1
    :try_start_4
    sget v5, Ldef/asj;->c:I

    sput v0, Ldef/asj;->c:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-object v0, p0, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    if-eqz v0, :cond_5

    iget-object v0, p0, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->getTime()J

    move-result-wide v8

    const/4 v0, 0x0

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x1388

    cmp-long v0, v6, v8

    if-lez v0, :cond_7

    :cond_5
    iget-object v0, p0, Ldef/asi;->a:Landroid/content/Context;

    invoke-static {v0}, Ldef/asf;->bR(Landroid/content/Context;)Z

    move-result v0
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_6
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-nez v0, :cond_7

    :try_start_5
    iget-object v0, p0, Ldef/asi;->bEp:Ldef/arc;

    invoke-virtual {v0}, Ldef/arc;->VX()Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object v0

    iput-object v0, p0, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iget-object v0, p0, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->getErrorCode()I

    move-result v0

    if-eqz v0, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "&&"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "({\'package\':\'"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Ldef/asi;->h:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\',\'error_code\':"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-virtual {v6}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->getErrorCode()I

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ",\'error\':\'"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-virtual {v6}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->fU()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\'})"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move-object v2, v0

    :cond_6
    :goto_2
    :try_start_6
    sput v5, Ldef/asj;->c:I
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_4

    :catchall_0
    move-exception v0

    goto :goto_3

    :catch_1
    move-exception v0

    :try_start_7
    const-string v6, "APSServiceCore"

    const-string v7, "invoke part1"

    invoke-static {v0, v6, v7}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_2

    :goto_3
    :try_start_8
    sput v5, Ldef/asj;->c:I

    throw v0

    :cond_7
    :goto_4
    if-nez v2, :cond_9

    iget-object v0, p0, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    if-nez v0, :cond_8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "&&"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "({\'package\':\'"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Ldef/asi;->h:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\',\'error_code\':8,\'error\':\'unknown error\'})"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_5
    move-object v2, v0

    goto :goto_6

    :cond_8
    iget-object v0, p0, Ldef/asi;->bGb:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "&&"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "({\'package\':\'"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Ldef/asi;->h:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\',\'error_code\':0,\'error\':\'\',\'location\':{\'y\':"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v6, ",\'precision\':"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->getAccuracy()F

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v6, ",\'x\':"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v0, "},\'version_code\':\'3.2.0"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\',\'version\':\'3.2.0"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\'})"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    :goto_6
    iget-object v0, p0, Ldef/asi;->a:Landroid/content/Context;

    invoke-static {v0}, Ldef/asf;->bR(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_9

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "&&"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "({\'package\':\'"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Ldef/asi;->h:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\',\'error_code\':36,\'error\':\'app is background\'})"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_8} :catch_6
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    move-object v2, v0

    :cond_9
    :try_start_9
    new-instance v0, Ljava/io/PrintStream;

    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    const-string v5, "UTF-8"

    invoke-direct {v0, v1, v3, v5}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;ZLjava/lang/String;)V

    const-string v1, "HTTP/1.0 200 OK"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Content-Length:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "UTF-8"

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    array-length v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/PrintStream;->println()V

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/PrintStream;->close()V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_9} :catch_3
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    :try_start_a
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_a} :catch_2

    goto/16 :goto_13

    :catch_2
    move-exception p1

    :try_start_b
    const-string v0, "APSServiceCore"

    const-string v1, "invoke part4"

    :goto_7
    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_b} :catch_10

    goto/16 :goto_13

    :catchall_1
    move-exception v0

    goto :goto_8

    :catch_3
    move-exception v0

    :try_start_c
    const-string v1, "APSServiceCore"

    const-string v2, "invoke part3"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    :try_start_d
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_d
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_d} :catch_4

    goto/16 :goto_13

    :catch_4
    move-exception p1

    :try_start_e
    const-string v0, "APSServiceCore"

    const-string v1, "invoke part4"
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_e} :catch_10

    goto :goto_7

    :goto_8
    :try_start_f
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_f} :catch_5

    goto :goto_9

    :catch_5
    move-exception p1

    :try_start_10
    const-string v1, "APSServiceCore"

    const-string v2, "invoke part4"

    invoke-static {p1, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_9
    throw v0
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_10} :catch_10

    :catchall_2
    move-exception v0

    goto/16 :goto_e

    :catch_6
    move-exception v0

    :goto_a
    move-object v11, v4

    move-object v4, v2

    move-object v2, v11

    goto :goto_b

    :catchall_3
    move-exception v0

    move-object v4, v2

    goto/16 :goto_e

    :catch_7
    move-exception v0

    move-object v4, v2

    :goto_b
    :try_start_11
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "&&"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "({\'package\':\'"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/asi;->h:Ljava/lang/String;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\',\'error_code\':1,\'error\':\'params error\'})"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_6

    :try_start_12
    const-string v4, "APSServiceCore"

    const-string v5, "invoke part2"

    invoke-static {v0, v4, v5}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_5

    :try_start_13
    new-instance v0, Ljava/io/PrintStream;

    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    const-string v5, "UTF-8"

    invoke-direct {v0, v4, v3, v5}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;ZLjava/lang/String;)V

    const-string v3, "HTTP/1.0 200 OK"

    invoke-virtual {v0, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Content-Length:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "UTF-8"

    invoke-virtual {v1, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    array-length v4, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/PrintStream;->println()V

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/PrintStream;->close()V
    :try_end_13
    .catch Ljava/lang/Throwable; {:try_start_13 .. :try_end_13} :catch_9
    .catchall {:try_start_13 .. :try_end_13} :catchall_4

    :try_start_14
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_14
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_14} :catch_8

    goto/16 :goto_13

    :catch_8
    move-exception p1

    :try_start_15
    const-string v0, "APSServiceCore"

    const-string v1, "invoke part4"
    :try_end_15
    .catch Ljava/lang/Throwable; {:try_start_15 .. :try_end_15} :catch_10

    goto/16 :goto_7

    :catchall_4
    move-exception v0

    goto :goto_c

    :catch_9
    move-exception v0

    :try_start_16
    const-string v1, "APSServiceCore"

    const-string v3, "invoke part3"

    invoke-static {v0, v1, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_4

    :try_start_17
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_17
    .catch Ljava/lang/Throwable; {:try_start_17 .. :try_end_17} :catch_a

    goto/16 :goto_13

    :catch_a
    move-exception p1

    :try_start_18
    const-string v0, "APSServiceCore"

    const-string v1, "invoke part4"
    :try_end_18
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_18} :catch_10

    goto/16 :goto_7

    :goto_c
    :try_start_19
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_19 .. :try_end_19} :catch_b

    goto :goto_d

    :catch_b
    move-exception p1

    :try_start_1a
    const-string v1, "APSServiceCore"

    const-string v2, "invoke part4"

    invoke-static {p1, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_d
    throw v0
    :try_end_1a
    .catch Ljava/lang/Throwable; {:try_start_1a .. :try_end_1a} :catch_10

    :catchall_5
    move-exception v0

    move-object v4, v2

    move-object v2, v1

    goto :goto_e

    :catchall_6
    move-exception v0

    move-object v11, v4

    move-object v4, v2

    move-object v2, v11

    :goto_e
    :try_start_1b
    new-instance v1, Ljava/io/PrintStream;

    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v5

    const-string v6, "UTF-8"

    invoke-direct {v1, v5, v3, v6}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;ZLjava/lang/String;)V

    const-string v3, "HTTP/1.0 200 OK"

    invoke-virtual {v1, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "Content-Length:"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "UTF-8"

    invoke-virtual {v2, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v5

    array-length v5, v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/PrintStream;->println()V

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/PrintStream;->close()V
    :try_end_1b
    .catch Ljava/lang/Throwable; {:try_start_1b .. :try_end_1b} :catch_d
    .catchall {:try_start_1b .. :try_end_1b} :catchall_7

    :try_start_1c
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_1c .. :try_end_1c} :catch_c

    goto :goto_10

    :catch_c
    move-exception p1

    :try_start_1d
    const-string v1, "APSServiceCore"

    const-string v2, "invoke part4"

    :goto_f
    invoke-static {p1, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1d
    .catch Ljava/lang/Throwable; {:try_start_1d .. :try_end_1d} :catch_10

    goto :goto_10

    :catchall_7
    move-exception v0

    goto :goto_11

    :catch_d
    move-exception v1

    :try_start_1e
    const-string v2, "APSServiceCore"

    const-string v3, "invoke part3"

    invoke-static {v1, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_7

    :try_start_1f
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_1f
    .catch Ljava/lang/Throwable; {:try_start_1f .. :try_end_1f} :catch_e

    goto :goto_10

    :catch_e
    move-exception p1

    :try_start_20
    const-string v1, "APSServiceCore"

    const-string v2, "invoke part4"

    goto :goto_f

    :goto_10
    throw v0
    :try_end_20
    .catch Ljava/lang/Throwable; {:try_start_20 .. :try_end_20} :catch_10

    :goto_11
    :try_start_21
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_21 .. :try_end_21} :catch_f

    goto :goto_12

    :catch_f
    move-exception p1

    :try_start_22
    const-string v1, "APSServiceCore"

    const-string v2, "invoke part4"

    invoke-static {p1, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_12
    throw v0
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_22 .. :try_end_22} :catch_10

    :catch_10
    move-exception p1

    const-string v0, "APSServiceCore"

    const-string v1, "invoke part5"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_13
    return-void
.end method

.method private static q(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    .locals 2

    :try_start_0
    new-instance v0, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    const-string v1, ""

    invoke-direct {v0, v1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->setErrorCode(I)V

    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->aj(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    const-string p1, "APSServiceCore"

    const-string v0, "newInstanceAMapLoc"

    invoke-static {p0, p1, v0}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public final declared-synchronized a()V
    .locals 3

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0, v0}, Ldef/asi;->a(Landroid/os/Bundle;)V

    iget-boolean v0, p0, Ldef/asi;->bGf:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Ldef/asi;->bGf:Z

    new-instance v0, Ljava/net/ServerSocket;

    const v1, 0xaaa9

    invoke-direct {v0, v1}, Ljava/net/ServerSocket;-><init>(I)V

    iput-object v0, p0, Ldef/asi;->bGe:Ljava/net/ServerSocket;

    :cond_0
    :goto_0
    iget-boolean v0, p0, Ldef/asi;->bGf:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/asi;->bGe:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v0

    iput-object v0, p0, Ldef/asi;->bGg:Ljava/net/Socket;

    iget-object v0, p0, Ldef/asi;->bGg:Ljava/net/Socket;

    invoke-direct {p0, v0}, Ldef/asi;->g(Ljava/net/Socket;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v0

    :try_start_1
    const-string v1, "APSServiceCore"

    const-string v2, "startSocket"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :goto_1
    monitor-exit p0

    throw v0
.end method

.method final a(Landroid/os/Messenger;Landroid/os/Bundle;)V
    .locals 10

    if-eqz p2, :cond_6

    :try_start_0
    invoke-virtual {p2}, Landroid/os/Bundle;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    :cond_0
    invoke-static {}, Ldef/arz;->w()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const-string v0, "lat"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    const-string v2, "lon"

    invoke-virtual {p2, v2}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v2

    iget-object p2, p0, Ldef/asi;->bGc:Lcom/amap/api/location/AMapLocation;

    const/high16 v4, -0x40800000    # -1.0f

    if-eqz p2, :cond_2

    const/4 p2, 0x4

    new-array p2, p2, [D

    const/4 v5, 0x0

    aput-wide v0, p2, v5

    const/4 v5, 0x1

    aput-wide v2, p2, v5

    const/4 v6, 0x2

    iget-object v7, p0, Ldef/asi;->bGc:Lcom/amap/api/location/AMapLocation;

    invoke-virtual {v7}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v7

    aput-wide v7, p2, v6

    iget-object v6, p0, Ldef/asi;->bGc:Lcom/amap/api/location/AMapLocation;

    invoke-virtual {v6}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v6

    const/4 v8, 0x3

    aput-wide v6, p2, v8

    invoke-static {p2}, Ldef/asf;->d([D)F

    move-result p2

    invoke-static {}, Ldef/arz;->WB()I

    move-result v6

    mul-int/lit8 v6, v6, 0x3

    int-to-float v6, v6

    cmpg-float v6, p2, v6

    if-gez v6, :cond_3

    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    const-string v7, "lMaxGeoDis"

    invoke-static {}, Ldef/arz;->WB()I

    move-result v9

    mul-int/lit8 v9, v9, 0x3

    invoke-virtual {v6, v7, v9}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v7, "lMinGeoDis"

    invoke-static {}, Ldef/arz;->WB()I

    move-result v8

    invoke-virtual {v6, v7, v8}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v7, "locationJson"

    iget-object v8, p0, Ldef/asi;->bGc:Lcom/amap/api/location/AMapLocation;

    invoke-virtual {v8, v5}, Lcom/amap/api/location/AMapLocation;->H(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v7, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v5, 0x6

    invoke-static {p1, v5, v6}, Ldef/asi;->a(Landroid/os/Messenger;ILandroid/os/Bundle;)V

    goto :goto_0

    :cond_2
    const/high16 p2, -0x40800000    # -1.0f

    :cond_3
    :goto_0
    cmpl-float p1, p2, v4

    if-eqz p1, :cond_4

    invoke-static {}, Ldef/arz;->WB()I

    move-result p1

    int-to-float p1, p1

    cmpl-float p1, p2, p1

    if-lez p1, :cond_5

    :cond_4
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Ldef/asi;->a(Landroid/os/Bundle;)V

    iget-object p1, p0, Ldef/asi;->bEp:Ldef/arc;

    invoke-virtual {p1, v0, v1, v2, v3}, Ldef/arc;->f(DD)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object p1

    iput-object p1, p0, Ldef/asi;->bGc:Lcom/amap/api/location/AMapLocation;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_5
    return-void

    :catch_0
    move-exception p1

    const-string p2, "APSServiceCore"

    const-string v0, "doLocationGeo"

    invoke-static {p1, p2, v0}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    :goto_1
    return-void
.end method

.method public final declared-synchronized b()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Ldef/asi;->bGe:Ljava/net/ServerSocket;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/asi;->bGe:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V

    :cond_0
    iget-object v0, p0, Ldef/asi;->bGg:Ljava/net/Socket;

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/asi;->bGg:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V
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
    const-string v1, "APSServiceCore"

    const-string v2, "stopScocket"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Ldef/asi;->bGe:Ljava/net/ServerSocket;

    const/4 v0, 0x0

    iput-boolean v0, p0, Ldef/asi;->bGf:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :goto_1
    monitor-exit p0

    throw v0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 5

    const-string v0, "a"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Ldef/ass;->a(Ljava/lang/String;)V

    :cond_0
    const-string v0, "b"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    const-string v2, "as"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    iput-boolean v1, p0, Ldef/asi;->s:Z

    iget-boolean v1, p0, Ldef/asi;->s:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Ldef/asi;->bGh:Ldef/asi$a;

    if-eqz v1, :cond_1

    iget-object v1, p0, Ldef/asi;->bGh:Ldef/asi$a;

    const/16 v2, 0x9

    const-wide/16 v3, 0x64

    invoke-virtual {v1, v2, v3, v4}, Ldef/asi$a;->sendEmptyMessageDelayed(IJ)Z

    :cond_1
    invoke-static {v0}, Ldef/asr;->a(Ljava/lang/String;)V

    const-string v0, "c"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Ldef/asi;->a:Landroid/content/Context;

    invoke-static {v0}, Ldef/asj;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    new-instance p1, Landroid/os/Messenger;

    iget-object v0, p0, Ldef/asi;->bGh:Ldef/asi$a;

    invoke-direct {p1, v0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iput-object p1, p0, Ldef/asi;->bFZ:Landroid/os/Messenger;

    iget-object p1, p0, Ldef/asi;->bFZ:Landroid/os/Messenger;

    invoke-virtual {p1}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object p1

    return-object p1

    :cond_3
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Ldef/asi;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/asi;->h:Ljava/lang/String;

    new-instance v0, Ldef/asi$b;

    const-string v1, "amapLocCoreThread"

    invoke-direct {v0, p0, v1}, Ldef/asi$b;-><init>(Ldef/asi;Ljava/lang/String;)V

    iput-object v0, p0, Ldef/asi;->bGa:Ldef/asi$b;

    iget-object v0, p0, Ldef/asi;->bGa:Ldef/asi$b;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Ldef/asi$b;->setPriority(I)V

    iget-object v0, p0, Ldef/asi;->bGa:Ldef/asi$b;

    invoke-virtual {v0}, Ldef/asi$b;->start()V

    new-instance v0, Ldef/asi$a;

    iget-object v1, p0, Ldef/asi;->bGa:Ldef/asi$b;

    invoke-virtual {v1}, Ldef/asi$b;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldef/asi$a;-><init>(Ldef/asi;Landroid/os/Looper;)V

    iput-object v0, p0, Ldef/asi;->bGh:Ldef/asi$a;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "APSServiceCore"

    const-string v2, "onCreate"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onDestroy()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Ldef/asi;->bGh:Ldef/asi$a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/asi;->bGh:Ldef/asi$a;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ldef/asi$a;->sendEmptyMessage(I)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception v0

    const-string v1, "APSServiceCore"

    const-string v2, "onDestroy"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.class public Ldef/ash;
.super Ljava/lang/Object;
.source "AMapLocationManager.java"

# interfaces
.implements Lcom/amap/api/location/d;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/ash$a;,
        Ldef/ash$b;,
        Ldef/ash$c;,
        Ldef/ash$d;
    }
.end annotation


# instance fields
.field private A:I

.field private volatile E:Z

.field private K:Ljava/lang/String;

.field private P:I

.field private R:Ljava/lang/String;

.field private T:Ljava/lang/String;

.field private bFA:Ldef/ash$d;

.field bFB:Ldef/asn;

.field private bFC:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/location/b;",
            ">;"
        }
    .end annotation
.end field

.field private bFD:Ldef/ask;

.field private bFE:Ldef/aso;

.field bFF:Landroid/os/Messenger;

.field private bFG:Landroid/os/Messenger;

.field private bFH:Landroid/content/Intent;

.field private bFI:Lcom/amap/api/location/AMapLocation;

.field private bFJ:Lorg/json/JSONArray;

.field private bFK:Z

.field private bFL:Ldef/ash$b;

.field private volatile bFM:Ldef/arh;

.field private volatile bFN:F

.field private volatile bFO:D

.field private volatile bFP:Ldef/asm;

.field private bFQ:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

.field private bFR:Ljava/lang/Object;

.field private bFS:Landroid/content/ServiceConnection;

.field private bFT:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ldef/ash$c;",
            ">;"
        }
    .end annotation
.end field

.field private bFU:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ldef/ash$c;",
            ">;"
        }
    .end annotation
.end field

.field private bFV:Lcom/amap/api/location/AMapLocation;

.field private bFW:Ldef/ash$a;

.field bFX:Lcom/amap/api/location/AMapLocation;

.field private bFk:Z

.field bFz:Lcom/amap/api/location/AMapLocationClientOption;

.field d:Z

.field e:I

.field f:I

.field private h:I

.field private i:Z

.field private j:Landroid/content/Context;

.field private l:Z

.field private m:Z

.field private p:Z

.field private q:Z

.field private u:I

.field private v:J

.field private x:J

.field private y:J


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Ldef/ash;->h:I

    iput-boolean v0, p0, Ldef/ash;->i:Z

    const/4 v1, 0x0

    iput-object v1, p0, Ldef/ash;->bFB:Ldef/asn;

    iput-boolean v0, p0, Ldef/ash;->l:Z

    iput-boolean v0, p0, Ldef/ash;->m:Z

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Ldef/ash;->bFC:Ljava/util/ArrayList;

    const/4 v2, 0x1

    iput-boolean v2, p0, Ldef/ash;->p:Z

    iput-boolean v2, p0, Ldef/ash;->q:Z

    iput-object v1, p0, Ldef/ash;->bFF:Landroid/os/Messenger;

    iput-object v1, p0, Ldef/ash;->bFG:Landroid/os/Messenger;

    iput-object v1, p0, Ldef/ash;->bFH:Landroid/content/Intent;

    iput v0, p0, Ldef/ash;->u:I

    iput-boolean v0, p0, Ldef/ash;->d:Z

    const-wide/16 v3, 0x0

    iput-wide v3, p0, Ldef/ash;->v:J

    iput-object v1, p0, Ldef/ash;->bFI:Lcom/amap/api/location/AMapLocation;

    iput-wide v3, p0, Ldef/ash;->x:J

    iput-wide v3, p0, Ldef/ash;->y:J

    iput-object v1, p0, Ldef/ash;->bFJ:Lorg/json/JSONArray;

    iput v0, p0, Ldef/ash;->A:I

    iput-boolean v2, p0, Ldef/ash;->bFK:Z

    const/16 v2, 0xf0

    iput v2, p0, Ldef/ash;->e:I

    const/16 v2, 0x50

    iput v2, p0, Ldef/ash;->f:I

    iput-object v1, p0, Ldef/ash;->bFL:Ldef/ash$b;

    iput-object v1, p0, Ldef/ash;->bFM:Ldef/arh;

    iput-boolean v0, p0, Ldef/ash;->E:Z

    const/4 v2, 0x0

    iput v2, p0, Ldef/ash;->bFN:F

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Ldef/ash;->bFO:D

    iput-object v1, p0, Ldef/ash;->bFP:Ldef/asm;

    sget-object v2, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Hight_Accuracy:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    iput-object v2, p0, Ldef/ash;->bFQ:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Ldef/ash;->bFR:Ljava/lang/Object;

    iput-object v1, p0, Ldef/ash;->K:Ljava/lang/String;

    new-instance v2, Ldef/ash$1;

    invoke-direct {v2, p0}, Ldef/ash$1;-><init>(Ldef/ash;)V

    iput-object v2, p0, Ldef/ash;->bFS:Landroid/content/ServiceConnection;

    iput-boolean v0, p0, Ldef/ash;->bFk:Z

    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    iput-object v2, p0, Ldef/ash;->bFT:Ljava/util/LinkedList;

    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    iput-object v2, p0, Ldef/ash;->bFU:Ljava/util/LinkedList;

    iput v0, p0, Ldef/ash;->P:I

    iput-object v1, p0, Ldef/ash;->bFV:Lcom/amap/api/location/AMapLocation;

    iput-object v1, p0, Ldef/ash;->R:Ljava/lang/String;

    iput-object v1, p0, Ldef/ash;->bFW:Ldef/ash$a;

    iput-object v1, p0, Ldef/ash;->bFX:Lcom/amap/api/location/AMapLocation;

    iput-object v1, p0, Ldef/ash;->T:Ljava/lang/String;

    iput-object p1, p0, Ldef/ash;->j:Landroid/content/Context;

    iput-object p2, p0, Ldef/ash;->bFH:Landroid/content/Intent;

    invoke-static {}, Ldef/asj;->c()Z

    move-result p1

    if-eqz p1, :cond_0

    :try_start_0
    const-string p1, "loc"

    invoke-static {p1}, Ldef/asj;->ej(Ljava/lang/String;)Ldef/ast;

    move-result-object p1

    iget-object p2, p0, Ldef/ash;->j:Landroid/content/Context;

    invoke-static {p2, p1}, Ldef/asd;->h(Landroid/content/Context;Ldef/ast;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    :try_start_1
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    if-nez p1, :cond_1

    new-instance p1, Ldef/ash$d;

    iget-object p2, p0, Ldef/ash;->j:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p0, p2}, Ldef/ash$d;-><init>(Ldef/ash;Landroid/os/Looper;)V

    :goto_0
    iput-object p1, p0, Ldef/ash;->bFA:Ldef/ash$d;

    goto :goto_1

    :cond_1
    new-instance p1, Ldef/ash$d;

    invoke-direct {p1, p0}, Ldef/ash$d;-><init>(Ldef/ash;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception p1

    const-string p2, "AMapLocationManager"

    const-string v0, "init 1"

    invoke-static {p1, p2, v0}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    :try_start_2
    new-instance p1, Ldef/ash$b;

    const-string p2, "amapLocManagerThread"

    invoke-direct {p1, p2}, Ldef/ash$b;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Ldef/ash;->bFL:Ldef/ash$b;

    iget-object p1, p0, Ldef/ash;->bFL:Ldef/ash$b;

    const/4 p2, 0x5

    invoke-virtual {p1, p2}, Ldef/ash$b;->setPriority(I)V

    iget-object p1, p0, Ldef/ash;->bFL:Ldef/ash$b;

    invoke-virtual {p1}, Ldef/ash$b;->start()V

    iget-object p1, p0, Ldef/ash;->bFL:Ldef/ash$b;

    invoke-virtual {p1}, Ldef/ash$b;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p0, p1}, Ldef/ash;->b(Landroid/os/Looper;)Ldef/ash$a;

    move-result-object p1

    iput-object p1, p0, Ldef/ash;->bFW:Ldef/ash$a;

    new-instance p1, Landroid/os/Messenger;

    iget-object p2, p0, Ldef/ash;->bFA:Ldef/ash$d;

    invoke-direct {p1, p2}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iput-object p1, p0, Ldef/ash;->bFG:Landroid/os/Messenger;
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception p1

    const-string p2, "AMapLocationManager"

    const-string v0, "init 5"

    invoke-static {p1, p2, v0}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_2
    iget-object p1, p0, Ldef/ash;->bFH:Landroid/content/Intent;

    invoke-direct {p0, p1}, Ldef/ash;->a(Landroid/content/Intent;)V

    :try_start_3
    new-instance p1, Ldef/aso;

    iget-object p2, p0, Ldef/ash;->j:Landroid/content/Context;

    invoke-direct {p1, p2}, Ldef/aso;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ldef/ash;->bFE:Ldef/aso;
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_3

    :catch_3
    move-exception p1

    const-string p2, "AMapLocationManager"

    const-string v0, "init 2"

    invoke-static {p1, p2, v0}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_3
    :try_start_4
    new-instance p1, Ldef/asn;

    iget-object p2, p0, Ldef/ash;->j:Landroid/content/Context;

    iget-object v0, p0, Ldef/ash;->bFA:Ldef/ash$d;

    invoke-direct {p1, p2, v0}, Ldef/asn;-><init>(Landroid/content/Context;Ldef/ash$d;)V

    iput-object p1, p0, Ldef/ash;->bFB:Ldef/asn;
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_4

    :catch_4
    move-exception p1

    const-string p2, "AMapLocationManager"

    const-string v0, "init 3"

    invoke-static {p1, p2, v0}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_4
    :try_start_5
    new-instance p1, Ldef/ask;

    iget-object p2, p0, Ldef/ash;->j:Landroid/content/Context;

    invoke-direct {p1, p2}, Ldef/ask;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ldef/ash;->bFD:Ldef/ask;
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_5

    goto :goto_5

    :catch_5
    move-exception p1

    const-string p2, "AMapLocationManager"

    const-string v0, "init 4"

    invoke-static {p1, p2, v0}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_5
    new-instance p1, Ldef/arh;

    iget-object p2, p0, Ldef/ash;->j:Landroid/content/Context;

    invoke-direct {p1, p2}, Ldef/arh;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ldef/ash;->bFM:Ldef/arh;

    invoke-static {}, Ldef/asm;->WH()Ldef/asm;

    move-result-object p1

    iput-object p1, p0, Ldef/ash;->bFP:Ldef/asm;

    return-void
.end method

.method private static a(Lcom/amap/api/location/AMapLocation;I)Ldef/ash$c;
    .locals 1

    new-instance v0, Ldef/ash$c;

    invoke-direct {v0, p0, p1}, Ldef/ash$c;-><init>(Lcom/amap/api/location/AMapLocation;I)V

    return-object v0
.end method

.method private a(I)V
    .locals 2

    iget-object p1, p0, Ldef/ash;->bFR:Ljava/lang/Object;

    monitor-enter p1

    :try_start_0
    iget-object v0, p0, Ldef/ash;->bFW:Ldef/ash$a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/ash;->bFW:Ldef/ash$a;

    const/16 v1, 0x3f8

    invoke-virtual {v0, v1}, Ldef/ash$a;->removeMessages(I)V

    :cond_0
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p1

    throw v0
.end method

.method private a(ILandroid/os/Bundle;)V
    .locals 2

    if-nez p2, :cond_0

    :try_start_0
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    goto :goto_0

    :catch_0
    move-exception p1

    goto :goto_1

    :cond_0
    :goto_0
    iget-object v0, p0, Ldef/ash;->K:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/ash;->j:Landroid/content/Context;

    invoke-static {v0}, Ldef/asj;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/ash;->K:Ljava/lang/String;

    :cond_1
    const-string v0, "c"

    iget-object v1, p0, Ldef/ash;->K:Ljava/lang/String;

    invoke-virtual {p2, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    iput p1, v0, Landroid/os/Message;->what:I

    invoke-virtual {v0, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object p1, p0, Ldef/ash;->bFG:Landroid/os/Messenger;

    iput-object p1, v0, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    iget-object p1, p0, Ldef/ash;->bFF:Landroid/os/Messenger;

    if-eqz p1, :cond_2

    iget-object p1, p0, Ldef/ash;->bFF:Landroid/os/Messenger;

    invoke-virtual {p1, v0}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    return-void

    :goto_1
    const-string p2, "AMapLocationManager"

    const-string v0, "sendLocMessage"

    invoke-static {p1, p2, v0}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(ILjava/lang/Object;J)V
    .locals 2

    iget-object v0, p0, Ldef/ash;->bFR:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Ldef/ash;->bFW:Ldef/ash$a;

    if-eqz v1, :cond_0

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    iput p1, v1, Landroid/os/Message;->what:I

    iput-object p2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object p1, p0, Ldef/ash;->bFW:Ldef/ash$a;

    invoke-virtual {p1, v1, p3, p4}, Ldef/ash$a;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0

    throw p1
.end method

.method private a(Landroid/content/Intent;)V
    .locals 4

    if-nez p1, :cond_0

    :try_start_0
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Ldef/ash;->j:Landroid/content/Context;

    const-class v1, Lcom/amap/api/location/APSService;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_0

    :catch_0
    move-exception p1

    goto :goto_2

    :cond_0
    :goto_0
    const-string v0, ""
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-static {}, Lcom/amap/api/location/AMapLocationClientOption;->gn()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {}, Lcom/amap/api/location/AMapLocationClientOption;->gn()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    iget-object v1, p0, Ldef/ash;->j:Landroid/content/Context;

    invoke-static {v1}, Ldef/asr;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v1

    :try_start_2
    const-string v2, "AMapLocationManager"

    const-string v3, "startServiceImpl p2"

    invoke-static {v1, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    move-object v1, v0

    :goto_1
    const-string v0, "a"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "b"

    iget-object v1, p0, Ldef/ash;->j:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, p0, Ldef/ash;->j:Landroid/content/Context;

    invoke-static {v0}, Ldef/asj;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "c"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, p0, Ldef/ash;->j:Landroid/content/Context;

    iget-object v1, p0, Ldef/ash;->bFS:Landroid/content/ServiceConnection;

    const/4 v2, 0x1

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :goto_2
    const-string v0, "AMapLocationManager"

    const-string v1, "startServiceImpl"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Lcom/amap/api/location/AMapLocation;Ljava/lang/Throwable;)V
    .locals 20

    move-object/from16 v1, p0

    :try_start_0
    invoke-static {}, Ldef/asj;->c()Z

    move-result v2

    if-eqz v2, :cond_1

    if-nez p1, :cond_1

    if-eqz p2, :cond_0

    iget-object v0, v1, Ldef/ash;->j:Landroid/content/Context;

    const-string v3, "loc"

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v3, v2}, Ldef/asd;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v0, v1, Ldef/ash;->j:Landroid/content/Context;

    const-string v2, "loc"

    const-string v3, "amaplocation is null"

    invoke-static {v0, v2, v3}, Ldef/asd;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    const/16 v2, 0x8

    if-nez p1, :cond_2

    new-instance v0, Lcom/amap/api/location/AMapLocation;

    const-string v3, ""

    invoke-direct {v0, v3}, Lcom/amap/api/location/AMapLocation;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/amap/api/location/AMapLocation;->setErrorCode(I)V

    goto :goto_0

    :cond_2
    move-object/from16 v0, p1

    :goto_0
    const-string v3, "gps"

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->getProvider()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "lbs"

    invoke-virtual {v0, v3}, Lcom/amap/api/location/AMapLocation;->setProvider(Ljava/lang/String;)V

    :cond_3
    const/4 v3, 0x0

    iput-boolean v3, v1, Ldef/ash;->bFk:Z

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_4

    iget-object v4, v1, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocationClientOption;->gA()Z

    move-result v4

    if-eqz v4, :cond_4

    iget-object v4, v1, Ldef/ash;->bFE:Ldef/aso;

    if-eqz v4, :cond_4

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->fS()I

    move-result v4

    if-eq v4, v5, :cond_4

    iget-object v4, v1, Ldef/ash;->bFE:Ldef/aso;

    iget-object v6, v1, Ldef/ash;->T:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ldef/aso;->ek(Ljava/lang/String;)Lcom/amap/api/location/AMapLocation;

    move-result-object v4

    if-eqz v4, :cond_4

    iput-boolean v5, v1, Ldef/ash;->bFk:Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_4

    goto :goto_1

    :cond_4
    move-object v4, v0

    :goto_1
    :try_start_1
    iget-object v0, v1, Ldef/ash;->bFD:Ldef/ask;

    if-eqz v0, :cond_5

    iget-object v0, v1, Ldef/ash;->bFD:Ldef/ask;

    invoke-virtual {v0, v4}, Ldef/ask;->b(Lcom/amap/api/location/AMapLocation;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    :try_start_2
    const-string v6, "AMapLocationManager"

    const-string v7, "handlerLocation part1"

    invoke-static {v0, v6, v7}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_4

    :cond_5
    :goto_2
    :try_start_3
    iget-boolean v0, v1, Ldef/ash;->m:Z

    if-eqz v0, :cond_1a

    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocation;->getTime()J

    move-result-wide v6

    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v0
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_3

    if-nez v0, :cond_13

    :try_start_4
    iget-object v0, v1, Ldef/ash;->bFI:Lcom/amap/api/location/AMapLocation;

    iput-object v4, v1, Ldef/ash;->bFV:Lcom/amap/api/location/AMapLocation;

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v10

    const-wide/16 v12, 0x0

    iput-wide v12, v1, Ldef/ash;->y:J

    iput v3, v1, Ldef/ash;->P:I

    if-eqz v0, :cond_d

    if-eqz v4, :cond_d

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->fS()I

    move-result v14

    if-ne v14, v5, :cond_d

    iget v14, v1, Ldef/ash;->h:I

    const/4 v15, 0x3

    if-gt v14, v15, :cond_6

    goto/16 :goto_5

    :cond_6
    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocation;->getAccuracy()F

    move-result v14

    const/4 v2, 0x0

    cmpg-float v14, v14, v2

    if-ltz v14, :cond_b

    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocation;->getSpeed()F

    move-result v14

    cmpg-float v14, v14, v2

    if-gez v14, :cond_7

    goto/16 :goto_4

    :cond_7
    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocation;->getTime()J

    move-result-wide v16

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->getTime()J

    move-result-wide v18

    const/4 v2, 0x0

    sub-long v8, v16, v18

    cmp-long v2, v8, v12

    if-ltz v2, :cond_d

    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocation;->fS()I

    move-result v2

    if-ne v2, v5, :cond_9

    iget-wide v12, v1, Ldef/ash;->x:J

    const/4 v2, 0x0

    sub-long v12, v10, v12

    const-wide/16 v16, 0x1388

    cmp-long v2, v12, v16

    if-gez v2, :cond_8

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->getSpeed()F

    move-result v2

    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocation;->getSpeed()F

    move-result v12

    add-float/2addr v2, v12

    long-to-float v8, v8

    mul-float v2, v2, v8

    const/high16 v8, 0x44fa0000    # 2000.0f

    div-float/2addr v2, v8

    const/high16 v8, 0x40000000    # 2.0f

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->getAccuracy()F

    move-result v9

    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocation;->getAccuracy()F

    move-result v12

    add-float/2addr v9, v12

    mul-float v9, v9, v8

    const/4 v8, 0x4

    new-array v12, v8, [D

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v13

    aput-wide v13, v12, v3

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v13

    aput-wide v13, v12, v5

    const/4 v8, 0x2

    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v13

    aput-wide v13, v12, v8

    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v13

    aput-wide v13, v12, v15

    invoke-static {v12}, Ldef/asf;->d([D)F

    move-result v8

    add-float/2addr v2, v9

    const v9, 0x453b8000    # 3000.0f

    add-float/2addr v2, v9

    cmpl-float v2, v8, v2

    if-lez v2, :cond_9

    const/4 v2, 0x1

    goto :goto_3

    :cond_8
    iput v3, v1, Ldef/ash;->h:I

    :cond_9
    const/4 v2, 0x0

    :goto_3
    if-eqz v2, :cond_d

    iget-wide v8, v1, Ldef/ash;->y:J

    const-wide/16 v12, 0x0

    cmp-long v2, v8, v12

    if-nez v2, :cond_a

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v8

    iput-wide v8, v1, Ldef/ash;->y:J

    :cond_a
    iget-wide v8, v1, Ldef/ash;->y:J

    const/4 v2, 0x0

    sub-long/2addr v10, v8

    const-wide/16 v8, 0x7530

    cmp-long v2, v10, v8

    if-gez v2, :cond_d

    iput-boolean v5, v1, Ldef/ash;->i:Z

    iput v5, v1, Ldef/ash;->P:I

    goto :goto_6

    :cond_b
    :goto_4
    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocation;->getAccuracy()F

    move-result v0

    cmpg-float v0, v0, v2

    if-gez v0, :cond_c

    invoke-virtual {v4, v2}, Lcom/amap/api/location/AMapLocation;->setAccuracy(F)V

    :cond_c
    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocation;->getSpeed()F

    move-result v0

    cmpg-float v0, v0, v2

    if-gez v0, :cond_d

    invoke-virtual {v4, v2}, Lcom/amap/api/location/AMapLocation;->setSpeed(F)V

    :cond_d
    :goto_5
    move-object v0, v4

    :goto_6
    iget v2, v1, Ldef/ash;->P:I

    invoke-static {v0, v2}, Ldef/ash;->a(Lcom/amap/api/location/AMapLocation;I)Ldef/ash$c;

    move-result-object v0

    iget-object v2, v1, Ldef/ash;->bFV:Lcom/amap/api/location/AMapLocation;

    iget v8, v1, Ldef/ash;->P:I

    invoke-static {v2, v8}, Ldef/ash;->a(Lcom/amap/api/location/AMapLocation;I)Ldef/ash$c;

    move-result-object v2

    iget-boolean v8, v1, Ldef/ash;->i:Z

    if-nez v8, :cond_f

    iget-object v2, v1, Ldef/ash;->bFT:Ljava/util/LinkedList;

    invoke-virtual {v2, v0}, Ljava/util/LinkedList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_11

    iget-object v2, v1, Ldef/ash;->bFT:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->size()I

    move-result v2

    const/4 v8, 0x5

    if-lt v2, v8, :cond_e

    iget-object v2, v1, Ldef/ash;->bFT:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    :cond_e
    iget-object v2, v1, Ldef/ash;->bFT:Ljava/util/LinkedList;

    :goto_7
    invoke-virtual {v2, v0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_f
    iget v8, v1, Ldef/ash;->P:I

    if-nez v8, :cond_10

    iget-object v2, v1, Ldef/ash;->bFT:Ljava/util/LinkedList;

    invoke-virtual {v2, v0}, Ljava/util/LinkedList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_11

    iget-object v2, v1, Ldef/ash;->bFU:Ljava/util/LinkedList;

    invoke-virtual {v2, v0}, Ljava/util/LinkedList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_11

    iget-object v2, v1, Ldef/ash;->bFU:Ljava/util/LinkedList;

    goto :goto_7

    :cond_10
    iget-object v0, v1, Ldef/ash;->bFU:Ljava/util/LinkedList;

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    iget-object v0, v1, Ldef/ash;->bFU:Ljava/util/LinkedList;

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    :cond_11
    :goto_8
    iget-object v0, v1, Ldef/ash;->bFT:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    iget-object v2, v1, Ldef/ash;->bFU:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->size()I

    move-result v2

    add-int/2addr v0, v2

    const/16 v2, 0xa

    if-lt v0, v2, :cond_13

    iget-object v0, v1, Ldef/ash;->bFT:Ljava/util/LinkedList;

    iget-object v2, v1, Ldef/ash;->bFU:Ljava/util/LinkedList;

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->addAll(Ljava/util/Collection;)Z

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v2, v1, Ldef/ash;->bFT:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_9
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_12

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ldef/ash$c;

    invoke-virtual {v8}, Ldef/ash$c;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v8, "#"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_9

    :cond_12
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v2

    sub-int/2addr v2, v5

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;

    const-string v2, "gpsstatistics"

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Ldef/asc;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v1, Ldef/ash;->bFT:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    iget-object v0, v1, Ldef/ash;->bFU:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    iput-boolean v3, v1, Ldef/ash;->i:Z
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_a

    :catch_1
    move-exception v0

    :try_start_5
    const-string v2, "AMapLocationManager"

    const-string v8, "handleMessage"

    invoke-static {v0, v2, v8}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_13
    :goto_a
    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v8

    iput-wide v8, v1, Ldef/ash;->x:J

    iput-object v4, v1, Ldef/ash;->bFI:Lcom/amap/api/location/AMapLocation;

    invoke-virtual {v4, v6, v7}, Lcom/amap/api/location/AMapLocation;->setTime(J)V

    invoke-direct {v1, v4}, Ldef/ash;->b(Lcom/amap/api/location/AMapLocation;)V

    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocation;->fS()I

    move-result v0

    if-ne v0, v5, :cond_14

    const/4 v0, 0x0

    iput-object v0, v1, Ldef/ash;->T:Ljava/lang/String;

    iget-object v0, v1, Ldef/ash;->bFB:Ldef/asn;

    iget v0, v0, Ldef/asn;->i:I

    invoke-static {v4, v0}, Ldef/asf;->a(Landroid/location/Location;I)Z

    move-result v0

    goto :goto_b

    :cond_14
    const/4 v0, 0x0

    :goto_b
    if-nez v0, :cond_15

    iget-boolean v0, v1, Ldef/ash;->bFk:Z

    if-nez v0, :cond_15

    new-instance v0, Ldef/ars;

    invoke-direct {v0}, Ldef/ars;-><init>()V

    invoke-virtual {v0, v4}, Ldef/ars;->b(Lcom/amap/api/location/AMapLocation;)V

    iget-object v2, v1, Ldef/ash;->T:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ldef/ars;->a(Ljava/lang/String;)V

    iget-object v2, v1, Ldef/ash;->bFE:Ldef/aso;

    invoke-virtual {v2, v0}, Ldef/aso;->a(Ldef/ars;)V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_3

    :cond_15
    :try_start_6
    invoke-static {}, Ldef/arz;->Wx()Z

    move-result v0

    if-nez v0, :cond_16

    goto :goto_d

    :cond_16
    iget v0, v1, Ldef/ash;->A:I

    const/4 v2, 0x4

    if-eq v0, v2, :cond_17

    const/16 v2, 0x8

    if-eq v0, v2, :cond_17

    packed-switch v0, :pswitch_data_0

    const/4 v5, 0x0

    goto :goto_c

    :cond_17
    :pswitch_0
    const/4 v3, 0x1

    :goto_c
    :pswitch_1
    if-eqz v5, :cond_19

    iget-object v0, v1, Ldef/ash;->bFJ:Lorg/json/JSONArray;

    if-nez v0, :cond_18

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    iput-object v0, v1, Ldef/ash;->bFJ:Lorg/json/JSONArray;

    :cond_18
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "lon"

    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v5

    invoke-virtual {v0, v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "lat"

    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v5

    invoke-virtual {v0, v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "type"

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "timestamp"

    invoke-static {}, Ldef/asf;->a()J

    move-result-wide v5

    invoke-virtual {v0, v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-object v2, v1, Ldef/ash;->bFJ:Lorg/json/JSONArray;

    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v0

    iput-object v0, v1, Ldef/ash;->bFJ:Lorg/json/JSONArray;

    iget-object v0, v1, Ldef/ash;->bFJ:Lorg/json/JSONArray;

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/16 v2, 0xa

    if-lt v0, v2, :cond_19

    invoke-direct/range {p0 .. p0}, Ldef/ash;->g()V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_2

    goto :goto_d

    :catch_2
    move-exception v0

    :try_start_7
    const-string v2, "AMapLocationManager"

    const-string v3, "handlerOfflineLog"

    invoke-static {v0, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_19
    :goto_d
    iget-object v0, v1, Ldef/ash;->j:Landroid/content/Context;

    iget v2, v1, Ldef/ash;->A:I

    invoke-static {v0, v2, v4}, Ldef/asc;->a(Landroid/content/Context;ILcom/amap/api/location/AMapLocation;)V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_3

    goto :goto_e

    :catch_3
    move-exception v0

    :try_start_8
    const-string v2, "AMapLocationManager"

    const-string v3, "handlerLocation part2"

    invoke-static {v0, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1a
    :goto_e
    iget-object v0, v1, Ldef/ash;->j:Landroid/content/Context;

    invoke-static {v0}, Ldef/asd;->b(Landroid/content/Context;)V

    iget-object v0, v1, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->gq()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-direct/range {p0 .. p0}, Ldef/ash;->j()V
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_8} :catch_4

    :cond_1b
    return-void

    :catch_4
    move-exception v0

    const-string v2, "AMapLocationManager"

    const-string v3, "handlerLocation part3"

    invoke-static {v0, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private a(Lcom/amap/api/location/AMapLocation;Z)V
    .locals 2

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result p1

    if-nez p1, :cond_0

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v0

    iput-wide v0, p0, Ldef/ash;->v:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Ldef/ash;->d:Z

    if-eqz p2, :cond_0

    iget p2, p0, Ldef/ash;->h:I

    add-int/2addr p2, p1

    iput p2, p0, Ldef/ash;->h:I

    :cond_0
    return-void
.end method

.method static synthetic a(Ldef/ash;)V
    .locals 5

    :try_start_0
    iget-object v0, p0, Ldef/ash;->j:Landroid/content/Context;

    const-string v1, "android.permission.SYSTEM_ALERT_WINDOW"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/ash;->j:Landroid/content/Context;

    instance-of v0, v0, Landroid/app/Activity;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_4

    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Ldef/ash;->j:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-static {}, Ldef/arz;->g()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v3, ""

    invoke-static {}, Ldef/arz;->h()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-static {}, Ldef/arz;->h()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-static {}, Ldef/arz;->h()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ldef/ash$2;

    invoke-direct {v4, p0}, Ldef/ash$2;-><init>(Ldef/ash;)V

    invoke-virtual {v1, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    :cond_2
    invoke-static {}, Ldef/arz;->i()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ldef/ash$3;

    invoke-direct {v4, p0}, Ldef/ash$3;-><init>(Ldef/ash;)V

    invoke-virtual {v1, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    if-eqz v0, :cond_3

    invoke-virtual {v1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v3, 0x7d3

    invoke-virtual {v0, v3}, Landroid/view/Window;->setType(I)V

    :cond_3
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    goto :goto_1

    :cond_4
    invoke-direct {p0}, Ldef/ash;->h()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    invoke-direct {p0}, Ldef/ash;->h()V

    const-string p0, "AMapLocationManager"

    const-string v1, "showDialog"

    invoke-static {v0, p0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method static synthetic a(Ldef/ash;ILjava/lang/Object;J)V
    .locals 0

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2, p3, p4}, Ldef/ash;->a(ILjava/lang/Object;J)V

    return-void
.end method

.method static synthetic a(Ldef/ash;Landroid/app/PendingIntent;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Ldef/ash;->bFD:Ldef/ask;

    if-eqz v0, :cond_2

    iget-object p0, p0, Ldef/ash;->bFD:Ldef/ask;

    if-eqz p1, :cond_2

    iget-object v0, p0, Ldef/ask;->bGl:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object p0, p0, Ldef/ask;->bGl:Ljava/util/Hashtable;

    invoke-virtual {p0, p1}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    nop

    :cond_2
    :goto_0
    return-void
.end method

.method static synthetic a(Ldef/ash;Landroid/os/Bundle;)V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    iput v0, p0, Ldef/ash;->h:I

    if-eqz p1, :cond_1

    const-string v2, "locationJson"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/amap/api/location/AMapLocation;

    const-string v4, ""

    invoke-direct {v3, v4}, Lcom/amap/api/location/AMapLocation;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v3, v4}, Ldef/asj;->a(Lcom/amap/api/location/AMapLocation;Lorg/json/JSONObject;)V

    const-string v2, "nb"

    invoke-static {v4, v2}, Ldef/asf;->f(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "nb"

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Ldef/ash;->T:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iput-object v1, p0, Ldef/ash;->T:Ljava/lang/String;

    :goto_0
    const-string v2, "originalLocType"

    invoke-virtual {p1, v2, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Ldef/ash;->A:I

    invoke-virtual {v3}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {v3}, Lcom/amap/api/location/AMapLocation;->fY()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    iput-object v3, p0, Ldef/ash;->bFX:Lcom/amap/api/location/AMapLocation;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    goto :goto_1

    :cond_1
    move-object v3, v1

    goto :goto_2

    :catch_1
    move-exception p1

    move-object v3, v1

    :goto_1
    move-object v1, p1

    const-string p1, "AMapLocationManager$MHandler"

    const-string v0, "handleMessage LBS_LOCATIONSUCCESS"

    invoke-static {v1, p1, v0}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_2
    invoke-direct {p0, v3, v1}, Ldef/ash;->a(Lcom/amap/api/location/AMapLocation;Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic a(Ldef/ash;Landroid/os/Message;)V
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/location/AMapLocation;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->fS()I

    move-result v2

    iput v2, p0, Ldef/ash;->A:I

    const/4 v2, 0x1

    invoke-direct {p0, p1, v2}, Ldef/ash;->a(Lcom/amap/api/location/AMapLocation;Z)V

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v3

    const/16 v4, 0xf

    if-ne v3, v4, :cond_0

    sget-object v3, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Device_Sensors:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    iget-object v4, p0, Ldef/ash;->bFQ:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    invoke-virtual {v3, v4}, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    return-void

    :cond_0
    iget-object v3, p0, Ldef/ash;->bFB:Ldef/asn;

    iget v3, v3, Ldef/asn;->i:I

    const/4 v4, 0x4

    if-lt v3, v4, :cond_1

    invoke-virtual {p1, v2}, Lcom/amap/api/location/AMapLocation;->E(I)V

    goto :goto_0

    :cond_1
    iget-object v2, p0, Ldef/ash;->bFB:Ldef/asn;

    iget v2, v2, Ldef/asn;->i:I

    if-nez v2, :cond_2

    const/4 v2, -0x1

    invoke-virtual {p1, v2}, Lcom/amap/api/location/AMapLocation;->E(I)V

    goto :goto_0

    :cond_2
    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->E(I)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    :goto_0
    move-object v2, v1

    goto :goto_2

    :catch_0
    move-exception v2

    goto :goto_1

    :catch_1
    move-exception p1

    move-object v2, p1

    move-object p1, v1

    :goto_1
    const-string v3, "AMapLocationManager$ActionHandler"

    const-string v4, "handleMessage GPS_LOCATIONSUCCESS"

    invoke-static {v2, v3, v4}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_2
    iget-boolean v3, p0, Ldef/ash;->q:Z

    if-eqz v3, :cond_3

    iget-object v3, p0, Ldef/ash;->bFF:Landroid/os/Messenger;

    if-eqz v3, :cond_3

    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    const-string v4, "extraJson"

    iget-object v5, p0, Ldef/ash;->R:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v0, v3}, Ldef/ash;->a(ILandroid/os/Bundle;)V

    iput-boolean v0, p0, Ldef/ash;->q:Z

    :cond_3
    iget-object v0, p0, Ldef/ash;->bFX:Lcom/amap/api/location/AMapLocation;

    invoke-direct {p0, p1, v0}, Ldef/ash;->b(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)V

    invoke-direct {p0, p1, v2}, Ldef/ash;->a(Lcom/amap/api/location/AMapLocation;Ljava/lang/Throwable;)V

    :try_start_2
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getAltitude()D

    move-result-wide v2

    iput-wide v2, p0, Ldef/ash;->bFO:D

    iget-boolean p1, p0, Ldef/ash;->E:Z

    if-nez p1, :cond_4

    const/16 p1, 0x3fb

    const-wide/16 v2, 0x0

    invoke-direct {p0, p1, v1, v2, v3}, Ldef/ash;->a(ILjava/lang/Object;J)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :cond_4
    iget-boolean p1, p0, Ldef/ash;->bFK:Z

    if-eqz p1, :cond_5

    const/4 p1, 0x7

    invoke-direct {p0, p1, v1}, Ldef/ash;->a(ILandroid/os/Bundle;)V

    :cond_5
    return-void
.end method

.method static synthetic a(Ldef/ash;Lcom/amap/api/fence/GeoFence;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Ldef/ash;->bFD:Ldef/ask;

    if-eqz v0, :cond_1

    iget-object p0, p0, Ldef/ash;->bFD:Ldef/ask;

    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->fA()Landroid/app/PendingIntent;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Ldef/ask;->a(Lcom/amap/api/fence/GeoFence;Landroid/app/PendingIntent;)Z

    :cond_1
    return-void
.end method

.method static synthetic a(Ldef/ash;Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ldef/ash;->b(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)V

    return-void
.end method

.method static synthetic a(Ldef/ash;Lcom/amap/api/location/AMapLocation;Z)V
    .locals 0

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Ldef/ash;->a(Lcom/amap/api/location/AMapLocation;Z)V

    return-void
.end method

.method static synthetic a(Ldef/ash;Lcom/amap/api/location/b;)V
    .locals 1

    if-eqz p1, :cond_2

    iget-object v0, p0, Ldef/ash;->bFC:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/ash;->bFC:Ljava/util/ArrayList;

    :cond_0
    iget-object v0, p0, Ldef/ash;->bFC:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object p0, p0, Ldef/ash;->bFC:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "listener\u53c2\u6570\u4e0d\u80fd\u4e3anull"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic a(Ldef/ash;Z)Z
    .locals 0

    iput-boolean p1, p0, Ldef/ash;->l:Z

    return p1
.end method

.method private b(Landroid/os/Looper;)Ldef/ash$a;
    .locals 2

    iget-object v0, p0, Ldef/ash;->bFR:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    new-instance v1, Ldef/ash$a;

    invoke-direct {v1, p0, p1}, Ldef/ash$a;-><init>(Ldef/ash;Landroid/os/Looper;)V

    iput-object v1, p0, Ldef/ash;->bFW:Ldef/ash$a;

    iget-object p1, p0, Ldef/ash;->bFW:Ldef/ash$a;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit v0

    throw p1
.end method

.method private b(Lcom/amap/api/location/AMapLocation;)V
    .locals 2

    :try_start_0
    const-string v0, "gps"

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getProvider()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Ldef/ash;->f()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getAltitude()D

    move-result-wide v0

    invoke-static {v0, v1}, Ldef/asf;->c(D)D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/amap/api/location/AMapLocation;->setAltitude(D)V

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getBearing()F

    move-result v0

    invoke-static {v0}, Ldef/asf;->au(F)F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setBearing(F)V

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getSpeed()F

    move-result v0

    invoke-static {v0}, Ldef/asf;->au(F)F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setSpeed(F)V

    iget-object v0, p0, Ldef/ash;->bFC:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/location/b;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-interface {v1, p1}, Lcom/amap/api/location/b;->a(Lcom/amap/api/location/AMapLocation;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_1
    :cond_1
    return-void
.end method

.method private b(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)V
    .locals 6

    invoke-static {p1}, Ldef/asf;->c(Lcom/amap/api/location/AMapLocation;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "lat"

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string v1, "lon"

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    :cond_1
    iget-object v1, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->gr()Z

    move-result v1

    const/16 v2, 0xa

    if-eqz v1, :cond_2

    if-nez p2, :cond_2

    invoke-direct {p0, v2, v0}, Ldef/ash;->a(ILandroid/os/Bundle;)V

    return-void

    :cond_2
    if-eqz p2, :cond_4

    iget-object v1, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->gr()Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v1, 0x4

    new-array v1, v1, [D

    const/4 v3, 0x0

    invoke-virtual {p2}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v4

    aput-wide v4, v1, v3

    const/4 v3, 0x1

    invoke-virtual {p2}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v4

    aput-wide v4, v1, v3

    const/4 v3, 0x2

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v4

    aput-wide v4, v1, v3

    const/4 v3, 0x3

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v4

    aput-wide v4, v1, v3

    invoke-static {v1}, Ldef/asf;->d([D)F

    move-result v1

    iget v3, p0, Ldef/ash;->e:I

    int-to-float v3, v3

    cmpg-float v3, v1, v3

    if-gez v3, :cond_3

    invoke-static {p1, p2}, Ldef/asj;->c(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)Lcom/amap/api/location/AMapLocation;

    :cond_3
    iget p1, p0, Ldef/ash;->f:I

    int-to-float p1, p1

    cmpl-float p1, v1, p1

    if-lez p1, :cond_4

    invoke-direct {p0, v2, v0}, Ldef/ash;->a(ILandroid/os/Bundle;)V

    :cond_4
    return-void
.end method

.method static synthetic b(Ldef/ash;)V
    .locals 0

    invoke-direct {p0}, Ldef/ash;->h()V

    return-void
.end method

.method static synthetic b(Ldef/ash;Lcom/amap/api/fence/GeoFence;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Ldef/ash;->bFD:Ldef/ask;

    if-eqz v0, :cond_1

    iget-object p0, p0, Ldef/ash;->bFD:Ldef/ask;

    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->fA()Landroid/app/PendingIntent;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->fx()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Ldef/ask;->b(Landroid/app/PendingIntent;Ljava/lang/String;)Z

    :cond_1
    return-void
.end method

.method static synthetic b(Ldef/ash;Lcom/amap/api/location/b;)V
    .locals 1

    iget-object v0, p0, Ldef/ash;->bFC:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Ldef/ash;->bFC:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/ash;->bFC:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_0
    iget-object p1, p0, Ldef/ash;->bFC:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-direct {p0}, Ldef/ash;->j()V

    :cond_1
    return-void
.end method

.method static synthetic b(Ldef/ash;Z)Z
    .locals 0

    iput-boolean p1, p0, Ldef/ash;->bFK:Z

    return p1
.end method

.method static synthetic c(Ldef/ash;)V
    .locals 0

    invoke-direct {p0}, Ldef/ash;->i()V

    return-void
.end method

.method static synthetic d(Ldef/ash;)V
    .locals 0

    invoke-direct {p0}, Ldef/ash;->j()V

    return-void
.end method

.method static synthetic e(Ldef/ash;)V
    .locals 5

    const/4 v0, 0x1

    iput-boolean v0, p0, Ldef/ash;->p:Z

    iput-boolean v0, p0, Ldef/ash;->q:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Ldef/ash;->l:Z

    invoke-direct {p0}, Ldef/ash;->j()V

    iget-object v1, p0, Ldef/ash;->j:Landroid/content/Context;

    invoke-static {v1}, Ldef/asc;->a(Landroid/content/Context;)V

    iget-object v1, p0, Ldef/ash;->bFE:Ldef/aso;

    invoke-virtual {v1}, Ldef/aso;->b()V

    const/4 v1, 0x0

    iput-object v1, p0, Ldef/ash;->bFE:Ldef/aso;

    iget-object v2, p0, Ldef/ash;->bFD:Ldef/ask;

    if-eqz v2, :cond_0

    iget-object v2, p0, Ldef/ash;->bFD:Ldef/ask;

    iget-object v2, v2, Ldef/ask;->bGl:Ljava/util/Hashtable;

    invoke-virtual {v2}, Ljava/util/Hashtable;->clear()V

    :cond_0
    iget-object v2, p0, Ldef/ash;->bFS:Landroid/content/ServiceConnection;

    if-eqz v2, :cond_1

    iget-object v2, p0, Ldef/ash;->j:Landroid/content/Context;

    iget-object v3, p0, Ldef/ash;->bFS:Landroid/content/ServiceConnection;

    invoke-virtual {v2, v3}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    :cond_1
    iget-object v2, p0, Ldef/ash;->bFC:Ljava/util/ArrayList;

    if-eqz v2, :cond_2

    iget-object v2, p0, Ldef/ash;->bFC:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iput-object v1, p0, Ldef/ash;->bFC:Ljava/util/ArrayList;

    :cond_2
    iput-object v1, p0, Ldef/ash;->bFS:Landroid/content/ServiceConnection;

    iget-object v2, p0, Ldef/ash;->bFR:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iget-object v3, p0, Ldef/ash;->bFW:Ldef/ash$a;

    if-eqz v3, :cond_3

    iget-object v3, p0, Ldef/ash;->bFW:Ldef/ash$a;

    invoke-virtual {v3, v1}, Ldef/ash$a;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_3
    iput-object v1, p0, Ldef/ash;->bFW:Ldef/ash$a;

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v2, p0, Ldef/ash;->bFL:Ldef/ash$b;

    if-eqz v2, :cond_5

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x12

    if-lt v2, v3, :cond_4

    :try_start_1
    iget-object v2, p0, Ldef/ash;->bFL:Ldef/ash$b;

    const-class v3, Landroid/os/HandlerThread;

    const-string v4, "quitSafely"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v2, v3, v4, v0}, Ldef/aqh;->a(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    :cond_4
    iget-object v0, p0, Ldef/ash;->bFL:Ldef/ash$b;

    invoke-virtual {v0}, Ldef/ash$b;->quit()Z

    :cond_5
    :goto_0
    iput-object v1, p0, Ldef/ash;->bFL:Ldef/ash$b;

    iget-object v0, p0, Ldef/ash;->bFA:Ldef/ash$d;

    if-eqz v0, :cond_6

    iget-object v0, p0, Ldef/ash;->bFA:Ldef/ash$d;

    invoke-virtual {v0, v1}, Ldef/ash$d;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_6
    invoke-virtual {p0}, Ldef/ash;->d()V

    iget-object v0, p0, Ldef/ash;->bFM:Ldef/arh;

    if-eqz v0, :cond_7

    iget-object v0, p0, Ldef/ash;->bFM:Ldef/arh;

    invoke-virtual {v0}, Ldef/arh;->f()V

    iput-object v1, p0, Ldef/ash;->bFM:Ldef/arh;

    :cond_7
    return-void

    :catchall_0
    move-exception p0

    monitor-exit v2

    throw p0
.end method

.method private e()Z
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    :cond_0
    const/4 v2, 0x1

    :try_start_0
    iget-object v3, p0, Ldef/ash;->bFF:Landroid/os/Messenger;

    if-nez v3, :cond_1

    const-wide/16 v3, 0x64

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    add-int/2addr v1, v2

    const/16 v3, 0x32

    if-lt v1, v3, :cond_0

    :cond_1
    iget-object v1, p0, Ldef/ash;->bFF:Landroid/os/Messenger;

    if-nez v1, :cond_2

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    new-instance v4, Lcom/amap/api/location/AMapLocation;

    const-string v5, ""

    invoke-direct {v4, v5}, Lcom/amap/api/location/AMapLocation;-><init>(Ljava/lang/String;)V

    const/16 v5, 0xa

    invoke-virtual {v4, v5}, Lcom/amap/api/location/AMapLocation;->setErrorCode(I)V

    const-string v5, "\u8bf7\u68c0\u67e5\u914d\u7f6e\u6587\u4ef6\u662f\u5426\u914d\u7f6e\u670d\u52a1"

    invoke-virtual {v4, v5}, Lcom/amap/api/location/AMapLocation;->aj(Ljava/lang/String;)V

    const-string v5, "locationJson"

    invoke-virtual {v4, v2}, Lcom/amap/api/location/AMapLocation;->H(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v5, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iput v2, v1, Landroid/os/Message;->what:I

    iget-object v2, p0, Ldef/ash;->bFA:Ldef/ash$d;

    invoke-virtual {v2, v1}, Ldef/ash$d;->sendMessage(Landroid/os/Message;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_2
    const/4 v0, 0x1

    goto :goto_0

    :catch_0
    move-exception v1

    const-string v2, "AMapLocationManager"

    const-string v3, "checkAPSManager"

    invoke-static {v1, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return v0
.end method

.method private f()Z
    .locals 5

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v0

    iget-wide v2, p0, Ldef/ash;->v:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x2710

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic f(Ldef/ash;)Z
    .locals 0

    invoke-direct {p0}, Ldef/ash;->f()Z

    move-result p0

    return p0
.end method

.method private declared-synchronized g()V
    .locals 4

    monitor-enter p0

    :try_start_0
    invoke-static {}, Ldef/arz;->Wx()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-object v0, p0, Ldef/ash;->bFJ:Lorg/json/JSONArray;

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/ash;->bFJ:Lorg/json/JSONArray;

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_1

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "detail"

    iget-object v2, p0, Ldef/ash;->bFJ:Lorg/json/JSONArray;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "loc"

    invoke-static {v1}, Ldef/asj;->ej(Ljava/lang/String;)Ldef/ast;

    move-result-object v1

    new-instance v2, Ldef/aqx;

    iget-object v3, p0, Ldef/ash;->j:Landroid/content/Context;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v3, v1, v0}, Ldef/aqx;-><init>(Landroid/content/Context;Ldef/ast;Ljava/lang/String;)V

    iget-object v0, p0, Ldef/ash;->j:Landroid/content/Context;

    invoke-static {v2, v0}, Ldef/aqy;->a(Ldef/aqx;Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-object v0, p0, Ldef/ash;->bFJ:Lorg/json/JSONArray;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_2
    const-string v1, "AMapLocationManager"

    const-string v2, "writeOfflineLog"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-void

    :goto_0
    monitor-exit p0

    throw v0
.end method

.method static synthetic g(Ldef/ash;)V
    .locals 10

    const/4 v0, 0x0

    const/16 v1, 0x3f8

    const-wide/16 v2, 0x3e8

    :try_start_0
    iget-boolean v4, p0, Ldef/ash;->p:Z

    if-eqz v4, :cond_2

    const/4 v4, 0x0

    iput-boolean v4, p0, Ldef/ash;->p:Z

    new-instance v5, Ldef/arc;

    invoke-direct {v5}, Ldef/arc;-><init>()V

    invoke-direct {p0, v5}, Ldef/ash;->l(Ldef/arc;)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object v5

    invoke-direct {p0}, Ldef/ash;->e()Z

    move-result v6

    if-eqz v6, :cond_4

    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    const-string v7, "0"

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->fS()I

    move-result v8

    const/4 v9, 0x2

    if-eq v8, v9, :cond_0

    invoke-virtual {v5}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->fS()I

    move-result v5

    const/4 v8, 0x4

    if-ne v5, v8, :cond_1

    :cond_0
    const-string v7, "1"

    :cond_1
    const-string v5, "isCacheLoc"

    invoke-virtual {v6, v5, v7}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "extraJson"

    iget-object v7, p0, Ldef/ash;->R:Ljava/lang/String;

    invoke-virtual {v6, v5, v7}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v4, v6}, Ldef/ash;->a(ILandroid/os/Bundle;)V

    goto :goto_0

    :cond_2
    invoke-direct {p0}, Ldef/ash;->e()Z

    move-result v4

    if-eqz v4, :cond_4

    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    const-string v5, "extraJson"

    iget-object v6, p0, Ldef/ash;->R:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v5, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v5}, Lcom/amap/api/location/AMapLocationClientOption;->gC()Z

    move-result v5

    if-eqz v5, :cond_3

    const-string v5, "e"

    iget-wide v6, p0, Ldef/ash;->bFO:D

    invoke-virtual {v4, v5, v6, v7}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string v5, "f"

    iget v6, p0, Ldef/ash;->bFN:F

    invoke-virtual {v4, v5, v6}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    :cond_3
    const/4 v5, 0x1

    invoke-direct {p0, v5, v4}, Ldef/ash;->a(ILandroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    :goto_0
    :try_start_1
    iget-object v4, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocationClientOption;->gq()Z

    move-result v4

    if-nez v4, :cond_6

    iget-object v4, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocationClientOption;->gu()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v4

    sget-object v5, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Device_Sensors:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    if-eq v4, v5, :cond_6

    iget-object v4, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocationClientOption;->gp()J

    move-result-wide v4

    cmp-long v6, v4, v2

    if-gez v6, :cond_5

    goto :goto_1

    :cond_5
    iget-object v2, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->gp()J

    move-result-wide v2

    :goto_1
    invoke-direct {p0, v1, v0, v2, v3}, Ldef/ash;->a(ILjava/lang/Object;J)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_6
    return-void

    :catchall_0
    move-exception v4

    goto :goto_3

    :catch_1
    move-exception v4

    :try_start_2
    const-string v5, "AMapLocationManager"

    const-string v6, "doLBSLocation"

    invoke-static {v4, v5, v6}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    iget-object v4, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocationClientOption;->gq()Z

    move-result v4

    if-nez v4, :cond_8

    iget-object v4, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocationClientOption;->gu()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v4

    sget-object v5, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Device_Sensors:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    if-eq v4, v5, :cond_8

    iget-object v4, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocationClientOption;->gp()J

    move-result-wide v4

    cmp-long v6, v4, v2

    if-gez v6, :cond_7

    goto :goto_2

    :cond_7
    iget-object v2, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->gp()J

    move-result-wide v2

    :goto_2
    invoke-direct {p0, v1, v0, v2, v3}, Ldef/ash;->a(ILjava/lang/Object;J)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2

    :catch_2
    :cond_8
    return-void

    :goto_3
    :try_start_4
    iget-object v5, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v5}, Lcom/amap/api/location/AMapLocationClientOption;->gq()Z

    move-result v5

    if-nez v5, :cond_a

    iget-object v5, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v5}, Lcom/amap/api/location/AMapLocationClientOption;->gu()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v5

    sget-object v6, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Device_Sensors:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    if-eq v5, v6, :cond_a

    iget-object v5, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v5}, Lcom/amap/api/location/AMapLocationClientOption;->gp()J

    move-result-wide v5

    cmp-long v7, v5, v2

    if-gez v7, :cond_9

    goto :goto_4

    :cond_9
    iget-object v2, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->gp()J

    move-result-wide v2

    :goto_4
    invoke-direct {p0, v1, v0, v2, v3}, Ldef/ash;->a(ILjava/lang/Object;J)V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_3

    :catch_3
    :cond_a
    throw v4
.end method

.method private h()V
    .locals 5

    const/high16 v0, 0x10000000

    :try_start_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    new-instance v2, Landroid/content/ComponentName;

    const-string v3, "com.autonavi.minimap"

    invoke-static {}, Ldef/arz;->l()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    invoke-static {}, Ldef/arz;->j()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    iget-object v2, p0, Ldef/ash;->j:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v1

    const-string v2, "AMapLocationManager"

    const-string v3, "callAMap part1"

    invoke-static {v1, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :try_start_1
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-static {}, Ldef/arz;->k()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    iget-object v0, p0, Ldef/ash;->j:Landroid/content/Context;

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    :catch_1
    move-exception v0

    const-string v1, "AMapLocationManager"

    const-string v2, "callAMap part2"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic h(Ldef/ash;)V
    .locals 3

    iget-object v0, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    iget-object v1, p0, Ldef/ash;->j:Landroid/content/Context;

    invoke-static {v0}, Ldef/asj;->b(Lcom/amap/api/location/AMapLocationClientOption;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/ash;->R:Ljava/lang/String;

    iget-object v0, p0, Ldef/ash;->bFB:Ldef/asn;

    iget-object v1, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    iput-object v1, v0, Ldef/asn;->bGo:Lcom/amap/api/location/AMapLocationClientOption;

    iget-object v1, v0, Ldef/asn;->bGo:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->gu()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v1

    sget-object v2, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Device_Sensors:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    if-eq v1, v2, :cond_0

    iget-object v1, v0, Ldef/asn;->a:Landroid/os/Handler;

    if-eqz v1, :cond_0

    iget-object v0, v0, Ldef/asn;->a:Landroid/os/Handler;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    iget-boolean v0, p0, Ldef/ash;->m:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->gu()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v0

    iget-object v1, p0, Ldef/ash;->bFQ:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Ldef/ash;->j()V

    invoke-direct {p0}, Ldef/ash;->i()V

    :cond_1
    iget-object v0, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->gu()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v0

    iput-object v0, p0, Ldef/ash;->bFQ:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    return-void
.end method

.method private i()V
    .locals 6

    iget-object v0, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    if-nez v0, :cond_0

    new-instance v0, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v0}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object v0, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    :cond_0
    iget-boolean v0, p0, Ldef/ash;->m:Z

    if-eqz v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldef/ash;->m:Z

    sget-object v0, Ldef/ash$4;->a:[I

    iget-object v1, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->gu()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/16 v1, 0x3f7

    const/16 v2, 0x3f8

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    invoke-direct {p0, v1, v5, v3, v4}, Ldef/ash;->a(ILjava/lang/Object;J)V

    iget-object v0, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->gx()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->gq()Z

    move-result v0

    if-eqz v0, :cond_2

    const-wide/16 v3, 0x7530

    goto :goto_0

    :pswitch_1
    invoke-direct {p0, v2}, Ldef/ash;->a(I)V

    invoke-direct {p0, v1, v5, v3, v4}, Ldef/ash;->a(ILjava/lang/Object;J)V

    goto :goto_1

    :pswitch_2
    const/16 v0, 0x3f9

    invoke-direct {p0, v0, v5, v3, v4}, Ldef/ash;->a(ILjava/lang/Object;J)V

    :cond_2
    :goto_0
    invoke-direct {p0, v2, v5, v3, v4}, Ldef/ash;->a(ILjava/lang/Object;J)V

    :goto_1
    iget-object v0, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->gC()Z

    move-result v0

    if-eqz v0, :cond_5

    :try_start_0
    iget-wide v0, p0, Ldef/ash;->bFO:D

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-eqz v4, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Ldef/ash;->bFP:Ldef/asm;

    invoke-virtual {v0}, Ldef/asm;->WI()Ldef/asl;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-wide v1, v0, Ldef/asl;->a:D

    iput-wide v1, p0, Ldef/ash;->bFO:D

    iget v0, v0, Ldef/asl;->b:F

    iput v0, p0, Ldef/ash;->bFN:F
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_4
    return-void

    :catch_0
    move-exception v0

    const-string v1, "AMapLocationManager"

    const-string v2, "readAltitudePressureFromDB"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static synthetic i(Ldef/ash;)V
    .locals 4

    :try_start_0
    iget-object v0, p0, Ldef/ash;->bFF:Landroid/os/Messenger;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput v0, p0, Ldef/ash;->u:I

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "extraJson"

    iget-object v2, p0, Ldef/ash;->R:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x2

    invoke-direct {p0, v1, v0}, Ldef/ash;->a(ILandroid/os/Bundle;)V

    goto :goto_0

    :cond_0
    iget v0, p0, Ldef/ash;->u:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldef/ash;->u:I

    iget v0, p0, Ldef/ash;->u:I

    const/16 v1, 0xa

    if-ge v0, v1, :cond_1

    const/16 v0, 0x3f0

    const/4 v1, 0x0

    const-wide/16 v2, 0x32

    invoke-direct {p0, v0, v1, v2, v3}, Ldef/ash;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    move-exception p0

    const-string v0, "AMapLocationManager"

    const-string v1, "startAssistantLocationImpl"

    invoke-static {p0, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private j()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Ldef/ash;->bFB:Ldef/asn;

    invoke-virtual {v0}, Ldef/asn;->a()V

    const/16 v0, 0x3f8

    invoke-direct {p0, v0}, Ldef/ash;->a(I)V

    iget-object v0, p0, Ldef/ash;->bFT:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    iget-object v0, p0, Ldef/ash;->bFU:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    invoke-direct {p0}, Ldef/ash;->g()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ldef/ash;->d:Z

    iput-boolean v0, p0, Ldef/ash;->m:Z

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Ldef/ash;->v:J

    iput v0, p0, Ldef/ash;->u:I

    const/4 v3, 0x0

    iput-object v3, p0, Ldef/ash;->bFI:Lcom/amap/api/location/AMapLocation;

    iput-wide v1, p0, Ldef/ash;->x:J

    iput-boolean v0, p0, Ldef/ash;->i:Z

    iput v0, p0, Ldef/ash;->P:I

    iput v0, p0, Ldef/ash;->h:I

    iput-object v3, p0, Ldef/ash;->bFV:Lcom/amap/api/location/AMapLocation;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "AMapLocationManager"

    const-string v2, "stopLocation"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic j(Ldef/ash;)V
    .locals 3

    :try_start_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "extraJson"

    iget-object v2, p0, Ldef/ash;->R:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x3

    invoke-direct {p0, v1, v0}, Ldef/ash;->a(ILandroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "AMapLocationManager"

    const-string v1, "stopAssistantLocationImpl"

    invoke-static {p0, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private l(Ldef/arc;)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    .locals 7

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ldef/asb;

    invoke-direct {v1}, Ldef/asb;-><init>()V

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ldef/asb;->a(J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_7
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-static {}, Lcom/amap/api/location/AMapLocationClientOption;->gn()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-static {v2}, Ldef/ass;->a(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v2

    :try_start_2
    const-string v3, "AMapLocationManager"

    const-string v4, "apsLocation setAuthKey"

    invoke-static {v2, v3, v4}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    iget-object v2, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    iget-object v3, p0, Ldef/ash;->j:Landroid/content/Context;

    invoke-static {v2}, Ldef/asj;->b(Lcom/amap/api/location/AMapLocationClientOption;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Ldef/ash;->R:Ljava/lang/String;

    new-instance v2, Lorg/json/JSONObject;

    iget-object v3, p0, Ldef/ash;->R:Ljava/lang/String;

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Ldef/ash;->j:Landroid/content/Context;

    invoke-virtual {p1, v3, v2}, Ldef/arc;->a(Landroid/content/Context;Lorg/json/JSONObject;)V

    iget-object v2, p0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->gA()Z

    move-result v2
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_7
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v2, :cond_1

    :try_start_3
    invoke-virtual {p1}, Ldef/arc;->Wc()Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object v2
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-object v0, v2

    goto :goto_1

    :catch_1
    move-exception v2

    :try_start_4
    const-string v3, "AMapLocationManager"

    const-string v4, "apsLocation:doFirstCacheLocate"

    invoke-static {v2, v3, v4}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_1
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_3

    invoke-static {v0}, Ldef/asf;->e(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Z

    move-result v4
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_7
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-nez v4, :cond_2

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    goto :goto_4

    :cond_3
    :goto_2
    :try_start_5
    invoke-virtual {p1, v2}, Ldef/arc;->cv(Z)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object v4
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move-object v0, v4

    :goto_3
    const/4 v4, 0x1

    goto :goto_4

    :catch_2
    move-exception v4

    :try_start_6
    const-string v5, "AMapLocationManager"

    const-string v6, "apsLocation:doFirstNetLocate"

    invoke-static {v4, v5, v6}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :goto_4
    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v5

    invoke-virtual {v1, v5, v6}, Ldef/asb;->b(J)V

    invoke-virtual {v1, v0}, Ldef/asb;->a(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_7
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :try_start_7
    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    if-eqz v0, :cond_4

    const-string v2, "originalLocType"

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->fS()I

    move-result v6

    invoke-virtual {v5, v2, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v2, "locationJson"

    invoke-virtual {v0, v3}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->H(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v2, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    :cond_4
    const-string v6, "originalLocType"

    invoke-virtual {v5, v6, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    :goto_5
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iput v3, v2, Landroid/os/Message;->what:I

    iget-object v5, p0, Ldef/ash;->bFA:Ldef/ash$d;

    invoke-virtual {v5, v2}, Ldef/ash$d;->sendMessage(Landroid/os/Message;)Z
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_3
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_6

    :catch_3
    move-exception v2

    :try_start_8
    const-string v5, "AMapLocationManager"

    const-string v6, "apsLocation:callback"

    invoke-static {v2, v5, v6}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_8} :catch_7
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    :goto_6
    :try_start_9
    iget-object v2, p0, Ldef/ash;->j:Landroid/content/Context;

    invoke-static {v2, v1}, Ldef/asc;->a(Landroid/content/Context;Ldef/asb;)V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_9} :catch_4
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    goto :goto_7

    :catch_4
    move-exception v1

    :try_start_a
    const-string v2, "AMapLocationManager"

    const-string v5, "apsLocation:reportLBSLocUseTime"

    invoke-static {v1, v2, v5}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_a} :catch_7
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    :goto_7
    if-eqz v4, :cond_5

    :try_start_b
    invoke-virtual {p1, v3}, Ldef/arc;->cv(Z)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object v1
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_b} :catch_5
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    move-object v0, v1

    goto :goto_8

    :catch_5
    move-exception v1

    :try_start_c
    const-string v2, "AMapLocationManager"

    const-string v3, "apsLocation:doFirstNetLocate 2"

    invoke-static {v1, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_8
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->getErrorCode()I

    move-result v1
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_c} :catch_7
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    if-nez v1, :cond_5

    :try_start_d
    invoke-virtual {p1, v0}, Ldef/arc;->a(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)V
    :try_end_d
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_d} :catch_6
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    goto :goto_9

    :catch_6
    move-exception v1

    :try_start_e
    const-string v2, "AMapLocationManager"

    const-string v3, "apsLocation:doFirstAddCache"

    invoke-static {v1, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_e} :catch_7
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    :cond_5
    :goto_9
    if-eqz p1, :cond_6

    :goto_a
    :try_start_f
    invoke-virtual {p1}, Ldef/arc;->c()V
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_f} :catch_8

    goto :goto_b

    :catchall_0
    move-exception v0

    goto :goto_c

    :catch_7
    move-exception v1

    :try_start_10
    const-string v2, "AMapLocationManager"

    const-string v3, "apsLocation"

    invoke-static {v1, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_0

    if-eqz p1, :cond_6

    goto :goto_a

    :catch_8
    :cond_6
    :goto_b
    return-object v0

    :goto_c
    if-eqz p1, :cond_7

    :try_start_11
    invoke-virtual {p1}, Ldef/arc;->c()V
    :try_end_11
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_11} :catch_9

    :catch_9
    :cond_7
    throw v0
.end method


# virtual methods
.method final a()V
    .locals 1

    :try_start_0
    iget-boolean v0, p0, Ldef/ash;->E:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Ldef/ash;->E:Z

    iget-object v0, p0, Ldef/ash;->bFM:Ldef/arh;

    invoke-virtual {v0}, Ldef/arh;->a()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public a(Landroid/app/PendingIntent;Ljava/lang/String;)V
    .locals 3

    :try_start_0
    new-instance v0, Lcom/amap/api/fence/GeoFence;

    invoke-direct {v0}, Lcom/amap/api/fence/GeoFence;-><init>()V

    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->Y(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/amap/api/fence/GeoFence;->a(Landroid/app/PendingIntent;)V

    const/16 p1, 0x3f2

    const-wide/16 v1, 0x0

    invoke-direct {p0, p1, v0, v1, v2}, Ldef/ash;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string p2, "AMapLocationManager"

    const-string v0, "removeGeoFenceAlert 1"

    invoke-static {p1, p2, v0}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/amap/api/location/AMapLocationClientOption;)V
    .locals 3

    const/16 v0, 0x3fa

    :try_start_0
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->gy()Lcom/amap/api/location/AMapLocationClientOption;

    move-result-object p1

    const-wide/16 v1, 0x0

    invoke-direct {p0, v0, p1, v1, v2}, Ldef/ash;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string v0, "AMapLocationManager"

    const-string v1, "setLocationOption"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/amap/api/location/b;)V
    .locals 3

    const/16 v0, 0x3ea

    const-wide/16 v1, 0x0

    :try_start_0
    invoke-direct {p0, v0, p1, v1, v2}, Ldef/ash;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string v0, "AMapLocationManager"

    const-string v1, "setLocationListener"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;DDFJLandroid/app/PendingIntent;)V
    .locals 1

    :try_start_0
    new-instance v0, Lcom/amap/api/fence/GeoFence;

    invoke-direct {v0}, Lcom/amap/api/fence/GeoFence;-><init>()V

    invoke-virtual {v0, p1}, Lcom/amap/api/fence/GeoFence;->Y(Ljava/lang/String;)V

    new-instance p1, Lcom/amap/api/location/DPoint;

    invoke-direct {p1, p2, p3, p4, p5}, Lcom/amap/api/location/DPoint;-><init>(DD)V

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, p1}, Lcom/amap/api/fence/GeoFence;->a(Lcom/amap/api/location/DPoint;)V

    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->i(Ljava/util/List;)V

    invoke-virtual {v0, p6}, Lcom/amap/api/fence/GeoFence;->setRadius(F)V

    invoke-virtual {v0, p9}, Lcom/amap/api/fence/GeoFence;->a(Landroid/app/PendingIntent;)V

    const/4 p1, 0x7

    invoke-virtual {v0, p1}, Lcom/amap/api/fence/GeoFence;->C(I)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Lcom/amap/api/fence/GeoFence;->setType(I)V

    invoke-virtual {v0, p7, p8}, Lcom/amap/api/fence/GeoFence;->setExpiration(J)V

    const/16 p1, 0x3ee

    const-wide/16 p2, 0x0

    invoke-direct {p0, p1, v0, p2, p3}, Ldef/ash;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string p2, "AMapLocationManager"

    const-string p3, "addGeoFenceAlert"

    invoke-static {p1, p2, p3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final b()V
    .locals 1

    :try_start_0
    iget-object v0, p0, Ldef/ash;->bFM:Ldef/arh;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/ash;->bFM:Ldef/arh;

    invoke-virtual {v0}, Ldef/arh;->Wh()F

    move-result v0

    iput v0, p0, Ldef/ash;->bFN:F
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public b(Landroid/app/PendingIntent;)V
    .locals 3

    const/16 v0, 0x3ef

    const-wide/16 v1, 0x0

    :try_start_0
    invoke-direct {p0, v0, p1, v1, v2}, Ldef/ash;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string v0, "AMapLocationManager"

    const-string v1, "removeGeoFenceAlert 2"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b(Lcom/amap/api/location/b;)V
    .locals 3

    const/16 v0, 0x3ed

    const-wide/16 v1, 0x0

    :try_start_0
    invoke-direct {p0, v0, p1, v1, v2}, Ldef/ash;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string v0, "AMapLocationManager"

    const-string v1, "unRegisterLocationListener"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final c()V
    .locals 1

    :try_start_0
    iget-object v0, p0, Ldef/ash;->bFM:Ldef/arh;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Ldef/ash;->E:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Ldef/ash;->E:Z

    iget-object v0, p0, Ldef/ash;->bFM:Ldef/arh;

    invoke-virtual {v0}, Ldef/arh;->c()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method final d()V
    .locals 5

    :try_start_0
    iget-wide v0, p0, Ldef/ash;->bFO:D

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-eqz v4, :cond_0

    invoke-virtual {p0}, Ldef/ash;->b()V

    new-instance v0, Ldef/asl;

    invoke-direct {v0}, Ldef/asl;-><init>()V

    iget-wide v1, p0, Ldef/ash;->bFO:D

    iput-wide v1, v0, Ldef/asl;->a:D

    iget v1, p0, Ldef/ash;->bFN:F

    iput v1, v0, Ldef/asl;->b:F

    invoke-static {}, Ldef/asf;->a()J

    move-result-wide v1

    iput-wide v1, v0, Ldef/asl;->c:J

    iget-object v1, p0, Ldef/ash;->bFP:Ldef/asm;

    invoke-virtual {v1, v0}, Ldef/asm;->a(Ldef/asl;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception v0

    const-string v1, "AMapLocationManager"

    const-string v2, "saveGPSAltitudePressure2DB"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public gi()V
    .locals 4

    const/16 v0, 0x3eb

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    :try_start_0
    invoke-direct {p0, v0, v1, v2, v3}, Ldef/ash;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "AMapLocationManager"

    const-string v2, "startLocation"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public gj()V
    .locals 4

    const/16 v0, 0x3ec

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    :try_start_0
    invoke-direct {p0, v0, v1, v2, v3}, Ldef/ash;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "AMapLocationManager"

    const-string v2, "stopLocation"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public gk()Lcom/amap/api/location/AMapLocation;
    .locals 3

    :try_start_0
    iget-object v0, p0, Ldef/ash;->bFE:Ldef/aso;

    invoke-virtual {v0}, Ldef/aso;->Wv()Lcom/amap/api/location/AMapLocation;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "AMapLocationManager"

    const-string v2, "getLastKnownLocation"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public gl()V
    .locals 4

    const/16 v0, 0x3f0

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    :try_start_0
    invoke-direct {p0, v0, v1, v2, v3}, Ldef/ash;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "AMapLocationManager"

    const-string v2, "startAssistantLocation"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public gm()V
    .locals 4

    const/16 v0, 0x3f1

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    :try_start_0
    invoke-direct {p0, v0, v1, v2, v3}, Ldef/ash;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "AMapLocationManager"

    const-string v2, "stopAssistantLocation"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public isStarted()Z
    .locals 1

    iget-boolean v0, p0, Ldef/ash;->l:Z

    return v0
.end method

.method public onDestroy()V
    .locals 4

    const/16 v0, 0x3f3

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    :try_start_0
    invoke-direct {p0, v0, v1, v2, v3}, Ldef/ash;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "AMapLocationManager"

    const-string v2, "onDestroy"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.class public final Ldef/arc;
.super Ljava/lang/Object;
.source "APS.java"


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "NewApi"
    }
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/arc$a;,
        Ldef/arc$c;,
        Ldef/arc$b;
    }
.end annotation


# static fields
.field private static bEg:Z = false

.field private static bEi:I = -0x1

.field private static bEj:J = 0x0L

.field private static bEk:J = 0x0L

.field private static bEl:I = -0x1

.field private static w:J

.field private static volatile x:J


# instance fields
.field private I:Ljava/lang/String;

.field private J:Ljava/lang/String;

.field private volatile M:Ljava/lang/String;

.field private R:Z

.field private S:Z

.field private T:Z

.field private volatile U:Z

.field private V:Z

.field private X:Ljava/lang/String;

.field private Y:Ljava/lang/String;

.field a:Ljava/lang/Object;

.field private ac:Z

.field private ad:Z

.field private al:Ljava/lang/String;

.field private aw:Ljava/lang/String;

.field private ax:Ljava/lang/String;

.field volatile b:I

.field private volatile bCd:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/net/wifi/ScanResult;",
            ">;"
        }
    .end annotation
.end field

.field private volatile bDA:Landroid/net/wifi/WifiInfo;

.field private bDB:Lorg/json/JSONObject;

.field private volatile bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

.field private bDD:Ldef/ary;

.field private volatile bDE:Ljava/util/Timer;

.field private volatile bDF:Ljava/util/TimerTask;

.field private bDG:I

.field private bDH:Ljava/lang/Object;

.field private volatile bDI:Ljava/lang/Object;

.field private bDJ:Z

.field private bDK:Z

.field private bDL:J

.field private volatile bDM:J

.field private bDN:Ldef/ark;

.field private bDO:Ldef/arv;

.field private bDP:Ljava/lang/StringBuilder;

.field private bDQ:Ldef/ard;

.field private bDR:Z

.field private bDS:Landroid/bluetooth/BluetoothAdapter;

.field private bDT:Z

.field private bDU:Ldef/arc$b;

.field private bDV:Z

.field private volatile bDW:Z

.field private bDX:Z

.field private bDY:I

.field private bDZ:Z

.field private bDu:Landroid/net/ConnectivityManager;

.field private volatile bDv:Ldef/arm;

.field private volatile bDw:Ldef/arl;

.field private bDx:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Landroid/net/wifi/ScanResult;",
            ">;>;"
        }
    .end annotation
.end field

.field private bDy:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ldef/arc$a;",
            ">;"
        }
    .end annotation
.end field

.field private bDz:Ldef/arc$c;

.field private bEa:Ljava/lang/StringBuilder;

.field private bEb:Ljava/lang/StringBuilder;

.field private bEc:Ljava/util/TreeMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeMap<",
            "Ljava/lang/Integer;",
            "Landroid/net/wifi/ScanResult;",
            ">;"
        }
    .end annotation
.end field

.field private bEd:Z

.field private bEe:Z

.field private bEf:Z

.field private bEh:Ldef/ard$a;

.field private bEm:Ljava/lang/StringBuilder;

.field private bEn:Z

.field private bEo:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field c:Ljava/lang/Object;

.field d:Z

.field private volatile e:Landroid/content/Context;

.field private i:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/net/wifi/ScanResult;",
            ">;"
        }
    .end annotation
.end field

.field private l:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ldef/arc$a;",
            ">;"
        }
    .end annotation
.end field

.field private volatile r:J

.field private s:J

.field private t:J

.field private volatile u:Z

.field private v:Z

.field private y:I

.field private volatile z:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ldef/arc;->e:Landroid/content/Context;

    iput-object v0, p0, Ldef/arc;->bDu:Landroid/net/ConnectivityManager;

    iput-object v0, p0, Ldef/arc;->bDv:Ldef/arm;

    iput-object v0, p0, Ldef/arc;->bDw:Ldef/arl;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ldef/arc;->i:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ldef/arc;->bCd:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Ldef/arc;->bDx:Ljava/util/HashMap;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ldef/arc;->l:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ldef/arc;->bDy:Ljava/util/ArrayList;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Ldef/arc;->a:Ljava/lang/Object;

    iput-object v0, p0, Ldef/arc;->bDz:Ldef/arc$c;

    iput-object v0, p0, Ldef/arc;->bDA:Landroid/net/wifi/WifiInfo;

    iput-object v0, p0, Ldef/arc;->bDB:Lorg/json/JSONObject;

    iput-object v0, p0, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Ldef/arc;->r:J

    iput-wide v1, p0, Ldef/arc;->s:J

    iput-wide v1, p0, Ldef/arc;->t:J

    const/4 v3, 0x0

    iput-boolean v3, p0, Ldef/arc;->u:Z

    iput-boolean v3, p0, Ldef/arc;->v:Z

    iput v3, p0, Ldef/arc;->y:I

    const-string v4, "00:00:00:00:00:00"

    iput-object v4, p0, Ldef/arc;->z:Ljava/lang/String;

    iput-object v0, p0, Ldef/arc;->bDD:Ldef/ary;

    iput-object v0, p0, Ldef/arc;->bDE:Ljava/util/Timer;

    iput-object v0, p0, Ldef/arc;->bDF:Ljava/util/TimerTask;

    iput v3, p0, Ldef/arc;->bDG:I

    iput-object v0, p0, Ldef/arc;->bDH:Ljava/lang/Object;

    iput-object v0, p0, Ldef/arc;->bDI:Ljava/lang/Object;

    iput-boolean v3, p0, Ldef/arc;->bDJ:Z

    iput-boolean v3, p0, Ldef/arc;->bDK:Z

    iput-object v0, p0, Ldef/arc;->I:Ljava/lang/String;

    iput-object v0, p0, Ldef/arc;->J:Ljava/lang/String;

    iput-wide v1, p0, Ldef/arc;->bDL:J

    iput-wide v1, p0, Ldef/arc;->bDM:J

    iput-object v0, p0, Ldef/arc;->M:Ljava/lang/String;

    iput-object v0, p0, Ldef/arc;->bDN:Ldef/ark;

    iput-object v0, p0, Ldef/arc;->bDO:Ldef/arv;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v1, p0, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    const/4 v1, -0x1

    iput v1, p0, Ldef/arc;->b:I

    iput-boolean v3, p0, Ldef/arc;->R:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Ldef/arc;->S:Z

    iput-boolean v1, p0, Ldef/arc;->T:Z

    iput-boolean v1, p0, Ldef/arc;->U:Z

    iput-boolean v3, p0, Ldef/arc;->V:Z

    iput-boolean v3, p0, Ldef/arc;->bDR:Z

    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Ldef/arc;->c:Ljava/lang/Object;

    const-string v2, "com.data.carrier_v4.CollectorManager"

    iput-object v2, p0, Ldef/arc;->X:Ljava/lang/String;

    const-string v2, "com.autonavi.aps.amapapi.offline.Off"

    iput-object v2, p0, Ldef/arc;->Y:Ljava/lang/String;

    iput-object v0, p0, Ldef/arc;->bDS:Landroid/bluetooth/BluetoothAdapter;

    iput-boolean v3, p0, Ldef/arc;->bDT:Z

    iput-object v0, p0, Ldef/arc;->bDU:Ldef/arc$b;

    iput-boolean v3, p0, Ldef/arc;->ac:Z

    iput-boolean v3, p0, Ldef/arc;->ad:Z

    iput-boolean v3, p0, Ldef/arc;->bDV:Z

    iput-boolean v3, p0, Ldef/arc;->bDW:Z

    iput-boolean v3, p0, Ldef/arc;->bDX:Z

    const/16 v2, 0xc

    iput v2, p0, Ldef/arc;->bDY:I

    iput-boolean v3, p0, Ldef/arc;->bDZ:Z

    iput-object v0, p0, Ldef/arc;->bEa:Ljava/lang/StringBuilder;

    iput-object v0, p0, Ldef/arc;->bEb:Ljava/lang/StringBuilder;

    iput-object v0, p0, Ldef/arc;->al:Ljava/lang/String;

    iput-object v0, p0, Ldef/arc;->bEc:Ljava/util/TreeMap;

    iput-boolean v1, p0, Ldef/arc;->bEd:Z

    iput-boolean v1, p0, Ldef/arc;->d:Z

    iput-boolean v3, p0, Ldef/arc;->bEe:Z

    iput-boolean v1, p0, Ldef/arc;->bEf:Z

    new-instance v1, Ldef/ard$a;

    invoke-direct {v1, p0}, Ldef/ard$a;-><init>(Ldef/arc;)V

    iput-object v1, p0, Ldef/arc;->bEh:Ldef/ard$a;

    iput-object v0, p0, Ldef/arc;->aw:Ljava/lang/String;

    iput-object v0, p0, Ldef/arc;->ax:Ljava/lang/String;

    iput-object v0, p0, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    iput-boolean v3, p0, Ldef/arc;->bEn:Z

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldef/arc;->bEo:Ljava/util/Map;

    return-void
.end method

.method private VY()Z
    .locals 1

    iget-object v0, p0, Ldef/arc;->bDH:Ljava/lang/Object;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private VZ()V
    .locals 1

    invoke-direct {p0}, Ldef/arc;->VY()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Ldef/arc;->VY()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Ldef/arc;->w()I

    move-result v0

    if-lez v0, :cond_1

    :cond_1
    return-void
.end method

.method private declared-synchronized Wa()V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Ldef/arc;->bDF:Ljava/util/TimerTask;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/arc;->bDF:Ljava/util/TimerTask;

    invoke-virtual {v0}, Ljava/util/TimerTask;->cancel()Z

    iput-object v1, p0, Ldef/arc;->bDF:Ljava/util/TimerTask;

    :cond_0
    iget-object v0, p0, Ldef/arc;->bDE:Ljava/util/Timer;

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/arc;->bDE:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    iget-object v0, p0, Ldef/arc;->bDE:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->purge()I

    iput-object v1, p0, Ldef/arc;->bDE:Ljava/util/Timer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private Wb()Z
    .locals 2

    iget-object v0, p0, Ldef/arc;->bDv:Ldef/arm;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/arc;->bDu:Landroid/net/ConnectivityManager;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/arc;->bDv:Ldef/arm;

    iget-object v1, p0, Ldef/arc;->bDu:Landroid/net/ConnectivityManager;

    invoke-virtual {v0, v1}, Ldef/arm;->b(Landroid/net/ConnectivityManager;)Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private Wd()V
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    iput-object v0, p0, Ldef/arc;->M:Ljava/lang/String;

    iput-object v0, p0, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-direct {p0, v0}, Ldef/arc;->b(Lorg/json/JSONObject;)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ldef/arc;->bDM:J

    iput-wide v0, p0, Ldef/arc;->r:J

    invoke-static {}, Ldef/arf;->Wg()Ldef/arf;

    move-result-object v0

    invoke-virtual {v0}, Ldef/arf;->b()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "APS"

    const-string v2, "cleanCache"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private We()Z
    .locals 1

    invoke-static {}, Ldef/arz;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/arc;->bDI:Ljava/lang/Object;

    if-eqz v0, :cond_0

    invoke-static {}, Ldef/arz;->Wz()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic a(J)J
    .locals 0

    sput-wide p0, Ldef/arc;->x:J

    return-wide p0
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Landroid/content/Context;Ljava/lang/String;)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    .locals 6

    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0}, Ldef/arc;->We()Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_1
    iget-object v3, p0, Ldef/arc;->bDI:Ljava/lang/Object;

    const-string v4, "getPureOfflineLocation"

    const/4 v5, 0x4

    new-array v5, v5, [Ljava/lang/Object;

    aput-object p1, v5, v1

    aput-object p2, v5, v2

    const/4 p1, 0x2

    aput-object p3, v5, p1

    const/4 p1, 0x3

    aput-object p5, v5, p1

    invoke-static {v3, v4, v5}, Ldef/aqh;->f(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    const/4 v1, 0x1

    goto :goto_0

    :catch_0
    move-object p1, v0

    :goto_0
    :try_start_2
    iget-boolean p2, p0, Ldef/arc;->bDX:Z

    if-nez p2, :cond_0

    iput-boolean v2, p0, Ldef/arc;->bDX:Z

    const-string p2, "OffLocation"

    invoke-static {p4, p2, v1}, Ldef/asc;->c(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_0
    check-cast p1, Ljava/lang/String;

    new-instance p2, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    const-string p3, ""

    invoke-direct {p2, p3}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;-><init>(Ljava/lang/String;)V

    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->b(Lorg/json/JSONObject;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    return-object p2

    :catch_1
    :cond_1
    return-object v0
.end method

.method private a([B)Ljava/lang/String;
    .locals 10

    if-eqz p1, :cond_a

    array-length v0, p1

    const/16 v1, 0x18

    if-gt v0, v1, :cond_0

    goto/16 :goto_5

    :cond_0
    const/4 v0, 0x0

    aget-byte v1, p1, v0

    const/16 v2, 0x8

    const/4 v3, 0x3

    const/4 v4, 0x5

    const/16 v5, 0x10

    const/4 v6, 0x6

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-ne v1, v7, :cond_7

    aget-byte v1, p1, v8

    if-ne v1, v8, :cond_7

    aget-byte v1, p1, v7

    if-eq v1, v4, :cond_1

    aget-byte v1, p1, v7

    if-ne v1, v6, :cond_7

    :cond_1
    aget-byte v1, p1, v3

    const/16 v9, 0x17

    if-ne v1, v9, :cond_7

    new-array v1, v5, [B

    const/16 v3, 0x9

    invoke-static {p1, v3, v1, v0, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    array-length v3, v1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-byte v5, v1, v4

    const-string v7, "%02X"

    new-array v9, v8, [Ljava/lang/Object;

    invoke-static {v5}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v5

    aput-object v5, v9, v0

    invoke-static {v7, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v3, p0, Ldef/arc;->bEo:Ljava/util/Map;

    invoke-interface {v3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_6

    new-instance v3, Ljava/math/BigInteger;

    const-string v4, "8021267762677846189778330391499"

    invoke-direct {v3, v4}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/math/BigInteger;

    const-string v5, "49549924105414102803086139689747"

    invoke-direct {v4, v5}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Ldef/asf;->R([B)[B

    move-result-object v1

    invoke-static {v1, v3, v4}, Ldef/arn;->a([BLjava/math/BigInteger;Ljava/math/BigInteger;)[B

    move-result-object v1

    if-eqz v1, :cond_5

    array-length v3, v1

    if-ge v3, v2, :cond_3

    goto :goto_2

    :cond_3
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    :goto_1
    if-lez v6, :cond_4

    const-string v3, "%02X"

    new-array v4, v8, [Ljava/lang/Object;

    aget-byte v5, v1, v6

    invoke-static {v5}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v5

    aput-object v5, v4, v0

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v6, v6, -0x1

    goto :goto_1

    :cond_4
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Ldef/arc;->bEo:Ljava/util/Map;

    invoke-interface {v0, p1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_5
    :goto_2
    const-string p1, ""

    return-object p1

    :cond_6
    :goto_3
    return-object v3

    :cond_7
    aget-byte v1, p1, v0

    if-ne v1, v7, :cond_9

    aget-byte v1, p1, v8

    if-ne v1, v8, :cond_9

    aget-byte v1, p1, v7

    if-ne v1, v6, :cond_9

    aget-byte v1, p1, v3

    const/16 v3, 0x16

    if-ne v1, v3, :cond_9

    aget-byte v1, p1, v4

    const/16 v3, -0x58

    if-ne v1, v3, :cond_9

    aget-byte v1, p1, v6

    if-ne v1, v8, :cond_9

    const/4 v1, 0x7

    aget-byte v1, p1, v1

    const/16 v3, 0x20

    if-ne v1, v3, :cond_9

    const/16 v1, 0xa

    const/16 v3, 0x1a

    :try_start_0
    invoke-static {p1, v1, v3}, Ldef/asf;->h([BII)[B

    move-result-object p1

    new-array v1, v5, [B

    fill-array-data v1, :array_0

    invoke-static {p1, v1}, Ldef/arn;->b([B[B)[B

    move-result-object p1

    if-eqz p1, :cond_9

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v3, 0x0

    :goto_4
    if-ge v3, v2, :cond_8

    const-string v4, "%02X"

    new-array v5, v8, [Ljava/lang/Object;

    aget-byte v6, p1, v3

    invoke-static {v6}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v6

    aput-object v6, v5, v0

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_8
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    :cond_9
    const-string p1, ""

    return-object p1

    :cond_a
    :goto_5
    const-string p1, ""

    return-object p1

    nop

    :array_0
    .array-data 1
        -0x1t
        -0xft
        0x37t
        0x21t
        0x4t
        0x15t
        0x10t
        0x14t
        -0x55t
        0x9t
        0x0t
        0x2t
        -0x5bt
        -0x2bt
        -0x3bt
        -0x4bt
    .end array-data
.end method

.method private declared-synchronized a(Ljava/lang/StringBuilder;Z)Ljava/lang/StringBuilder;
    .locals 11

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Ldef/arc;->bDw:Ldef/arl;

    iget-boolean v1, p0, Ldef/arc;->u:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ldef/arl;->h()V

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const/16 v2, 0x2bc

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    :goto_0
    invoke-virtual {v0}, Ldef/arl;->e()I

    move-result v2

    invoke-virtual {v0}, Ldef/arl;->b()Ljava/util/ArrayList;

    move-result-object v0

    const/4 v3, 0x1

    if-eq v2, v3, :cond_2

    goto :goto_2

    :cond_2
    const/4 v2, 0x1

    :goto_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v2, v4, :cond_3

    const-string v4, "#"

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldef/ark;

    iget v4, v4, Ldef/ark;->b:I

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "|"

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldef/ark;

    iget v4, v4, Ldef/ark;->c:I

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "|"

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldef/ark;

    iget v4, v4, Ldef/ark;->d:I

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    :goto_2
    if-nez p2, :cond_4

    iget-object p2, p0, Ldef/arc;->z:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_5

    :cond_4
    iget-object p2, p0, Ldef/arc;->z:Ljava/lang/String;

    const-string v0, "00:00:00:00:00:00"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    :cond_5
    iget-object p2, p0, Ldef/arc;->bDA:Landroid/net/wifi/WifiInfo;

    if-eqz p2, :cond_7

    iget-object p2, p0, Ldef/arc;->bDA:Landroid/net/wifi/WifiInfo;

    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getMacAddress()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ldef/arc;->z:Ljava/lang/String;

    iget-object p2, p0, Ldef/arc;->e:Landroid/content/Context;

    if-eqz p2, :cond_6

    iget-object p2, p0, Ldef/arc;->z:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_6

    iget-object p2, p0, Ldef/arc;->e:Landroid/content/Context;

    const-string v0, "pref"

    invoke-virtual {p2, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x0

    :try_start_1
    iget-object v2, p0, Ldef/arc;->z:Ljava/lang/String;

    const-string v4, "UTF-8"

    invoke-virtual {v2, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-static {v2}, Ldef/asw;->a([B)Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v0, v2

    goto :goto_3

    :catch_0
    move-exception v2

    :try_start_2
    const-string v4, "APS"

    const-string v5, "setSmac"

    invoke-static {v2, v4, v5}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_3
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_6

    const-string v2, "smac"

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_6
    iget-object p2, p0, Ldef/arc;->z:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_7

    const-string p2, "00:00:00:00:00:00"

    iput-object p2, p0, Ldef/arc;->z:Ljava/lang/String;

    :cond_7
    const-string p2, ""

    iget-object v0, p0, Ldef/arc;->bDv:Ldef/arm;

    iget-object v0, p0, Ldef/arc;->bDA:Landroid/net/wifi/WifiInfo;

    invoke-static {v0}, Ldef/arm;->a(Landroid/net/wifi/WifiInfo;)Z

    move-result v0

    if-eqz v0, :cond_8

    iget-object p2, p0, Ldef/arc;->bDA:Landroid/net/wifi/WifiInfo;

    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object p2

    :cond_8
    iput-boolean v1, p0, Ldef/arc;->bDZ:Z

    iget-object v0, p0, Ldef/arc;->i:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_4
    if-ge v2, v0, :cond_b

    iget-object v6, p0, Ldef/arc;->i:Ljava/util/ArrayList;

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/wifi/ScanResult;

    iget-object v6, v6, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    iget-boolean v7, p0, Ldef/arc;->ac:Z

    if-nez v7, :cond_9

    iget-object v7, p0, Ldef/arc;->i:Ljava/util/ArrayList;

    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/net/wifi/ScanResult;

    iget-object v7, v7, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    const-string v8, "<unknown ssid>"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_9

    const/4 v4, 0x1

    :cond_9
    const-string v7, "nb"

    invoke-virtual {p2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_a

    const-string v7, "access"

    const/4 v5, 0x1

    :cond_a
    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v9, "#%s,%s"

    const/4 v10, 0x2

    new-array v10, v10, [Ljava/lang/Object;

    aput-object v6, v10, v1

    aput-object v7, v10, v3

    invoke-static {v8, v9, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_b
    iget-object v0, p0, Ldef/arc;->i:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v0, :cond_c

    const/4 v4, 0x1

    :cond_c
    :try_start_3
    iget-boolean v0, p0, Ldef/arc;->ac:Z

    if-nez v0, :cond_e

    if-nez v4, :cond_e

    iget-object v0, p0, Ldef/arc;->bDv:Ldef/arm;

    invoke-virtual {v0}, Ldef/arm;->h()Ljava/util/List;

    move-result-object v0
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const/4 v2, 0x0

    const/4 v6, 0x0

    :goto_5
    if-eqz v0, :cond_f

    :try_start_4
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    if-ge v2, v7, :cond_f

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/net/wifi/WifiConfiguration;

    iget-object v7, v7, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v7, :cond_d

    const/4 v6, 0x1

    :cond_d
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :catch_1
    :cond_e
    const/4 v6, 0x0

    :catch_2
    :cond_f
    :try_start_5
    iget-boolean v0, p0, Ldef/arc;->ac:Z

    if-nez v0, :cond_10

    if-nez v4, :cond_10

    if-nez v6, :cond_10

    iput-boolean v3, p0, Ldef/arc;->bDZ:Z

    :cond_10
    if-nez v5, :cond_11

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string v0, "#"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ",access"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_11
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p2

    if-lez p2, :cond_12

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :cond_12
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method static synthetic a(Ldef/arc;)Ljava/util/ArrayList;
    .locals 0

    iget-object p0, p0, Ldef/arc;->l:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic a(Ldef/arc;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 0

    iput-object p1, p0, Ldef/arc;->bCd:Ljava/util/ArrayList;

    return-object p1
.end method

.method static synthetic a(Ldef/arc;I)V
    .locals 7

    invoke-direct {p0}, Ldef/arc;->VY()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {}, Ldef/arz;->t()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_5

    :cond_0
    const v0, 0x282fffff

    const v1, 0x42fffff

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    const v0, 0x42fffff

    goto :goto_0

    :pswitch_1
    :try_start_0
    invoke-direct {p0}, Ldef/arc;->Wb()Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const v0, 0x7c2fffff

    goto :goto_0

    :catch_0
    move-exception p0

    goto/16 :goto_4

    :goto_0
    :pswitch_2
    const/4 p1, 0x0

    const/4 v1, 0x1

    :try_start_1
    iget-object v2, p0, Ldef/arc;->bDH:Ljava/lang/Object;

    const-string v3, "callBackWrapData"

    new-array v4, v1, [Ljava/lang/Object;

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "e"

    invoke-virtual {v5, v6, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v6, "d"

    invoke-virtual {v5, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v6, "u"

    invoke-virtual {v5, v6, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, p1

    invoke-static {v2, v3, v4}, Ldef/aqh;->f(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v2

    :try_start_2
    invoke-virtual {v2}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    :goto_1
    :try_start_3
    iget-object v2, p0, Ldef/arc;->bDH:Ljava/lang/Object;

    const-string v3, "getReportDate"

    new-array v4, p1, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Ldef/aqh;->f(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_2

    :catch_2
    const/4 v2, 0x0

    :goto_2
    const/4 v3, 0x3

    if-eqz v2, :cond_2

    :try_start_4
    check-cast v2, [B

    iget-object v4, p0, Ldef/arc;->bDO:Ldef/arv;

    iget-object v5, p0, Ldef/arc;->e:Landroid/content/Context;

    const-string v6, "http://cgicol.amap.com/collection/writedata?ver=v1.0_ali&"

    invoke-virtual {v4, v2, v5, v6, p1}, Ldef/arv;->a([BLandroid/content/Context;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Ldef/arc;->VY()Z

    move-result v4
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_0

    if-eqz v4, :cond_2

    :try_start_5
    iget-object v4, p0, Ldef/arc;->bDH:Ljava/lang/Object;

    const-string v5, "setUploadResult"

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v2, v6, p1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v6, v1

    invoke-static {v4, v5, v6}, Ldef/aqh;->f(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Ldef/arc;->bDG:I
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_3

    :catch_3
    :try_start_6
    iput v3, p0, Ldef/arc;->bDG:I

    :cond_2
    :goto_3
    invoke-direct {p0}, Ldef/arc;->VZ()V

    invoke-direct {p0}, Ldef/arc;->VY()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-direct {p0}, Ldef/arc;->w()I

    move-result p1

    if-nez p1, :cond_3

    invoke-direct {p0}, Ldef/arc;->Wa()V

    goto :goto_5

    :cond_3
    iget p1, p0, Ldef/arc;->bDG:I

    if-lt p1, v3, :cond_4

    invoke-direct {p0}, Ldef/arc;->Wa()V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_0

    :cond_4
    return-void

    :goto_4
    const-string p1, "APS"

    const-string v0, "up"

    invoke-static {p0, p1, v0}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_5
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method static synthetic a(Ldef/arc;ZI)V
    .locals 7

    invoke-direct {p0}, Ldef/arc;->VY()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-static {}, Ldef/arz;->t()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-direct {p0}, Ldef/arc;->Wa()V

    return-void

    :cond_0
    iget-object p1, p0, Ldef/arc;->bDF:Ljava/util/TimerTask;

    if-nez p1, :cond_1

    new-instance p1, Ldef/arc$1;

    const/4 p2, 0x2

    invoke-direct {p1, p0, p2}, Ldef/arc$1;-><init>(Ldef/arc;I)V

    iput-object p1, p0, Ldef/arc;->bDF:Ljava/util/TimerTask;

    :cond_1
    iget-object p1, p0, Ldef/arc;->bDE:Ljava/util/Timer;

    if-nez p1, :cond_2

    new-instance p1, Ljava/util/Timer;

    const-string p2, "T-U"

    const/4 v0, 0x0

    invoke-direct {p1, p2, v0}, Ljava/util/Timer;-><init>(Ljava/lang/String;Z)V

    iput-object p1, p0, Ldef/arc;->bDE:Ljava/util/Timer;

    iget-object v1, p0, Ldef/arc;->bDE:Ljava/util/Timer;

    iget-object v2, p0, Ldef/arc;->bDF:Ljava/util/TimerTask;

    const-wide/16 v3, 0x7d0

    const-wide/16 v5, 0x7d0

    invoke-virtual/range {v1 .. v6}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    :cond_2
    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 3

    :try_start_0
    invoke-direct {p0}, Ldef/arc;->We()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    :try_start_1
    iget-object v0, p0, Ldef/arc;->bDI:Ljava/lang/Object;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, p1, v1}, Ldef/aqh;->f(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :try_start_2
    iget-object p1, p0, Ldef/arc;->e:Landroid/content/Context;

    if-nez p1, :cond_1

    return-void

    :cond_0
    iget-object p1, p0, Ldef/arc;->bDI:Ljava/lang/Object;

    if-eqz p1, :cond_1

    iget-object p1, p0, Ldef/arc;->bDI:Ljava/lang/Object;

    const-string v0, "stopOff"

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {p1, v0, v2}, Ldef/aqh;->f(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    iput-boolean v1, p0, Ldef/arc;->bDW:Z
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    :cond_1
    return-void
.end method

.method private static a(I)Z
    .locals 3

    const/16 v0, 0x14

    :try_start_0
    invoke-static {p0, v0}, Landroid/net/wifi/WifiManager;->calculateSignalLevel(II)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/ArithmeticException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string v1, "APS"

    const-string v2, "wifiSigFine"

    invoke-static {p0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const/16 p0, 0x14

    :goto_0
    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic b(Ldef/arc;)Ldef/arm;
    .locals 0

    iget-object p0, p0, Ldef/arc;->bDv:Ldef/arm;

    return-object p0
.end method

.method private b(Lorg/json/JSONObject;)V
    .locals 4

    :try_start_0
    invoke-direct {p0}, Ldef/arc;->We()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/arc;->bDI:Ljava/lang/Object;

    const-string v1, "setLastLoc"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {v0, v1, v2}, Ldef/aqh;->f(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method private b(Z)V
    .locals 1

    iget-object p1, p0, Ldef/arc;->e:Landroid/content/Context;

    invoke-static {p1}, Ldef/arv;->bT(Landroid/content/Context;)Ldef/arv;

    move-result-object p1

    iput-object p1, p0, Ldef/arc;->bDO:Ldef/arv;

    iget-object p1, p0, Ldef/arc;->bDu:Landroid/net/ConnectivityManager;

    if-nez p1, :cond_0

    iget-object p1, p0, Ldef/arc;->e:Landroid/content/Context;

    const-string v0, "connectivity"

    invoke-static {p1, v0}, Ldef/asf;->w(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    iput-object p1, p0, Ldef/arc;->bDu:Landroid/net/ConnectivityManager;

    :cond_0
    new-instance p1, Ldef/ary;

    invoke-direct {p1}, Ldef/ary;-><init>()V

    iput-object p1, p0, Ldef/arc;->bDD:Ldef/ary;

    return-void
.end method

.method static synthetic c(Ldef/arc;)Ljava/util/ArrayList;
    .locals 0

    iget-object p0, p0, Ldef/arc;->bCd:Ljava/util/ArrayList;

    return-object p0
.end method

.method private c(Landroid/content/Context;)V
    .locals 3

    :try_start_0
    iget-object v0, p0, Ldef/arc;->e:Landroid/content/Context;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Ldef/arc;->e:Landroid/content/Context;

    iget-object p1, p0, Ldef/arc;->e:Landroid/content/Context;

    invoke-static {p1}, Ldef/arz;->bV(Landroid/content/Context;)V

    iget-object p1, p0, Ldef/arc;->e:Landroid/content/Context;

    invoke-static {p1}, Ldef/asf;->b(Landroid/content/Context;)Ljava/lang/String;

    iget-object p1, p0, Ldef/arc;->bDv:Ldef/arm;

    if-nez p1, :cond_1

    iget-object p1, p0, Ldef/arc;->e:Landroid/content/Context;

    const-string v0, "wifi"

    invoke-static {p1, v0}, Ldef/asf;->w(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    new-instance v0, Ldef/arm;

    iget-object v1, p0, Ldef/arc;->e:Landroid/content/Context;

    iget-object v2, p0, Ldef/arc;->bDB:Lorg/json/JSONObject;

    invoke-direct {v0, v1, p1}, Ldef/arm;-><init>(Landroid/content/Context;Landroid/net/wifi/WifiManager;)V

    iput-object v0, p0, Ldef/arc;->bDv:Ldef/arm;

    :cond_1
    iget-object p1, p0, Ldef/arc;->bDw:Ldef/arl;

    if-nez p1, :cond_2

    new-instance p1, Ldef/arl;

    iget-object v0, p0, Ldef/arc;->e:Landroid/content/Context;

    iget-object v1, p0, Ldef/arc;->bDB:Lorg/json/JSONObject;

    invoke-direct {p1, v0}, Ldef/arl;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ldef/arc;->bDw:Ldef/arl;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    return-void

    :catch_0
    move-exception p1

    const-string v0, "APS"

    const-string v1, "initBase"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private declared-synchronized cu(Z)Ljava/lang/String;
    .locals 6

    monitor-enter p0

    :try_start_0
    iget-boolean p1, p0, Ldef/arc;->u:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Ldef/arc;->bDw:Ldef/arl;

    invoke-virtual {p1}, Ldef/arl;->h()V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Ldef/arc;->bDw:Ldef/arl;

    invoke-virtual {p1}, Ldef/arl;->j()V

    :goto_0
    const-string p1, ""

    const-string v0, "network"

    iget-object v1, p0, Ldef/arc;->bDv:Ldef/arm;

    invoke-virtual {v1}, Ldef/arm;->Wr()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    iput-object v1, p0, Ldef/arc;->bDA:Landroid/net/wifi/WifiInfo;

    iget-object v1, p0, Ldef/arc;->bDw:Ldef/arl;

    invoke-virtual {v1}, Ldef/arl;->e()I

    move-result v1

    iget-object v2, p0, Ldef/arc;->bDw:Ldef/arl;

    invoke-virtual {v2}, Ldef/arl;->b()Ljava/util/ArrayList;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    :cond_1
    iget-object v3, p0, Ldef/arc;->i:Ljava/util/ArrayList;

    if-eqz v3, :cond_11

    iget-object v3, p0, Ldef/arc;->i:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    goto/16 :goto_d

    :cond_2
    const/4 v3, 0x0

    packed-switch v1, :pswitch_data_0

    const/16 v0, 0xb

    iput v0, p0, Ldef/arc;->bDY:I

    goto/16 :goto_b

    :pswitch_0
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_e

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/ark;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p1, Ldef/ark;->a:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Ldef/ark;->b:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Ldef/ark;->g:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Ldef/ark;->h:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Ldef/ark;->i:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "#"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "#"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Ldef/arc;->i:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Ldef/arc;->bDv:Ldef/arm;

    iget-object p1, p0, Ldef/arc;->bDA:Landroid/net/wifi/WifiInfo;

    invoke-static {p1}, Ldef/arm;->a(Landroid/net/wifi/WifiInfo;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    const-string p1, "cgi"

    goto :goto_2

    :cond_4
    :goto_1
    const-string p1, "cgiwifi"

    :goto_2
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_3
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_c

    :pswitch_1
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_e

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/ark;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p1, Ldef/ark;->a:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Ldef/ark;->b:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Ldef/ark;->c:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Ldef/ark;->d:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "#"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "#"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Ldef/arc;->i:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Ldef/arc;->bDv:Ldef/arm;

    iget-object p1, p0, Ldef/arc;->bDA:Landroid/net/wifi/WifiInfo;

    invoke-static {p1}, Ldef/arm;->a(Landroid/net/wifi/WifiInfo;)Z

    move-result p1

    if-eqz p1, :cond_5

    goto :goto_4

    :cond_5
    const-string p1, "cgi"

    goto :goto_5

    :cond_6
    :goto_4
    const-string p1, "cgiwifi"

    :goto_5
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    :pswitch_2
    iget-object p1, p0, Ldef/arc;->i:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    const/4 v1, 0x1

    if-eqz p1, :cond_8

    iget-object p1, p0, Ldef/arc;->bDv:Ldef/arm;

    iget-object p1, p0, Ldef/arc;->bDA:Landroid/net/wifi/WifiInfo;

    invoke-static {p1}, Ldef/arm;->a(Landroid/net/wifi/WifiInfo;)Z

    move-result p1

    if-eqz p1, :cond_7

    goto :goto_6

    :cond_7
    const/4 p1, 0x0

    goto :goto_7

    :cond_8
    :goto_6
    const/4 p1, 0x1

    :goto_7
    iget-object v2, p0, Ldef/arc;->bDv:Ldef/arm;

    iget-object v2, p0, Ldef/arc;->bDA:Landroid/net/wifi/WifiInfo;

    invoke-static {v2}, Ldef/arm;->a(Landroid/net/wifi/WifiInfo;)Z

    move-result v2

    const/4 v4, 0x2

    if-eqz v2, :cond_9

    iget-object v2, p0, Ldef/arc;->i:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_9

    iput v4, p0, Ldef/arc;->bDY:I

    iget-object p1, p0, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    const-string v2, "\u2297 around wifi(s) & has access wifi"

    :goto_8
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p1, 0x0

    goto :goto_9

    :cond_9
    iget-object v2, p0, Ldef/arc;->i:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ne v2, v1, :cond_b

    iput v4, p0, Ldef/arc;->bDY:I

    iget-object v2, p0, Ldef/arc;->bDv:Ldef/arm;

    iget-object v2, p0, Ldef/arc;->bDA:Landroid/net/wifi/WifiInfo;

    invoke-static {v2}, Ldef/arm;->a(Landroid/net/wifi/WifiInfo;)Z

    move-result v2

    if-nez v2, :cond_a

    iget-object p1, p0, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    const-string v2, "\u2297 access wifi & around wifi 1"

    goto :goto_8

    :cond_a
    iget-object v2, p0, Ldef/arc;->i:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/ScanResult;

    iget-object v2, v2, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    iget-object v5, p0, Ldef/arc;->bDA:Landroid/net/wifi/WifiInfo;

    invoke-virtual {v5}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    iget-object p1, p0, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    const-string v2, "same access wifi & around wifi 1"

    goto :goto_8

    :cond_b
    :goto_9
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v5, "#%s#"

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v0, v1, v3

    invoke-static {v2, v5, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    if-eqz p1, :cond_c

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "wifi"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_c

    :cond_c
    const-string p1, "network"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    const-string p1, ""

    iput v4, p0, Ldef/arc;->bDY:I

    iget-object v0, p0, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    const-string v1, "is network & no wifi"

    :goto_a
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_c

    :cond_d
    move-object p1, v1

    goto :goto_c

    :goto_b
    iget-object v0, p0, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    const-string v1, "get cgi failure"

    goto :goto_a

    :cond_e
    :goto_c
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_10

    const-string v0, "#"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "#"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ldef/asf;->h()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_10
    monitor-exit p0

    return-object p1

    :cond_11
    :goto_d
    :try_start_1
    iget-object v0, p0, Ldef/arc;->bDw:Ldef/arl;

    invoke-virtual {v0}, Ldef/arl;->k()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ldef/arc;->bDv:Ldef/arm;

    invoke-virtual {v1}, Ldef/arm;->g()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xc

    if-nez v0, :cond_14

    if-eqz v1, :cond_12

    goto :goto_e

    :cond_12
    iget-object v0, p0, Ldef/arc;->e:Landroid/content/Context;

    invoke-static {v0}, Ldef/asf;->f(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_13

    iput v2, p0, Ldef/arc;->bDY:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object p1

    :cond_13
    :try_start_2
    iget-object v0, p0, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    const-string v1, "\u2297 lstCgi & \u2297 wifis"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0xd

    iput v0, p0, Ldef/arc;->bDY:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object p1

    :cond_14
    :goto_e
    :try_start_3
    iput v2, p0, Ldef/arc;->bDY:I

    iget-object v2, p0, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    if-eqz v0, :cond_15

    goto :goto_f

    :cond_15
    move-object v0, v1

    :goto_f
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private d(Landroid/content/Context;)V
    .locals 8

    :try_start_0
    invoke-static {}, Ldef/arz;->Wz()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Ldef/arc;->bDI:Ljava/lang/Object;

    if-nez v0, :cond_2

    iget-boolean v0, p0, Ldef/arc;->bDV:Z

    if-nez v0, :cond_2

    const-string v0, "OfflineLocation"

    const-string v1, "1.0.0"

    invoke-static {v0, v1}, Ldef/asj;->P(Ljava/lang/String;Ljava/lang/String;)Ldef/ast;

    move-result-object v3

    invoke-static {p1, v3}, Ldef/asc;->b(Landroid/content/Context;Ldef/ast;)Z

    move-result v0

    iput-boolean v0, p0, Ldef/arc;->bDV:Z

    iget-boolean v0, p0, Ldef/arc;->bDV:Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    :try_start_1
    iget-object v4, p0, Ldef/arc;->Y:Ljava/lang/String;

    const/4 v5, 0x0

    new-array v6, v1, [Ljava/lang/Class;

    const-class v2, Landroid/content/Context;

    aput-object v2, v6, v0

    new-array v7, v1, [Ljava/lang/Object;

    aput-object p1, v7, v0

    move-object v2, p1

    invoke-static/range {v2 .. v7}, Ldef/aqb;->a(Landroid/content/Context;Ldef/ast;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, p0, Ldef/arc;->bDI:Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :try_start_2
    iget-object v2, p0, Ldef/arc;->bDI:Ljava/lang/Object;

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    const-string v1, "OffLocation"

    invoke-static {p1, v1, v0}, Ldef/asc;->a(Landroid/content/Context;Ljava/lang/String;I)V

    goto :goto_1

    :cond_1
    iput-boolean v1, p0, Ldef/arc;->bDV:Z
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    :cond_2
    return-void

    :catch_1
    move-exception p1

    const-string v0, "APS"

    const-string v1, "initOffLocation"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method static synthetic d(Ldef/arc;)V
    .locals 0

    invoke-direct {p0}, Ldef/arc;->p()V

    return-void
.end method

.method static synthetic e(Ldef/arc;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Ldef/arc;->bDH:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic f(Ldef/arc;)V
    .locals 0

    invoke-direct {p0}, Ldef/arc;->v()V

    return-void
.end method

.method static synthetic g()J
    .locals 2

    sget-wide v0, Ldef/arc;->x:J

    return-wide v0
.end method

.method static synthetic g(Ldef/arc;)Z
    .locals 0

    invoke-direct {p0}, Ldef/arc;->Wb()Z

    move-result p0

    return p0
.end method

.method static synthetic h(Ldef/arc;)J
    .locals 2

    iget-wide v0, p0, Ldef/arc;->t:J

    return-wide v0
.end method

.method private h()Z
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Ldef/arc;->bDS:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v1, :cond_0

    iget-object v1, p0, Ldef/arc;->bDS:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Ldef/arz;->WE()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Ldef/asf;->c()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v2, 0x12

    if-lt v1, v2, :cond_0

    const/4 v0, 0x1

    :catch_0
    :cond_0
    return v0
.end method

.method private i()V
    .locals 2

    :try_start_0
    invoke-static {}, Ldef/asf;->c()I

    move-result v0

    const/16 v1, 0x12

    if-lt v0, v1, :cond_2

    iget-object v0, p0, Ldef/arc;->bDS:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_2

    iget-object v0, p0, Ldef/arc;->bDU:Ldef/arc$b;

    if-nez v0, :cond_0

    new-instance v0, Ldef/arc$b;

    invoke-direct {v0, p0}, Ldef/arc$b;-><init>(Ldef/arc;)V

    iput-object v0, p0, Ldef/arc;->bDU:Ldef/arc$b;

    :cond_0
    iget-boolean v0, p0, Ldef/arc;->bDT:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/arc;->bDS:Landroid/bluetooth/BluetoothAdapter;

    iget-object v1, p0, Ldef/arc;->bDU:Ldef/arc$b;

    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothAdapter;->stopLeScan(Landroid/bluetooth/BluetoothAdapter$LeScanCallback;)V

    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldef/arc;->bDT:Z

    iget-object v0, p0, Ldef/arc;->bDy:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Ldef/arc;->l:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    return-void
.end method

.method static synthetic i(Ldef/arc;)Z
    .locals 0

    invoke-direct {p0}, Ldef/arc;->VY()Z

    move-result p0

    return p0
.end method

.method static synthetic j(Ldef/arc;)I
    .locals 0

    invoke-direct {p0}, Ldef/arc;->w()I

    move-result p0

    return p0
.end method

.method private j()V
    .locals 3

    :try_start_0
    invoke-direct {p0}, Ldef/arc;->We()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/arc;->bDI:Ljava/lang/Object;

    const-string v1, "resetPureOfflineCache"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Ldef/aqh;->f(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method private k()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Ldef/arc;->bDz:Ldef/arc$c;

    if-nez v0, :cond_0

    new-instance v0, Ldef/arc$c;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ldef/arc$c;-><init>(Ldef/arc;B)V

    iput-object v0, p0, Ldef/arc;->bDz:Ldef/arc$c;

    :cond_0
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.net.wifi.SCAN_RESULTS"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.AIRPLANE_MODE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v1, p0, Ldef/arc;->e:Landroid/content/Context;

    iget-object v2, p0, Ldef/arc;->bDz:Ldef/arc$c;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    invoke-direct {p0}, Ldef/arc;->q()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "APS"

    const-string v2, "initBroadcastListener"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic k(Ldef/arc;)V
    .locals 0

    invoke-direct {p0}, Ldef/arc;->Wa()V

    return-void
.end method

.method private l()V
    .locals 11

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v0

    iget-object v2, p0, Ldef/arc;->bDv:Ldef/arm;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    iget-object v2, p0, Ldef/arc;->bDv:Ldef/arm;

    invoke-virtual {v2}, Ldef/arm;->f()Z

    move-result v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const-wide/16 v4, 0x1388

    const/4 v6, 0x1

    if-nez v2, :cond_1

    iput-boolean v3, p0, Ldef/arc;->bEd:Z

    goto :goto_1

    :cond_1
    sget-wide v7, Ldef/arc;->w:J

    const-wide/16 v9, 0x0

    cmp-long v2, v7, v9

    if-nez v2, :cond_3

    :cond_2
    const/4 v3, 0x1

    goto :goto_1

    :cond_3
    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v7

    sget-wide v9, Ldef/arc;->w:J

    sub-long/2addr v7, v9

    cmp-long v2, v7, v4

    if-gez v2, :cond_4

    goto :goto_1

    :cond_4
    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v7

    sget-wide v9, Ldef/arc;->x:J

    sub-long/2addr v7, v9

    const-wide/16 v9, 0x5dc

    cmp-long v2, v7, v9

    if-gez v2, :cond_2

    :goto_1
    if-nez v3, :cond_5

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v2

    sget-wide v6, Ldef/arc;->x:J

    sub-long/2addr v2, v6

    cmp-long v6, v2, v4

    if-lez v6, :cond_8

    :cond_5
    const/16 v2, 0x14

    iget-wide v3, p0, Ldef/arc;->s:J

    sub-long v3, v0, v3

    const-wide/16 v5, 0x2710

    cmp-long v7, v3, v5

    if-ltz v7, :cond_6

    iget-object v3, p0, Ldef/arc;->c:Ljava/lang/Object;

    monitor-enter v3

    :try_start_0
    iget-object v4, p0, Ldef/arc;->bCd:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    monitor-exit v3

    throw v0

    :cond_6
    :goto_2
    invoke-direct {p0}, Ldef/arc;->q()V

    iget-wide v3, p0, Ldef/arc;->s:J

    sub-long/2addr v0, v3

    cmp-long v3, v0, v5

    if-ltz v3, :cond_7

    :goto_3
    if-lez v2, :cond_7

    iget-object v0, p0, Ldef/arc;->bCd:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    const-wide/16 v0, 0x96

    :try_start_1
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    add-int/lit8 v2, v2, -0x1

    goto :goto_3

    :cond_7
    iget-object v0, p0, Ldef/arc;->c:Ljava/lang/Object;

    monitor-enter v0

    monitor-exit v0

    :cond_8
    iget-object v0, p0, Ldef/arc;->bCd:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Ldef/arc;->bDv:Ldef/arm;

    if-eqz v0, :cond_9

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v0

    sput-wide v0, Ldef/arc;->x:J

    iget-object v0, p0, Ldef/arc;->bDv:Ldef/arm;

    invoke-virtual {v0}, Ldef/arm;->a()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_9

    iget-object v1, p0, Ldef/arc;->c:Ljava/lang/Object;

    monitor-enter v1

    :try_start_2
    iget-object v2, p0, Ldef/arc;->bCd:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-void

    :catchall_1
    move-exception v0

    monitor-exit v1

    throw v0

    :cond_9
    return-void
.end method

.method private declared-synchronized m()V
    .locals 4

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Ldef/arc;->i:Ljava/util/ArrayList;

    iget-object v1, p0, Ldef/arc;->bCd:Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v2, p0, Ldef/arc;->c:Ljava/lang/Object;

    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_0

    :try_start_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_0

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_0
    :goto_0
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :goto_1
    :try_start_2
    monitor-exit v2

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized n()V
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Ldef/arc;->bDy:Ljava/util/ArrayList;

    iget-object v1, p0, Ldef/arc;->l:Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v2, p0, Ldef/arc;->a:Ljava/lang/Object;

    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_1

    :try_start_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    const/16 v4, 0x14

    if-le v3, v4, :cond_0

    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    :cond_0
    const/4 v3, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_1

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v4, 0x1e

    if-ge v3, v4, :cond_1

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :goto_1
    :try_start_2
    monitor-exit v2

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized o()V
    .locals 8

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Ldef/arc;->i:Ljava/util/ArrayList;

    if-eqz v0, :cond_d

    iget-object v0, p0, Ldef/arc;->i:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_7

    :cond_0
    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v0

    sget-wide v2, Ldef/arc;->x:J

    const/4 v4, 0x0

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x36ee80

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    invoke-direct {p0}, Ldef/arc;->p()V

    iget-object v0, p0, Ldef/arc;->i:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_1
    invoke-static {}, Ldef/asf;->f()Z

    move-result v0

    iget-object v1, p0, Ldef/arc;->bDB:Lorg/json/JSONObject;

    const-string v2, "nbssid"

    invoke-static {v1, v2}, Ldef/asf;->f(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    :try_start_1
    iget-object v1, p0, Ldef/arc;->bDB:Lorg/json/JSONObject;

    const-string v3, "nbssid"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "1"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    iget-object v1, p0, Ldef/arc;->bDB:Lorg/json/JSONObject;

    const-string v3, "nbssid"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "0"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_3

    const/4 v0, 0x0

    goto :goto_0

    :catch_0
    move-exception v1

    :try_start_2
    const-string v3, "APS"

    const-string v4, "setWifiOrder part"

    invoke-static {v1, v3, v4}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_0
    iget-object v1, p0, Ldef/arc;->bEc:Ljava/util/TreeMap;

    if-nez v1, :cond_4

    new-instance v1, Ljava/util/TreeMap;

    invoke-static {}, Ljava/util/Collections;->reverseOrder()Ljava/util/Comparator;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    iput-object v1, p0, Ldef/arc;->bEc:Ljava/util/TreeMap;

    :cond_4
    iget-object v1, p0, Ldef/arc;->bEc:Ljava/util/TreeMap;

    invoke-virtual {v1}, Ljava/util/TreeMap;->clear()V

    iget-object v1, p0, Ldef/arc;->i:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_1
    if-ge v2, v1, :cond_b

    iget-object v3, p0, Ldef/arc;->i:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/ScanResult;

    if-eqz v3, :cond_5

    iget-object v4, v3, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    goto :goto_2

    :cond_5
    const-string v4, ""

    :goto_2
    invoke-static {v4}, Ldef/asf;->b(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_a

    const/16 v4, 0x14

    if-le v1, v4, :cond_6

    iget v4, v3, Landroid/net/wifi/ScanResult;->level:I

    invoke-static {v4}, Ldef/arc;->a(I)Z

    move-result v4

    if-eqz v4, :cond_a

    :cond_6
    iget-object v4, v3, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_8

    if-eqz v0, :cond_7

    iget-object v4, v3, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    const-string v5, "*"

    const-string v6, "."

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/16 v4, 0x20

    :try_start_3
    iget-object v5, v3, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    const-string v6, "UTF-8"

    invoke-virtual {v5, v6}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v5

    array-length v5, v5
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_3

    :catch_1
    move-exception v5

    :try_start_4
    const-string v6, "APS"

    const-string v7, "setWifiOrder"

    invoke-static {v5, v6, v7}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v5, 0x20

    :goto_3
    if-lt v5, v4, :cond_9

    const-string v4, "<unknown ssid>"

    iget-object v5, v3, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    :goto_4
    iput-object v4, v3, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    goto :goto_5

    :cond_7
    const-string v4, "<unknown ssid>"

    iget-object v5, v3, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_4

    :cond_8
    const-string v4, "unkwn"

    goto :goto_4

    :cond_9
    :goto_5
    iget-object v4, p0, Ldef/arc;->bEc:Ljava/util/TreeMap;

    iget v5, v3, Landroid/net/wifi/ScanResult;->level:I

    mul-int/lit8 v5, v5, 0x1e

    add-int/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5, v3}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1

    :cond_b
    iget-object v0, p0, Ldef/arc;->i:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Ldef/arc;->bEc:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/ScanResult;

    iget-object v2, p0, Ldef/arc;->i:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_c
    iget-object v0, p0, Ldef/arc;->bEc:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->clear()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return-void

    :cond_d
    :goto_7
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private p(ZZ)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    .locals 28
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    new-instance v3, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    const-string v0, ""

    invoke-direct {v3, v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;-><init>(Ljava/lang/String;)V

    iget-boolean v0, v1, Ldef/arc;->bDZ:Z

    const/4 v4, 0x0

    if-eqz v0, :cond_0

    const/16 v0, 0xf

    invoke-virtual {v3, v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->setErrorCode(I)V

    iput-boolean v4, v1, Ldef/arc;->bDZ:Z

    return-object v3

    :cond_0
    const/4 v5, 0x1

    if-nez p1, :cond_1

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v6

    iput-wide v6, v1, Ldef/arc;->r:J

    iget-object v0, v1, Ldef/arc;->e:Landroid/content/Context;

    if-nez v0, :cond_1

    iget-object v0, v1, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    const-string v2, "context is null"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->setErrorCode(I)V

    iget-object v0, v1, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->aj(Ljava/lang/String;)V

    return-object v3

    :cond_1
    :try_start_0
    const-string v0, "0"

    const-string v7, "0"

    const-string v8, "0"

    const-string v9, "0"

    const-string v10, "0"

    iget-object v11, v1, Ldef/arc;->e:Landroid/content/Context;

    invoke-static {v11}, Ldef/asr;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    const/16 v12, -0x8000

    const/16 v13, 0x7fff

    invoke-static {v12, v13}, Ldef/asf;->a(II)I

    move-result v12

    const-string v13, ""

    const-string v14, ""

    const-string v15, ""

    const-string v16, "api_serverSDK_130905"

    const-string v17, "S128DF1572465B890OE3F7A13167KLEI"

    iget-object v6, v1, Ldef/arc;->bDD:Ldef/ary;

    if-nez v6, :cond_2

    new-instance v6, Ldef/ary;

    invoke-direct {v6}, Ldef/ary;-><init>()V

    iput-object v6, v1, Ldef/arc;->bDD:Ldef/ary;

    :cond_2
    iget-boolean v6, v1, Ldef/arc;->T:Z

    if-nez v6, :cond_3

    const-string v16, "UC_nlp_20131029"

    const-string v17, "BKZCHMBBSSUK7U8GLUKHBB56CCFF78U"

    :cond_3
    move-object/from16 v18, v16

    move-object/from16 v6, v17

    iget-object v5, v1, Ldef/arc;->bEa:Ljava/lang/StringBuilder;

    if-nez v5, :cond_4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v5, v1, Ldef/arc;->bEa:Ljava/lang/StringBuilder;

    move-object/from16 v19, v13

    goto :goto_0

    :cond_4
    iget-object v5, v1, Ldef/arc;->bEa:Ljava/lang/StringBuilder;

    iget-object v4, v1, Ldef/arc;->bEa:Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    move-object/from16 v19, v13

    const/4 v13, 0x0

    invoke-virtual {v5, v13, v4}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    :goto_0
    iget-object v4, v1, Ldef/arc;->bEb:Ljava/lang/StringBuilder;

    if-nez v4, :cond_5

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v4, v1, Ldef/arc;->bEb:Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_5
    iget-object v4, v1, Ldef/arc;->bEb:Ljava/lang/StringBuilder;

    iget-object v5, v1, Ldef/arc;->bEb:Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    const/4 v13, 0x0

    invoke-virtual {v4, v13, v5}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    :goto_1
    iget-object v4, v1, Ldef/arc;->bDw:Ldef/arl;

    invoke-virtual {v4}, Ldef/arl;->d()I

    move-result v5

    invoke-virtual {v4}, Ldef/arl;->e()I

    move-result v13

    invoke-virtual {v4}, Ldef/arl;->Wm()Landroid/telephony/TelephonyManager;

    move-result-object v16

    move-object/from16 v20, v14

    invoke-virtual {v4}, Ldef/arl;->b()Ljava/util/ArrayList;

    move-result-object v14

    move-object/from16 v21, v15

    invoke-virtual {v4}, Ldef/arl;->Wq()Ljava/util/ArrayList;

    move-result-object v15

    const/4 v2, 0x2

    if-ne v13, v2, :cond_6

    const-string v0, "1"

    :cond_6
    move-object/from16 v22, v0

    if-eqz v16, :cond_a

    sget-object v0, Ldef/asj;->a:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_b

    if-eqz v0, :cond_7

    :try_start_1
    iget-object v0, v1, Ldef/arc;->e:Landroid/content/Context;

    invoke-static {v0}, Ldef/asv;->q(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/asj;->a:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    :try_start_2
    const-string v2, "APS"
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_b

    move-object/from16 v23, v3

    :try_start_3
    const-string v3, "getApsReq part4"

    invoke-static {v0, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_7
    :goto_2
    move-object/from16 v23, v3

    :goto_3
    sget-object v0, Ldef/asj;->a:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "888888888888888"

    sput-object v0, Ldef/asj;->a:Ljava/lang/String;

    :cond_8
    sget-object v0, Ldef/asj;->b:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2

    if-eqz v0, :cond_9

    :try_start_4
    invoke-virtual/range {v16 .. v16}, Landroid/telephony/TelephonyManager;->getSubscriberId()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/asj;->b:Ljava/lang/String;
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_4

    :catch_1
    move-exception v0

    :try_start_5
    const-string v2, "APS"

    const-string v3, "getApsReq part2"

    invoke-static {v0, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    :goto_4
    sget-object v0, Ldef/asj;->b:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "888888888888888"

    sput-object v0, Ldef/asj;->b:Ljava/lang/String;
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_5

    :catch_2
    move-exception v0

    move-object/from16 v5, v23

    goto/16 :goto_21

    :cond_a
    move-object/from16 v23, v3

    :cond_b
    :goto_5
    :try_start_6
    iget-object v0, v1, Ldef/arc;->bDu:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_3

    goto :goto_6

    :catch_3
    move-exception v0

    :try_start_7
    const-string v3, "APS"

    const-string v2, "getApsReq part"

    invoke-static {v0, v3, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_6
    invoke-static {v0}, Ldef/asf;->b(Landroid/net/NetworkInfo;)I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_d

    invoke-static/range {v16 .. v16}, Ldef/asf;->b(Landroid/telephony/TelephonyManager;)Ljava/lang/String;

    move-result-object v0

    iget-boolean v2, v1, Ldef/arc;->bEd:Z

    if-eqz v2, :cond_c

    iget-object v2, v1, Ldef/arc;->bDv:Ldef/arm;

    iget-object v2, v1, Ldef/arc;->bDA:Landroid/net/wifi/WifiInfo;

    invoke-static {v2}, Ldef/arm;->a(Landroid/net/wifi/WifiInfo;)Z

    move-result v2

    if-eqz v2, :cond_c

    const-string v2, "2"

    goto :goto_7

    :cond_c
    const-string v2, "1"

    :goto_7
    move-object v3, v0

    goto :goto_8

    :cond_d
    const/4 v2, 0x0

    iput-object v2, v1, Ldef/arc;->bDA:Landroid/net/wifi/WifiInfo;

    move-object/from16 v3, v19

    move-object/from16 v2, v20

    :goto_8
    invoke-virtual {v14}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_12

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    packed-switch v13, :pswitch_data_0

    move-object/from16 v25, v2

    move-object/from16 v26, v3

    move-object/from16 v24, v4

    const-string v2, "resetCdmaData"

    goto/16 :goto_c

    :pswitch_0
    const/4 v13, 0x0

    invoke-virtual {v14, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ldef/ark;

    move-object/from16 v24, v4

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    invoke-virtual {v0, v13, v4}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    const-string v4, "<mcc>"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v14, Ldef/ark;->a:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "</mcc>"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "<sid>"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v14, Ldef/ark;->g:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "</sid>"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "<nid>"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v14, Ldef/ark;->h:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "</nid>"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "<bid>"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v14, Ldef/ark;->i:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "</bid>"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v14, Ldef/ark;->f:I

    if-lez v4, :cond_f

    iget v4, v14, Ldef/ark;->e:I

    if-lez v4, :cond_f

    invoke-direct/range {p0 .. p0}, Ldef/arc;->We()Z

    move-result v4

    if-eqz v4, :cond_e

    iget-object v4, v1, Ldef/arc;->bDI:Ljava/lang/Object;

    const-string v13, "setCdmaLatLon"

    move-object/from16 v25, v2

    move-object/from16 v26, v3

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Object;

    iget v2, v14, Ldef/ark;->e:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v16, 0x0

    aput-object v2, v3, v16

    iget v2, v14, Ldef/ark;->f:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v16, 0x1

    aput-object v2, v3, v16

    invoke-static {v4, v13, v3}, Ldef/aqh;->f(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    :cond_e
    move-object/from16 v25, v2

    move-object/from16 v26, v3

    :goto_9
    const-string v2, "<lon>"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v14, Ldef/ark;->f:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "</lon>"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "<lat>"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v14, Ldef/ark;->e:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "</lat>"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_a

    :cond_f
    move-object/from16 v25, v2

    move-object/from16 v26, v3

    const-string v2, "resetCdmaData"

    invoke-direct {v1, v2}, Ldef/arc;->a(Ljava/lang/String;)V

    :goto_a
    const-string v2, "<signal>"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v14, Ldef/ark;->j:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "</signal>"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_10
    move-object/from16 v27, v2

    goto/16 :goto_d

    :pswitch_1
    move-object/from16 v25, v2

    move-object/from16 v26, v3

    move-object/from16 v24, v4

    const-string v2, "resetCdmaData"

    invoke-direct {v1, v2}, Ldef/arc;->a(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {v14, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/ark;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    invoke-virtual {v0, v2, v4}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    const-string v2, "<mcc>"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v3, Ldef/ark;->a:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "</mcc>"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "<mnc>"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v3, Ldef/ark;->b:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "</mnc>"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "<lac>"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v3, Ldef/ark;->c:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "</lac>"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "<cellid>"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v3, Ldef/ark;->d:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "</cellid>"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "<signal>"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v3, Ldef/ark;->j:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "</signal>"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    :goto_b
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_10

    invoke-virtual {v14, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldef/ark;

    iget-object v13, v1, Ldef/arc;->bEa:Ljava/lang/StringBuilder;

    move-object/from16 v27, v2

    iget v2, v4, Ldef/ark;->c:I

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Ldef/arc;->bEa:Ljava/lang/StringBuilder;

    iget v13, v4, Ldef/ark;->d:I

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, ","

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Ldef/arc;->bEa:Ljava/lang/StringBuilder;

    iget v4, v4, Ldef/ark;->j:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v4, 0x1

    sub-int/2addr v2, v4

    if-ge v3, v2, :cond_11

    iget-object v2, v1, Ldef/arc;->bEa:Ljava/lang/StringBuilder;

    const-string v4, "*"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_11
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v2, v27

    goto :goto_b

    :goto_c
    invoke-direct {v1, v2}, Ldef/arc;->a(Ljava/lang/String;)V

    move-object/from16 v27, v21

    :goto_d
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    move-object/from16 v2, v27

    goto :goto_e

    :cond_12
    move-object/from16 v25, v2

    move-object/from16 v26, v3

    move-object/from16 v24, v4

    move-object/from16 v2, v21

    :goto_e
    and-int/lit8 v0, v5, 0x4

    const/4 v3, 0x4

    if-ne v0, v3, :cond_13

    invoke-virtual {v15}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    iget-object v0, v0, Ldef/ary;->z:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    iget-object v0, v0, Ldef/ary;->z:Ljava/util/ArrayList;

    invoke-virtual {v0, v15}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_f

    :cond_13
    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    iget-object v0, v0, Ldef/ary;->z:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :goto_f
    iget-object v0, v1, Ldef/arc;->bDv:Ldef/arm;

    iget-object v0, v1, Ldef/arc;->bDA:Landroid/net/wifi/WifiInfo;

    invoke-static {v0}, Ldef/arm;->a(Landroid/net/wifi/WifiInfo;)Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, v1, Ldef/arc;->bEb:Ljava/lang/StringBuilder;

    iget-object v4, v1, Ldef/arc;->bDA:Landroid/net/wifi/WifiInfo;

    invoke-virtual {v4}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ","

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v1, Ldef/arc;->bDA:Landroid/net/wifi/WifiInfo;

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v4

    const/16 v0, -0x80

    if-ge v4, v0, :cond_14

    :goto_10
    const/4 v4, 0x0

    goto :goto_11

    :cond_14
    const/16 v0, 0x7f

    if-le v4, v0, :cond_15

    goto :goto_10

    :cond_15
    :goto_11
    iget-object v0, v1, Ldef/arc;->bEb:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ","

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v1, Ldef/arc;->bDA:Landroid/net/wifi/WifiInfo;

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v0
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_2

    const/16 v4, 0x20

    :try_start_8
    iget-object v13, v1, Ldef/arc;->bDA:Landroid/net/wifi/WifiInfo;

    invoke-virtual {v13}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v13

    const-string v14, "UTF-8"

    invoke-virtual {v13, v14}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v13

    array-length v13, v13
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_4
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_8} :catch_2

    goto :goto_12

    :catch_4
    const/16 v13, 0x20

    :goto_12
    if-lt v13, v4, :cond_16

    :try_start_9
    const-string v0, "unkwn"

    :cond_16
    iget-object v4, v1, Ldef/arc;->bEb:Ljava/lang/StringBuilder;

    const-string v13, "*"

    const-string v14, "."

    invoke-virtual {v0, v13, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v1, Ldef/arc;->i:Ljava/util/ArrayList;

    if-eqz v0, :cond_19

    iget-object v4, v1, Ldef/arc;->c:Ljava/lang/Object;

    monitor-enter v4
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_9} :catch_2

    :try_start_a
    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    iget-object v0, v0, Ldef/ary;->bFc:Ljava/util/ArrayList;

    if-eqz v0, :cond_17

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    iget-object v0, v0, Ldef/ary;->bFc:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    iget-object v0, v0, Ldef/ary;->bFc:Ljava/util/ArrayList;

    iget-object v13, v1, Ldef/arc;->i:Ljava/util/ArrayList;

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_17
    monitor-exit v4
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    goto :goto_13

    :catchall_0
    move-exception v0

    :try_start_b
    monitor-exit v4

    throw v0

    :cond_18
    invoke-direct/range {p0 .. p0}, Ldef/arc;->p()V

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    iget-object v0, v0, Ldef/ary;->bFc:Ljava/util/ArrayList;

    if-eqz v0, :cond_19

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    iget-object v0, v0, Ldef/ary;->bFc:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_19
    :goto_13
    iget-object v0, v1, Ldef/arc;->bDB:Lorg/json/JSONObject;

    const-string v4, "reversegeo"

    invoke-static {v0, v4}, Ldef/asf;->f(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v0
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_b} :catch_2

    if-eqz v0, :cond_1a

    :try_start_c
    iget-object v0, v1, Ldef/arc;->bDB:Lorg/json/JSONObject;

    const-string v4, "reversegeo"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v0
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_c} :catch_5

    goto :goto_14

    :catch_5
    move-exception v0

    :try_start_d
    const-string v4, "APS"

    const-string v13, "getApsReq part"

    invoke-static {v0, v4, v13}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1a
    const/4 v0, 0x1

    :goto_14
    if-nez v0, :cond_1b

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    const/4 v4, 0x2

    :goto_15
    iput-short v4, v0, Ldef/ary;->a:S

    goto :goto_16

    :cond_1b
    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    const/4 v4, 0x0

    goto :goto_15

    :goto_16
    iget-object v0, v1, Ldef/arc;->bDB:Lorg/json/JSONObject;

    const-string v4, "multi"

    invoke-static {v0, v4}, Ldef/asf;->f(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v0
    :try_end_d
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_d} :catch_2

    if-eqz v0, :cond_1c

    :try_start_e
    iget-object v0, v1, Ldef/arc;->bDB:Lorg/json/JSONObject;

    const-string v4, "multi"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "1"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    iget-short v4, v0, Ldef/ary;->a:S

    const/4 v13, 0x1

    add-int/2addr v4, v13

    int-to-short v4, v4

    iput-short v4, v0, Ldef/ary;->a:S
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_e} :catch_6

    goto :goto_17

    :catch_6
    move-exception v0

    :try_start_f
    const-string v4, "APS"

    const-string v13, "getApsReq"

    invoke-static {v0, v4, v13}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1c
    :goto_17
    invoke-direct/range {p0 .. p0}, Ldef/arc;->h()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-direct/range {p0 .. p0}, Ldef/arc;->n()V

    goto :goto_18

    :cond_1d
    iget-object v0, v1, Ldef/arc;->bDy:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    iget-object v0, v0, Ldef/ary;->bFd:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :goto_18
    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    move-object/from16 v4, v18

    iput-object v4, v0, Ldef/ary;->b:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    iput-object v6, v0, Ldef/ary;->c:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    invoke-static {}, Ldef/asf;->d()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Ldef/ary;->d:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "android"

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ldef/asf;->e()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Ldef/ary;->e:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    iget-object v4, v1, Ldef/arc;->e:Landroid/content/Context;

    invoke-static {v4}, Ldef/asf;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Ldef/ary;->f:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    move-object/from16 v4, v22

    iput-object v4, v0, Ldef/ary;->g:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    iput-object v7, v0, Ldef/ary;->h:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    const-string v4, "0"

    iput-object v4, v0, Ldef/ary;->i:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    iput-object v8, v0, Ldef/ary;->j:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    iput-object v9, v0, Ldef/ary;->k:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    iput-object v10, v0, Ldef/ary;->l:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    iput-object v11, v0, Ldef/ary;->m:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    sget-object v4, Ldef/asj;->a:Ljava/lang/String;

    iput-object v4, v0, Ldef/ary;->n:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    sget-object v4, Ldef/asj;->b:Ljava/lang/String;

    iput-object v4, v0, Ldef/ary;->o:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Ldef/ary;->p:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    iget-object v4, v1, Ldef/arc;->z:Ljava/lang/String;

    iput-object v4, v0, Ldef/ary;->q:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    const-string v4, "3.2.0"

    iput-object v4, v0, Ldef/ary;->s:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    invoke-direct/range {p0 .. p0}, Ldef/arc;->z()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Ldef/ary;->t:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    const-string v4, ""

    iput-object v4, v0, Ldef/ary;->r:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    move-object/from16 v4, v26

    iput-object v4, v0, Ldef/ary;->u:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    move-object/from16 v4, v25

    iput-object v4, v0, Ldef/ary;->v:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    iput v5, v0, Ldef/ary;->w:I

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    iput-object v2, v0, Ldef/ary;->x:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    iget-object v2, v1, Ldef/arc;->bEa:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ldef/ary;->y:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    invoke-virtual/range {v24 .. v24}, Ldef/arl;->l()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ldef/ary;->A:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v4

    sget-wide v6, Ldef/arc;->x:J

    const/4 v2, 0x0

    sub-long/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ldef/ary;->E:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    iget-object v2, v1, Ldef/arc;->bEb:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ldef/ary;->B:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    iget-object v2, v1, Ldef/arc;->bDy:Ljava/util/ArrayList;

    iput-object v2, v0, Ldef/ary;->bFd:Ljava/util/ArrayList;

    iget-object v0, v1, Ldef/arc;->al:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1e

    iget-object v0, v1, Ldef/arc;->e:Landroid/content/Context;

    invoke-static {v0}, Ldef/asv;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Ldef/arc;->al:Ljava/lang/String;

    :cond_1e
    iget-object v0, v1, Ldef/arc;->bDD:Ldef/ary;

    iget-object v2, v1, Ldef/arc;->al:Ljava/lang/String;

    iput-object v2, v0, Ldef/ary;->F:Ljava/lang/String;

    iget-object v0, v1, Ldef/arc;->bEa:Ljava/lang/StringBuilder;

    iget-object v2, v1, Ldef/arc;->bEa:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    iget-object v0, v1, Ldef/arc;->bEb:Ljava/lang/StringBuilder;

    iget-object v2, v1, Ldef/arc;->bEb:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    invoke-virtual {v0, v4, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_f} :catch_2

    new-instance v0, Ldef/arx;

    invoke-direct {v0}, Ldef/arx;-><init>()V

    const-string v2, ""

    :try_start_10
    iget-object v4, v1, Ldef/arc;->bDD:Ldef/ary;

    invoke-virtual {v4}, Ldef/ary;->a()[B

    move-result-object v8
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_10} :catch_a

    :try_start_11
    iget-object v5, v1, Ldef/arc;->bDO:Ldef/arv;

    iget-object v6, v1, Ldef/arc;->e:Landroid/content/Context;

    iget-object v7, v1, Ldef/arc;->bDB:Lorg/json/JSONObject;

    invoke-static {}, Ldef/asj;->a()Ljava/lang/String;

    move-result-object v9

    move/from16 v10, p2

    invoke-virtual/range {v5 .. v10}, Ldef/arv;->a(Landroid/content/Context;Lorg/json/JSONObject;[BLjava/lang/String;Z)Ldef/aqw;

    move-result-object v4

    iget-object v5, v1, Ldef/arc;->bDO:Ldef/arv;

    invoke-virtual {v5}, Ldef/arv;->a()I

    move-result v5

    if-eqz v4, :cond_1f

    iget-object v2, v4, Ldef/aqw;->a:[B

    iget-object v6, v4, Ldef/aqw;->c:Ljava/lang/String;
    :try_end_11
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_11} :catch_9

    goto :goto_19

    :cond_1f
    move-object v6, v2

    const/4 v2, 0x0

    :goto_19
    int-to-long v7, v5

    move-object/from16 v5, v23

    :try_start_12
    invoke-virtual {v5, v7, v8}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->a(J)V
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_12 .. :try_end_12} :catch_8

    if-nez p1, :cond_34

    if-eqz v2, :cond_32

    array-length v9, v2

    if-nez v9, :cond_20

    goto/16 :goto_1e

    :cond_20
    new-instance v3, Ljava/lang/String;

    const-string v9, "UTF-8"

    invoke-direct {v3, v2, v9}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const-string v9, "\"status\":\"0\""

    invoke-virtual {v3, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_21

    iget-object v2, v1, Ldef/arc;->e:Landroid/content/Context;

    invoke-virtual {v0, v3, v2, v4}, Ldef/arx;->a(Ljava/lang/String;Landroid/content/Context;Ldef/aqw;)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object v0

    iget-object v2, v1, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->f(Ljava/lang/String;)V

    invoke-virtual {v0, v7, v8}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->a(J)V

    return-object v0

    :cond_21
    invoke-static {v2}, Ldef/arn;->a([B)[B

    move-result-object v2

    const/4 v3, 0x5

    if-nez v2, :cond_23

    invoke-virtual {v5, v3}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->setErrorCode(I)V

    iget-object v0, v1, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    const-string v2, "decrypt response data error"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_22

    iget-object v0, v1, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " #csid:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_22
    iget-object v0, v1, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->aj(Ljava/lang/String;)V

    return-object v5

    :cond_23
    invoke-virtual {v0, v2}, Ldef/arx;->Q([B)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object v0

    if-nez v0, :cond_25

    new-instance v0, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    const-string v2, ""

    invoke-direct {v0, v2}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->setErrorCode(I)V

    iget-object v2, v1, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    const-string v3, "location is null"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_24

    iget-object v2, v1, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, " #csid:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_24
    iget-object v2, v1, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->aj(Ljava/lang/String;)V

    return-object v0

    :cond_25
    iget-object v2, v1, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->f(Ljava/lang/String;)V

    :try_start_13
    const-string v2, "-1"

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->c()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_27

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->getAccuracy()F

    move-result v2

    const/high16 v4, 0x40a00000    # 5.0f

    cmpg-float v2, v2, v4

    if-gtz v2, :cond_27

    iget-boolean v2, v1, Ldef/arc;->bDT:Z

    if-nez v2, :cond_28

    invoke-direct/range {p0 .. p0}, Ldef/arc;->h()Z

    move-result v2

    if-eqz v2, :cond_28

    iget-object v2, v1, Ldef/arc;->bDU:Ldef/arc$b;

    if-nez v2, :cond_26

    new-instance v2, Ldef/arc$b;

    invoke-direct {v2, v1}, Ldef/arc$b;-><init>(Ldef/arc;)V

    iput-object v2, v1, Ldef/arc;->bDU:Ldef/arc$b;

    :cond_26
    iget-object v2, v1, Ldef/arc;->bDS:Landroid/bluetooth/BluetoothAdapter;

    iget-object v4, v1, Ldef/arc;->bDU:Ldef/arc$b;

    invoke-virtual {v2, v4}, Landroid/bluetooth/BluetoothAdapter;->startLeScan(Landroid/bluetooth/BluetoothAdapter$LeScanCallback;)Z

    const/4 v2, 0x1

    iput-boolean v2, v1, Ldef/arc;->bDT:Z

    goto :goto_1a

    :cond_27
    invoke-direct/range {p0 .. p0}, Ldef/arc;->i()V
    :try_end_13
    .catch Ljava/lang/Throwable; {:try_start_13 .. :try_end_13} :catch_7

    goto :goto_1a

    :catch_7
    nop

    :cond_28
    :goto_1a
    invoke-virtual {v0, v7, v8}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->a(J)V

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->getErrorCode()I

    move-result v2

    if-eqz v2, :cond_2a

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_29

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->fT()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " #csid:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->aj(Ljava/lang/String;)V

    :cond_29
    return-object v0

    :cond_2a
    invoke-static {v0}, Ldef/asf;->e(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Z

    move-result v2

    const/4 v4, 0x6

    if-eqz v2, :cond_2f

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->vB()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->getErrorCode()I

    move-result v2

    if-nez v2, :cond_2e

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->fS()I

    move-result v2

    if-nez v2, :cond_2e

    const-string v2, "-5"

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->c()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2c

    const-string v2, "1"

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->c()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2c

    const-string v2, "2"

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->c()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2c

    const-string v2, "14"

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->c()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2c

    const-string v2, "24"

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->c()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2c

    const-string v2, "-1"

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->c()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2b

    goto :goto_1b

    :cond_2b
    invoke-virtual {v0, v4}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->F(I)V

    goto :goto_1c

    :cond_2c
    :goto_1b
    invoke-virtual {v0, v3}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->F(I)V

    :goto_1c
    iget-object v2, v1, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->c()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2d

    iget-object v2, v1, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, " #csid:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2d
    iget-object v2, v1, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->aj(Ljava/lang/String;)V

    :cond_2e
    iget-boolean v2, v1, Ldef/arc;->T:Z

    invoke-virtual {v0, v2}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->A(Z)V

    iget-boolean v2, v1, Ldef/arc;->S:Z

    invoke-virtual {v0, v2}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->a(Z)V

    goto/16 :goto_1f

    :cond_2f
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->a()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Ldef/arc;->I:Ljava/lang/String;

    invoke-virtual {v0, v4}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->setErrorCode(I)V

    iget-object v2, v1, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "location faile retype:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->c()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " rdesc:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Ldef/arc;->I:Ljava/lang/String;

    if-eqz v4, :cond_30

    iget-object v4, v1, Ldef/arc;->I:Ljava/lang/String;

    goto :goto_1d

    :cond_30
    const-string v4, "null"

    :goto_1d
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_31

    iget-object v2, v1, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, " #csid:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_31
    iget-object v2, v1, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->f(Ljava/lang/String;)V

    iget-object v2, v1, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->aj(Ljava/lang/String;)V

    return-object v0

    :cond_32
    :goto_1e
    invoke-virtual {v5, v3}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->setErrorCode(I)V

    iget-object v0, v1, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    const-string v2, "please check the network"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_33

    iget-object v0, v1, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " #csid:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_33
    iget-object v0, v1, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->f(Ljava/lang/String;)V

    iget-object v0, v1, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->aj(Ljava/lang/String;)V

    return-object v5

    :cond_34
    move-object v0, v5

    :goto_1f
    return-object v0

    :catch_8
    move-exception v0

    goto :goto_20

    :catch_9
    move-exception v0

    move-object/from16 v5, v23

    :goto_20
    const-string v2, "APS"

    const-string v4, "getApsLoc req"

    invoke-static {v0, v2, v4}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->setErrorCode(I)V

    iget-object v0, v1, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->f(Ljava/lang/String;)V

    iget-object v0, v1, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    const-string v2, "please check the network"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v1, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->aj(Ljava/lang/String;)V

    return-object v5

    :catch_a
    move-exception v0

    move-object/from16 v5, v23

    const-string v2, "APS"

    const-string v3, "getApsLoc buildV4Dot2"

    invoke-static {v0, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x3

    invoke-virtual {v5, v2}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->setErrorCode(I)V

    iget-object v2, v1, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "buildV4Dot2 error "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v1, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->aj(Ljava/lang/String;)V

    return-object v5

    :catch_b
    move-exception v0

    move-object v5, v3

    :goto_21
    iget-object v2, v1, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "get parames error:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x3

    invoke-virtual {v5, v2}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->setErrorCode(I)V

    iget-object v0, v1, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->aj(Ljava/lang/String;)V

    iget-object v0, v1, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->f(Ljava/lang/String;)V

    return-object v5

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private p()V
    .locals 2

    const/4 v0, 0x0

    iput-object v0, p0, Ldef/arc;->bDA:Landroid/net/wifi/WifiInfo;

    iget-object v0, p0, Ldef/arc;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Ldef/arc;->bCd:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v1, p0, Ldef/arc;->bDx:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private q()V
    .locals 4

    iget-boolean v0, p0, Ldef/arc;->bEf:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    iget-boolean v1, p0, Ldef/arc;->bEe:Z

    if-eqz v1, :cond_1

    :try_start_0
    iget-object v1, p0, Ldef/arc;->bDv:Ldef/arm;

    invoke-virtual {v1}, Ldef/arm;->e()Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v1, :cond_2

    :try_start_1
    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v2

    sput-wide v2, Ldef/arc;->w:J
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v1

    move-object v0, v1

    const/4 v1, 0x0

    :goto_0
    const-string v2, "APS"

    const-string v3, "updateWifi part"

    invoke-static {v0, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :cond_2
    :goto_1
    if-nez v1, :cond_3

    :try_start_2
    iget-object v0, p0, Ldef/arc;->bDv:Ldef/arm;

    invoke-virtual {v0}, Ldef/arm;->d()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v0

    sput-wide v0, Ldef/arc;->w:J
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    const-string v1, "APS"

    const-string v2, "updateWifi"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_2
    return-void
.end method

.method private s()Z
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0}, Ldef/arc;->VY()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Ldef/arc;->t()Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v1

    goto :goto_0

    :catch_0
    move-exception v1

    const-string v2, "APS"

    const-string v3, "collStarted"

    invoke-static {v1, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return v0
.end method

.method private t()Z
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Ldef/arc;->bDH:Ljava/lang/Object;

    const-string v2, "isStarted"

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Ldef/aqh;->f(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :catch_0
    return v0
.end method

.method private v()V
    .locals 3

    invoke-direct {p0}, Ldef/arc;->VY()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Ldef/arc;->s()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0x14

    sput v0, Ldef/asj;->f:I

    :try_start_0
    iget-object v0, p0, Ldef/arc;->bDH:Ljava/lang/Object;

    const-string v1, "destroy"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Ldef/aqh;->f(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "APS"

    const-string v2, "stop3rdCM"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private w()I
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Ldef/arc;->bDH:Ljava/lang/Object;

    const-string v2, "getLeftUploadNum"

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Ldef/aqh;->f(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :catch_0
    return v0
.end method

.method private z()Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Ldef/arc;->bDH:Ljava/lang/Object;

    if-eqz v1, :cond_0

    iget-object v1, p0, Ldef/arc;->bDH:Ljava/lang/Object;

    const-string v2, "getInnerString"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    const-string v5, "version"

    aput-object v5, v3, v4

    invoke-static {v1, v2, v3}, Ldef/aqh;->f(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    goto :goto_0

    :catch_0
    move-exception v1

    const-string v2, "APS"

    const-string v3, "getCollVer"

    invoke-static {v1, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-object v0
.end method


# virtual methods
.method public final declared-synchronized VX()Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    move-object/from16 v7, p0

    monitor-enter p0

    :try_start_0
    iget-object v0, v7, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    const/4 v8, 0x0

    if-lez v0, :cond_0

    iget-object v0, v7, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    iget-object v1, v7, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    invoke-virtual {v0, v8, v1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    :cond_0
    iget-object v0, v7, Ldef/arc;->e:Landroid/content/Context;

    const/4 v1, 0x1

    if-nez v0, :cond_1

    iget-object v0, v7, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    const-string v2, "context is null"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v0, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    const-string v2, ""

    invoke-direct {v0, v2}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->setErrorCode(I)V

    iget-object v1, v7, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->aj(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_1
    :try_start_1
    iget v0, v7, Ldef/arc;->y:I

    add-int/2addr v0, v1

    iput v0, v7, Ldef/arc;->y:I

    iget v0, v7, Ldef/arc;->y:I

    const/4 v2, 0x0

    if-ne v0, v1, :cond_8

    invoke-direct/range {p0 .. p0}, Ldef/arc;->VZ()V

    iget-object v0, v7, Ldef/arc;->bDv:Ldef/arm;

    if-eqz v0, :cond_3

    iget-object v0, v7, Ldef/arc;->e:Landroid/content/Context;

    if-eqz v0, :cond_3

    iget-boolean v0, v7, Ldef/arc;->bDJ:Z

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    iget-object v0, v7, Ldef/arc;->bDv:Ldef/arm;

    iget-boolean v3, v7, Ldef/arc;->bDJ:Z

    invoke-virtual {v0, v3}, Ldef/arm;->a(Z)V

    :cond_3
    :goto_0
    iget-object v0, v7, Ldef/arc;->e:Landroid/content/Context;

    if-eqz v0, :cond_8

    invoke-direct/range {p0 .. p0}, Ldef/arc;->VY()Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_4

    :try_start_2
    iget-object v0, v7, Ldef/arc;->bDH:Ljava/lang/Object;

    const-string v3, "getColUpHist"

    new-array v4, v8, [Ljava/lang/Object;

    invoke-static {v0, v3, v4}, Ldef/aqh;->f(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catch_0
    :cond_4
    :try_start_3
    invoke-direct/range {p0 .. p0}, Ldef/arc;->We()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, v7, Ldef/arc;->bDI:Ljava/lang/Object;

    const-string v3, "getOffDlHist"

    new-array v4, v8, [Ljava/lang/Object;

    invoke-static {v0, v3, v4}, Ldef/aqh;->f(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_5
    iget-object v0, v7, Ldef/arc;->bDI:Ljava/lang/Object;

    if-eqz v0, :cond_6

    iget-object v0, v7, Ldef/arc;->bDI:Ljava/lang/Object;

    const-string v3, "stopOff"

    new-array v4, v8, [Ljava/lang/Object;

    invoke-static {v0, v3, v4}, Ldef/aqh;->f(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    iput-boolean v8, v7, Ldef/arc;->bDW:Z
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catch_1
    :cond_6
    :goto_1
    :try_start_4
    iget-object v0, v7, Ldef/arc;->z:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    iget-object v0, v7, Ldef/arc;->e:Landroid/content/Context;

    const-string v3, "pref"

    invoke-virtual {v0, v3, v8}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    iget-object v0, v7, Ldef/arc;->e:Landroid/content/Context;

    if-eqz v0, :cond_8

    if-eqz v3, :cond_8

    const-string v4, "smac"

    invoke-interface {v3, v4}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v0, :cond_7

    :try_start_5
    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/String;

    invoke-static {v0}, Ldef/asw;->b(Ljava/lang/String;)[B

    move-result-object v0

    const-string v6, "UTF-8"

    invoke-direct {v5, v0, v6}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_2

    :catch_2
    move-exception v0

    :try_start_6
    const-string v5, "APS"

    const-string v6, "getSmac"

    invoke-static {v0, v5, v6}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_7
    move-object v5, v2

    :goto_2
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, "00:00:00:00:00:00"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    iput-object v5, v7, Ldef/arc;->z:Ljava/lang/String;

    :cond_8
    iget-wide v3, v7, Ldef/arc;->r:J

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v5

    const/4 v0, 0x0

    sub-long/2addr v5, v3

    const-wide/16 v3, 0x320

    const-wide/16 v9, 0x0

    cmp-long v0, v5, v3

    if-gez v0, :cond_a

    iget-object v0, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-static {v0}, Ldef/asf;->e(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-static {}, Ldef/asf;->a()J

    move-result-wide v3

    iget-object v0, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->getTime()J

    move-result-wide v5

    const/4 v0, 0x0

    sub-long/2addr v3, v5

    goto :goto_3

    :cond_9
    move-wide v3, v9

    :goto_3
    const-wide/16 v5, 0x2710

    cmp-long v0, v3, v5

    if-gtz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_4

    :cond_a
    const/4 v0, 0x0

    :goto_4
    const/4 v3, 0x2

    if-eqz v0, :cond_c

    iget-object v0, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-static {v0}, Ldef/asf;->e(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Z

    move-result v0

    if-eqz v0, :cond_c

    iget-boolean v0, v7, Ldef/arc;->U:Z

    if-eqz v0, :cond_b

    iget-object v0, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->getTime()J

    move-result-wide v0

    invoke-static {v0, v1}, Ldef/arz;->b(J)Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-virtual {v0, v3}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->F(I)V

    :cond_b
    iget-object v0, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_c
    :try_start_7
    iget-object v0, v7, Ldef/arc;->bDw:Ldef/arl;

    iget-boolean v4, v7, Ldef/arc;->u:Z

    invoke-virtual {v0, v4, v8}, Ldef/arl;->a(ZZ)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :try_start_8
    invoke-direct/range {p0 .. p0}, Ldef/arc;->l()V

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v4

    iput-wide v4, v7, Ldef/arc;->s:J

    invoke-direct/range {p0 .. p0}, Ldef/arc;->m()V

    invoke-direct/range {p0 .. p0}, Ldef/arc;->o()V
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_8} :catch_3
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    goto :goto_5

    :catch_3
    move-exception v0

    :try_start_9
    const-string v4, "APS"

    const-string v5, "getLocation"

    invoke-static {v0, v4, v5}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_5
    invoke-direct {v7, v8}, Ldef/arc;->cu(Z)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v7, Ldef/arc;->aw:Ljava/lang/String;

    iget-object v0, v7, Ldef/arc;->aw:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    iget-boolean v0, v7, Ldef/arc;->R:Z

    if-nez v0, :cond_d

    iget-object v0, v7, Ldef/arc;->e:Landroid/content/Context;

    invoke-virtual {v7, v8, v0}, Ldef/arc;->a(ZLandroid/content/Context;)V

    :cond_d
    const/4 v4, 0x4

    :goto_6
    if-lez v4, :cond_e

    iget v0, v7, Ldef/arc;->b:I

    if-eqz v0, :cond_e

    const-wide/16 v0, 0x1f4

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    add-int/lit8 v4, v4, -0x1

    goto :goto_6

    :cond_e
    iget v0, v7, Ldef/arc;->b:I

    if-nez v0, :cond_f

    iget-object v0, v7, Ldef/arc;->bDQ:Ldef/ard;

    invoke-virtual {v0}, Ldef/ard;->Wf()Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object v0

    iput-object v0, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iget-object v0, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    if-eqz v0, :cond_f

    iget-object v0, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_f
    :try_start_a
    new-instance v0, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    const-string v1, ""

    invoke-direct {v0, v1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;-><init>(Ljava/lang/String;)V

    iget v1, v7, Ldef/arc;->bDY:I

    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->setErrorCode(I)V

    iget-object v1, v7, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->aj(Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_10
    :try_start_b
    invoke-direct/range {p0 .. p0}, Ldef/arc;->We()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-boolean v0, v7, Ldef/arc;->bDW:Z

    if-nez v0, :cond_11

    iget-object v0, v7, Ldef/arc;->bDI:Ljava/lang/Object;

    const-string v5, "startOff"

    new-array v6, v3, [Ljava/lang/Object;

    iget-object v11, v7, Ldef/arc;->bDB:Lorg/json/JSONObject;

    aput-object v11, v6, v8

    iget-object v11, v7, Ldef/arc;->aw:Ljava/lang/String;

    aput-object v11, v6, v1

    invoke-static {v0, v5, v6}, Ldef/aqh;->f(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    iput-boolean v1, v7, Ldef/arc;->bDW:Z
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_b} :catch_4
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    goto :goto_7

    :catch_4
    move-exception v0

    :try_start_c
    const-string v5, "APS"

    const-string v6, "getLocation:isOffLineLoc"

    invoke-static {v0, v5, v6}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_11
    :goto_7
    iget-object v0, v7, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    invoke-direct {v7, v0, v8}, Ldef/arc;->a(Ljava/lang/StringBuilder;Z)Ljava/lang/StringBuilder;

    move-result-object v0

    iput-object v0, v7, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    iget-boolean v0, v7, Ldef/arc;->u:Z

    if-nez v0, :cond_12

    iget-object v0, v7, Ldef/arc;->bDw:Ldef/arl;

    invoke-virtual {v0}, Ldef/arl;->Wk()Ldef/ark;

    move-result-object v0

    goto :goto_8

    :cond_12
    move-object v0, v2

    :goto_8
    if-nez v0, :cond_13

    iget-object v5, v7, Ldef/arc;->bDN:Ldef/ark;

    if-eqz v5, :cond_14

    :cond_13
    iget-object v5, v7, Ldef/arc;->bDN:Ldef/ark;

    if-eqz v5, :cond_15

    iget-object v5, v7, Ldef/arc;->bDN:Ldef/ark;

    invoke-virtual {v5, v0}, Ldef/ark;->b(Ldef/ark;)Z

    move-result v5

    if-nez v5, :cond_14

    goto :goto_9

    :cond_14
    const/4 v5, 0x0

    goto :goto_a

    :cond_15
    :goto_9
    const/4 v5, 0x1

    :goto_a
    iget-wide v11, v7, Ldef/arc;->r:J

    cmp-long v6, v11, v9

    if-nez v6, :cond_16

    :goto_b
    const/4 v6, 0x1

    goto :goto_c

    :cond_16
    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v11

    iget-wide v13, v7, Ldef/arc;->r:J

    const/4 v6, 0x0

    sub-long/2addr v11, v13

    const-wide/16 v13, 0x4e20

    cmp-long v6, v11, v13

    if-lez v6, :cond_17

    goto :goto_b

    :cond_17
    const/4 v6, 0x0

    :goto_c
    iget-object v11, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    if-eqz v11, :cond_18

    iget-object v11, v7, Ldef/arc;->i:Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v11

    iget-object v12, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-virtual {v12}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->getAccuracy()F

    move-result v12

    const v13, 0x43958000    # 299.0f

    cmpl-float v12, v12, v13

    if-lez v12, :cond_18

    const/4 v12, 0x5

    if-le v11, v12, :cond_18

    const/4 v11, 0x1

    goto :goto_d

    :cond_18
    const/4 v11, 0x0

    :goto_d
    iget-object v12, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    const-wide/16 v13, 0xbb8

    if-eqz v12, :cond_1a

    iget-object v12, v7, Ldef/arc;->M:Ljava/lang/String;

    if-eqz v12, :cond_1a

    if-nez v11, :cond_1a

    if-nez v5, :cond_1a

    iget-boolean v5, v7, Ldef/arc;->U:Z

    if-eqz v5, :cond_1a

    iget-object v5, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-virtual {v5}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->getTime()J

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Ldef/arz;->b(J)Z

    move-result v5

    if-eqz v5, :cond_1a

    invoke-static {}, Ldef/aro;->Ws()Ldef/aro;

    iget-object v5, v7, Ldef/arc;->M:Ljava/lang/String;

    iget-object v12, v7, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v5, v12}, Ldef/aro;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_19

    move/from16 v17, v5

    iget-wide v4, v7, Ldef/arc;->bDM:J

    cmp-long v12, v4, v9

    if-eqz v12, :cond_1b

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v4

    iget-wide v1, v7, Ldef/arc;->bDM:J

    const/4 v12, 0x0

    sub-long/2addr v4, v1

    cmp-long v1, v4, v13

    if-gez v1, :cond_1b

    goto :goto_e

    :cond_19
    move/from16 v17, v5

    :goto_e
    iget-object v1, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-static {v1}, Ldef/asf;->e(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Z

    move-result v1

    if-eqz v1, :cond_1b

    iget-object v0, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    const-string v1, "mem"

    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->d(Ljava/lang/String;)V

    iget-object v0, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-virtual {v0, v3}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->F(I)V

    iget-object v0, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_1a
    const/16 v17, 0x0

    :cond_1b
    if-nez v17, :cond_1c

    :try_start_d
    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v1

    iput-wide v1, v7, Ldef/arc;->bDM:J

    goto :goto_f

    :cond_1c
    iput-wide v9, v7, Ldef/arc;->bDM:J

    :goto_f
    iget-object v1, v7, Ldef/arc;->J:Ljava/lang/String;

    if-eqz v1, :cond_1e

    iget-object v1, v7, Ldef/arc;->aw:Ljava/lang/String;

    iget-object v2, v7, Ldef/arc;->J:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e

    invoke-static {}, Ldef/asf;->a()J

    move-result-wide v1

    iget-wide v3, v7, Ldef/arc;->bDL:J

    const/4 v5, 0x0

    sub-long/2addr v1, v3

    cmp-long v3, v1, v13

    if-gez v3, :cond_1d

    iget-object v1, v7, Ldef/arc;->J:Ljava/lang/String;

    iput-object v1, v7, Ldef/arc;->aw:Ljava/lang/String;

    goto :goto_11

    :cond_1d
    invoke-static {}, Ldef/asf;->a()J

    move-result-wide v1

    iput-wide v1, v7, Ldef/arc;->bDL:J

    iget-object v1, v7, Ldef/arc;->aw:Ljava/lang/String;

    :goto_10
    iput-object v1, v7, Ldef/arc;->J:Ljava/lang/String;

    goto :goto_11

    :cond_1e
    iget-object v1, v7, Ldef/arc;->J:Ljava/lang/String;

    if-nez v1, :cond_1f

    invoke-static {}, Ldef/asf;->a()J

    move-result-wide v1

    iput-wide v1, v7, Ldef/arc;->bDL:J

    iget-object v1, v7, Ldef/arc;->aw:Ljava/lang/String;

    goto :goto_10

    :cond_1f
    invoke-static {}, Ldef/asf;->a()J

    move-result-wide v1

    iput-wide v1, v7, Ldef/arc;->bDL:J

    :goto_11
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v7, Ldef/arc;->aw:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "&"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, v7, Ldef/arc;->T:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "&"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, v7, Ldef/arc;->S:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v7, Ldef/arc;->ax:Ljava/lang/String;

    iget-boolean v1, v7, Ldef/arc;->U:Z

    if-eqz v1, :cond_20

    if-nez v11, :cond_20

    if-nez v6, :cond_20

    invoke-static {}, Ldef/aro;->Ws()Ldef/aro;

    move-result-object v1

    iget-object v2, v7, Ldef/arc;->ax:Ljava/lang/String;

    iget-object v3, v7, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    iget-boolean v4, v7, Ldef/arc;->U:Z

    invoke-virtual {v1, v2, v3, v4}, Ldef/aro;->a(Ljava/lang/String;Ljava/lang/StringBuilder;Z)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object v2

    goto :goto_12

    :cond_20
    const/4 v2, 0x0

    :goto_12
    if-nez v6, :cond_21

    invoke-static {v2}, Ldef/asf;->e(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Z

    move-result v1

    if-eqz v1, :cond_22

    :cond_21
    if-eqz v11, :cond_23

    :cond_22
    const/4 v1, 0x1

    invoke-direct {v7, v8, v1}, Ldef/arc;->p(ZZ)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object v1

    iput-object v1, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iget-object v1, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-static {v1}, Ldef/asf;->e(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Z

    move-result v1

    if-eqz v1, :cond_25

    iget-object v1, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    const-string v2, "new"

    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->d(Ljava/lang/String;)V

    iget-object v1, v7, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v7, Ldef/arc;->M:Ljava/lang/String;

    iput-object v0, v7, Ldef/arc;->bDN:Ldef/ark;

    :goto_13
    invoke-direct/range {p0 .. p0}, Ldef/arc;->j()V

    goto :goto_14

    :cond_23
    if-eqz v6, :cond_24

    const/4 v1, 0x1

    invoke-direct {v7, v8, v1}, Ldef/arc;->p(ZZ)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object v1

    iput-object v1, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iget-object v1, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-static {v1}, Ldef/asf;->e(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Z

    move-result v1

    if-eqz v1, :cond_25

    iget-object v1, v7, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v7, Ldef/arc;->M:Ljava/lang/String;

    iput-object v0, v7, Ldef/arc;->bDN:Ldef/ark;

    goto :goto_13

    :cond_24
    iput-wide v9, v7, Ldef/arc;->bDM:J

    const/4 v1, 0x4

    invoke-virtual {v2, v1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->F(I)V

    iput-object v2, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    const/4 v1, 0x1

    invoke-virtual {v2, v1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->I(I)Lorg/json/JSONObject;

    move-result-object v0

    invoke-direct {v7, v0}, Ldef/arc;->b(Lorg/json/JSONObject;)V

    goto :goto_13

    :cond_25
    :goto_14
    invoke-static {}, Ldef/aro;->Ws()Ldef/aro;

    move-result-object v1

    iget-object v2, v7, Ldef/arc;->ax:Ljava/lang/String;

    iget-object v3, v7, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    iget-object v4, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iget-object v5, v7, Ldef/arc;->e:Landroid/content/Context;

    const/4 v6, 0x1

    invoke-virtual/range {v1 .. v6}, Ldef/aro;->a(Ljava/lang/String;Ljava/lang/StringBuilder;Lcom/autonavi/aps/amapapi/model/AMapLocationServer;Landroid/content/Context;Z)V

    invoke-static {}, Ldef/arr;->Wu()Ldef/arr;

    move-result-object v0

    iget-object v1, v7, Ldef/arc;->e:Landroid/content/Context;

    iget-object v2, v7, Ldef/arc;->aw:Ljava/lang/String;

    iget-object v3, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-virtual {v0, v1, v2, v3}, Ldef/arr;->a(Landroid/content/Context;Ljava/lang/String;Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)V

    iget-object v0, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-static {v0}, Ldef/asf;->e(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Z

    move-result v0

    if-nez v0, :cond_26

    iget-object v2, v7, Ldef/arc;->aw:Ljava/lang/String;

    iget-object v0, v7, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v7, Ldef/arc;->bDB:Lorg/json/JSONObject;

    iget-object v5, v7, Ldef/arc;->e:Landroid/content/Context;

    invoke-direct {v7, v8}, Ldef/arc;->cu(Z)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v6}, Ldef/arc;->a(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Landroid/content/Context;Ljava/lang/String;)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object v0

    invoke-static {v0}, Ldef/asf;->e(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Z

    move-result v1

    if-eqz v1, :cond_26

    iget-object v1, v7, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v7, Ldef/arc;->M:Ljava/lang/String;

    iget-object v1, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iput-object v0, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iget-object v0, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->F(I)V

    iget-object v0, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u79bb\u7ebf\u5b9a\u4f4d\uff0c\u5728\u7ebf\u5b9a\u4f4d\u5931\u8d25\u539f\u56e0:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->fU()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->aj(Ljava/lang/String;)V

    :cond_26
    iget-object v0, v7, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    iget-object v1, v7, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    invoke-virtual {v0, v8, v1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    iget-object v0, v7, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final declared-synchronized Wc()Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    .locals 4

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    iget-object v2, p0, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    :cond_0
    iget-object v0, p0, Ldef/arc;->aw:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    const-string v1, ""

    invoke-direct {v0, v1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;-><init>(Ljava/lang/String;)V

    iget v1, p0, Ldef/arc;->bDY:I

    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->setErrorCode(I)V

    iget-object v1, p0, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->aj(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-static {}, Ldef/aro;->Ws()Ldef/aro;

    move-result-object v0

    invoke-virtual {v0}, Ldef/aro;->b()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Ldef/aro;->Ws()Ldef/aro;

    move-result-object v0

    iget-object v1, p0, Ldef/arc;->ax:Ljava/lang/String;

    iget-object v2, p0, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    iget-object v3, p0, Ldef/arc;->e:Landroid/content/Context;

    invoke-virtual {v0, v1, v2, v3}, Ldef/aro;->a(Ljava/lang/String;Ljava/lang/StringBuilder;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Ldef/aro;->Ws()Ldef/aro;

    move-result-object v1

    iget-object v2, p0, Ldef/arc;->e:Landroid/content/Context;

    invoke-virtual {v1, v2, v0}, Ldef/aro;->a(Landroid/content/Context;Ljava/lang/String;)V

    :cond_2
    invoke-static {}, Ldef/aro;->Ws()Ldef/aro;

    move-result-object v0

    iget-object v1, p0, Ldef/arc;->ax:Ljava/lang/String;

    iget-object v2, p0, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Ldef/arc;->U:Z

    invoke-virtual {v0, v1, v2, v3}, Ldef/aro;->a(Ljava/lang/String;Ljava/lang/StringBuilder;Z)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object v0

    invoke-static {v0}, Ldef/asf;->e(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Ldef/arc;->bDM:J

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->F(I)V

    iput-object v0, p0, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->I(I)Lorg/json/JSONObject;

    move-result-object v1

    invoke-direct {p0, v1}, Ldef/arc;->b(Lorg/json/JSONObject;)V

    invoke-direct {p0}, Ldef/arc;->j()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_3
    :goto_0
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final varargs a(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;[Ljava/lang/String;)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    .locals 3

    invoke-static {}, Ldef/arf;->Wg()Ldef/arf;

    move-result-object v0

    iget-boolean v1, p0, Ldef/arc;->U:Z

    invoke-virtual {v0, v1}, Ldef/arf;->a(Z)V

    if-eqz p2, :cond_3

    array-length v0, p2

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    aget-object v1, p2, v0

    const-string v2, "shake"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {}, Ldef/arf;->Wg()Ldef/arf;

    move-result-object p2

    invoke-virtual {p2, p1}, Ldef/arf;->b(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object p1

    return-object p1

    :cond_1
    aget-object p2, p2, v0

    const-string v0, "fusion"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-static {}, Ldef/arf;->Wg()Ldef/arf;

    invoke-static {p1}, Ldef/arf;->d(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object p1

    :cond_2
    return-object p1

    :cond_3
    :goto_0
    invoke-static {}, Ldef/arf;->Wg()Ldef/arf;

    move-result-object p2

    invoke-virtual {p2, p1}, Ldef/arf;->b(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object p1

    return-object p1
.end method

.method public final a(Landroid/bluetooth/BluetoothDevice;I[B)Ldef/arc$a;
    .locals 16

    move-object/from16 v0, p3

    :try_start_0
    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v11
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    move-object/from16 v13, p0

    :try_start_1
    invoke-direct {v13, v0}, Ldef/arc;->a([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x10

    const/4 v5, 0x0

    if-ne v3, v4, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "0000000000000000"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v3, v2

    const/4 v8, 0x0

    const/4 v9, 0x0

    goto :goto_1

    :cond_0
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v6, 0xc

    if-ne v3, v6, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "00000000000000000000"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    new-array v2, v4, [B

    const/16 v3, 0x9

    invoke-static {v0, v3, v2, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {v2}, Ldef/asf;->b([B)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v6, 0x20

    invoke-virtual {v2, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x19

    aget-byte v3, v0, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    const/16 v6, 0x1a

    aget-byte v6, v0, v6

    and-int/lit16 v6, v6, 0xff

    add-int/2addr v3, v6

    const/16 v6, 0x1b

    aget-byte v6, v0, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x8

    const/16 v7, 0x1c

    aget-byte v7, v0, v7

    and-int/lit16 v7, v7, 0xff

    add-int/2addr v6, v7

    const/16 v7, 0x2d95

    if-eq v6, v7, :cond_5

    const/16 v7, 0x820

    if-eq v3, v7, :cond_5

    const/16 v7, 0x704

    if-eq v3, v7, :cond_5

    if-nez p1, :cond_2

    goto :goto_3

    :cond_2
    move v8, v3

    move v9, v6

    move-object v3, v2

    :goto_1
    const/16 v2, 0x1d

    aget-byte v0, v0, v2

    invoke-virtual/range {p1 .. p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v6

    sget-object v2, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-virtual {v6, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/bluetooth/BluetoothAdapter;->checkBluetoothAddress(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v2, ":"

    invoke-virtual {v6, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v10, 0x6

    new-array v10, v10, [B

    array-length v14, v2

    const/4 v15, 0x0

    :goto_2
    if-ge v5, v14, :cond_3

    aget-object v1, v2, v5

    invoke-static {v1, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    int-to-byte v1, v1

    aput-byte v1, v10, v15

    add-int/lit8 v15, v15, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_3
    new-instance v1, Ldef/arc$a;

    invoke-virtual/range {p1 .. p1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v4

    move-object v2, v1

    move-object v5, v10

    move v7, v8

    move v8, v9

    move v9, v0

    move/from16 v10, p2

    invoke-direct/range {v2 .. v12}, Ldef/arc$a;-><init>(Ljava/lang/String;Ljava/lang/String;[BLjava/lang/String;IIIIJ)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    return-object v1

    :cond_4
    const/4 v1, 0x0

    return-object v1

    :cond_5
    :goto_3
    const/4 v1, 0x0

    return-object v1

    :catch_0
    move-exception v0

    goto :goto_4

    :catch_1
    move-exception v0

    move-object/from16 v13, p0

    :goto_4
    const-string v1, "APS"

    const-string v2, "createFromScanData"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    return-object v1
.end method

.method public final declared-synchronized a(Landroid/content/Context;)V
    .locals 3

    monitor-enter p0

    :try_start_0
    invoke-direct {p0, p1}, Ldef/arc;->c(Landroid/content/Context;)V

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Ldef/arc;->b(Z)V

    sput-boolean p1, Ldef/asj;->g:Z

    iget-object v0, p0, Ldef/arc;->e:Landroid/content/Context;

    invoke-direct {p0, v0}, Ldef/arc;->d(Landroid/content/Context;)V

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v0

    iput-wide v0, p0, Ldef/arc;->t:J

    iget-boolean v0, p0, Ldef/arc;->V:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Ldef/arc;->k()V

    iput-boolean p1, p0, Ldef/arc;->V:Z

    :cond_0
    iget-object v0, p0, Ldef/arc;->bDw:Ldef/arl;

    invoke-virtual {v0}, Ldef/arl;->a()V

    iget-object v0, p0, Ldef/arc;->bDw:Ldef/arl;

    invoke-virtual {v0}, Ldef/arl;->Wl()Landroid/telephony/CellLocation;

    invoke-static {}, Ldef/aro;->Ws()Ldef/aro;

    move-result-object v0

    iget-object v1, p0, Ldef/arc;->e:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ldef/aro;->a(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {}, Ldef/arr;->Wu()Ldef/arr;

    move-result-object v0

    iget-object v1, p0, Ldef/arc;->e:Landroid/content/Context;

    invoke-virtual {v0, v1}, Ldef/arr;->a(Landroid/content/Context;)V

    iget-object v0, p0, Ldef/arc;->e:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    const-string v1, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_1

    iput-boolean p1, p0, Ldef/arc;->bDJ:Z

    :cond_1
    const-string v1, "android.permission.BLUETOOTH_ADMIN"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "android.permission.BLUETOOTH"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_2

    iput-boolean p1, p0, Ldef/arc;->bDK:Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_0
    :cond_2
    :try_start_2
    invoke-static {}, Ldef/asf;->c()I

    move-result p1

    const/16 v0, 0x12

    if-lt p1, v0, :cond_3

    iget-boolean p1, p0, Ldef/arc;->bDK:Z

    if-eqz p1, :cond_3

    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p1

    iput-object p1, p0, Ldef/arc;->bDS:Landroid/bluetooth/BluetoothAdapter;
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_3
    monitor-exit p0

    return-void

    :catch_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final declared-synchronized a(Landroid/content/Context;Lorg/json/JSONObject;)V
    .locals 3

    monitor-enter p0

    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_0
    iget-boolean v2, p0, Ldef/arc;->bEn:Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v2, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    invoke-virtual {p0, p2}, Ldef/arc;->a(Lorg/json/JSONObject;)V

    invoke-direct {p0, p1}, Ldef/arc;->c(Landroid/content/Context;)V

    iget-object p1, p0, Ldef/arc;->aw:Ljava/lang/String;

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    iput-object p1, p0, Ldef/arc;->aw:Ljava/lang/String;

    iput-object p1, p0, Ldef/arc;->ax:Ljava/lang/String;

    iget-object p1, p0, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    if-eqz p1, :cond_1

    iget-object p1, p0, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    iget-object p2, p0, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->length()I

    move-result p2

    invoke-virtual {p1, v0, p2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    :cond_1
    iget-boolean p1, p0, Ldef/arc;->u:Z

    if-nez p1, :cond_2

    iget-object p1, p0, Ldef/arc;->bDw:Ldef/arl;

    iget-boolean p2, p0, Ldef/arc;->u:Z

    invoke-virtual {p1, p2, v1}, Ldef/arl;->a(ZZ)V

    :cond_2
    iget-object p1, p0, Ldef/arc;->bDB:Lorg/json/JSONObject;

    const-string p2, "isOnceLocationLatest"

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Ldef/arc;->bDR:Z

    iget-boolean p1, p0, Ldef/arc;->bDR:Z

    if-eqz p1, :cond_4

    iget-boolean p1, p0, Ldef/arc;->V:Z

    if-nez p1, :cond_3

    invoke-direct {p0}, Ldef/arc;->k()V

    iput-boolean v1, p0, Ldef/arc;->V:Z

    :cond_3
    invoke-direct {p0}, Ldef/arc;->l()V

    :cond_4
    invoke-direct {p0}, Ldef/arc;->m()V

    iget-object p1, p0, Ldef/arc;->i:Ljava/util/ArrayList;

    if-eqz p1, :cond_6

    iget-object p1, p0, Ldef/arc;->i:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide p1

    sput-wide p1, Ldef/arc;->x:J

    iget-object p1, p0, Ldef/arc;->bDv:Ldef/arm;

    invoke-virtual {p1}, Ldef/arm;->a()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_6

    iget-object p2, p0, Ldef/arc;->i:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object p2, p0, Ldef/arc;->c:Ljava/lang/Object;

    monitor-enter p2
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iget-object v2, p0, Ldef/arc;->bCd:Ljava/util/ArrayList;

    if-eqz v2, :cond_5

    iget-object v2, p0, Ldef/arc;->bCd:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, p0, Ldef/arc;->bCd:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_5
    monitor-exit p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p2

    throw p1

    :cond_6
    :goto_0
    invoke-direct {p0}, Ldef/arc;->o()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    :try_start_4
    const-string p2, "APS"

    const-string v2, "initFirstLocateParam"

    invoke-static {p1, p2, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    invoke-direct {p0, v0}, Ldef/arc;->cu(Z)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/arc;->aw:Ljava/lang/String;

    iget-object p1, p0, Ldef/arc;->aw:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_7

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Ldef/arc;->aw:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "&"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p2, p0, Ldef/arc;->T:Z

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, "&"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p2, p0, Ldef/arc;->S:Z

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/arc;->ax:Ljava/lang/String;

    iget-object p1, p0, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, v1}, Ldef/arc;->a(Ljava/lang/StringBuilder;Z)Ljava/lang/StringBuilder;

    move-result-object p1

    iput-object p1, p0, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    :cond_7
    iput-boolean v1, p0, Ldef/arc;->bEn:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    monitor-exit p0

    return-void

    :goto_2
    monitor-exit p0

    throw p1
.end method

.method public final declared-synchronized a(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)V
    .locals 7

    monitor-enter p0

    :try_start_0
    invoke-static {p1}, Ldef/asf;->e(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Ldef/aro;->Ws()Ldef/aro;

    move-result-object v1

    iget-object v2, p0, Ldef/arc;->ax:Ljava/lang/String;

    iget-object v3, p0, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    iget-object v5, p0, Ldef/arc;->e:Landroid/content/Context;

    const/4 v6, 0x1

    move-object v4, p1

    invoke-virtual/range {v1 .. v6}, Ldef/aro;->a(Ljava/lang/String;Ljava/lang/StringBuilder;Lcom/autonavi/aps/amapapi/model/AMapLocationServer;Landroid/content/Context;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final a(Lorg/json/JSONObject;)V
    .locals 5

    iput-object p1, p0, Ldef/arc;->bDB:Lorg/json/JSONObject;

    iget-object p1, p0, Ldef/arc;->bDB:Lorg/json/JSONObject;

    const-string v0, "collwifiscan"

    invoke-static {p1, v0}, Ldef/asf;->f(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    :try_start_0
    iget-object p1, p0, Ldef/arc;->bDB:Lorg/json/JSONObject;

    const-string v0, "collwifiscan"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 p1, 0x14

    sput p1, Ldef/asj;->f:I

    goto :goto_0

    :cond_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    div-int/lit16 p1, p1, 0x3e8

    sput p1, Ldef/asj;->f:I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "APS"

    const-string v1, "setExtra"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :try_start_1
    iget-object v0, p0, Ldef/arc;->bDB:Lorg/json/JSONObject;

    const-string v1, "reversegeo"

    invoke-static {v0, v1}, Ldef/asf;->f(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Ldef/arc;->bDB:Lorg/json/JSONObject;

    const-string v1, "reversegeo"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v0
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_1

    :cond_2
    const/4 v0, 0x1

    :goto_1
    :try_start_2
    iget-object v1, p0, Ldef/arc;->bDB:Lorg/json/JSONObject;

    const-string v2, "isOffset"

    invoke-static {v1, v2}, Ldef/asf;->f(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Ldef/arc;->bDB:Lorg/json/JSONObject;

    const-string v2, "isOffset"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v1
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_3

    goto :goto_2

    :cond_3
    const/4 v1, 0x1

    :goto_2
    :try_start_3
    iget-object v2, p0, Ldef/arc;->bDB:Lorg/json/JSONObject;

    const-string v3, "isLocationCacheEnable"

    invoke-static {v2, v3}, Ldef/asf;->f(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Ldef/arc;->bDB:Lorg/json/JSONObject;

    const-string v3, "isLocationCacheEnable"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    move p1, v2

    :cond_4
    iget-object v2, p0, Ldef/arc;->bDB:Lorg/json/JSONObject;

    const-string v3, "isWifiPassiveScan"

    invoke-static {v2, v3}, Ldef/asf;->f(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, p0, Ldef/arc;->bDB:Lorg/json/JSONObject;

    const-string v3, "isWifiPassiveScan"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    iput-boolean v2, p0, Ldef/arc;->bEf:Z

    :cond_5
    iget-object v2, p0, Ldef/arc;->bDB:Lorg/json/JSONObject;

    const-string v3, "isMock"

    invoke-static {v2, v3}, Ldef/asf;->f(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    iget-object v2, p0, Ldef/arc;->bDB:Lorg/json/JSONObject;

    const-string v3, "isMock"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    iput-boolean v2, p0, Ldef/arc;->ac:Z

    :cond_6
    iget-boolean v2, p0, Ldef/arc;->T:Z

    if-ne v1, v2, :cond_7

    iget-boolean v2, p0, Ldef/arc;->S:Z

    if-ne v0, v2, :cond_7

    iget-boolean v2, p0, Ldef/arc;->U:Z

    if-eq p1, v2, :cond_8

    :cond_7
    invoke-direct {p0}, Ldef/arc;->Wd()V

    :cond_8
    invoke-static {}, Ldef/asf;->c()I

    move-result v2

    const/16 v3, 0x12

    if-ge v2, v3, :cond_9

    invoke-static {}, Ldef/asf;->c()I

    move-result v2

    const/4 v3, 0x3

    if-le v2, v3, :cond_9

    iget-object v2, p0, Ldef/arc;->bDB:Lorg/json/JSONObject;

    const-string v3, "wifiactivescan"

    invoke-static {v2, v3}, Ldef/asf;->f(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v2
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_4

    if-eqz v2, :cond_9

    :try_start_4
    const-string v2, "1"

    iget-object v3, p0, Ldef/arc;->bDB:Lorg/json/JSONObject;

    const-string v4, "wifiactivescan"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    iput-boolean v2, p0, Ldef/arc;->bEe:Z
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_3

    :catch_1
    move-exception v2

    :try_start_5
    const-string v3, "APS"

    const-string v4, "updateWifi part1"

    invoke-static {v2, v3, v4}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_4

    goto :goto_3

    :catch_2
    const/4 v0, 0x1

    :catch_3
    const/4 v1, 0x1

    :catch_4
    :cond_9
    :goto_3
    iput-boolean v1, p0, Ldef/arc;->T:Z

    iput-boolean v0, p0, Ldef/arc;->S:Z

    iput-boolean p1, p0, Ldef/arc;->U:Z

    iget-object p1, p0, Ldef/arc;->e:Landroid/content/Context;

    invoke-static {p1}, Ldef/asf;->a(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Ldef/arc;->u:Z

    return-void
.end method

.method public final declared-synchronized a(ZLandroid/content/Context;)V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Ldef/arc;->R:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Ldef/arc;->bDQ:Ldef/ard;

    if-nez v0, :cond_0

    new-instance v0, Ldef/ard;

    invoke-virtual {p2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {v0, p2}, Ldef/ard;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldef/arc;->bDQ:Ldef/ard;

    iget-object p2, p0, Ldef/arc;->bDQ:Ldef/ard;

    iget-object v0, p0, Ldef/arc;->bEh:Ldef/ard$a;

    invoke-virtual {p2, v0}, Ldef/ard;->a(Ldef/ard$a;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    const/4 p2, 0x1

    :try_start_1
    iget-object v0, p0, Ldef/arc;->bDQ:Ldef/ard;

    if-eqz v0, :cond_2

    if-eqz p1, :cond_1

    iget-object p1, p0, Ldef/arc;->bDQ:Ldef/ard;

    invoke-virtual {p1}, Ldef/ard;->c()V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Ldef/arc;->bDQ:Ldef/ard;

    invoke-virtual {p1}, Ldef/ard;->b()Z

    :cond_2
    :goto_0
    iput-boolean p2, p0, Ldef/arc;->R:Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catch_0
    move-exception p1

    :try_start_2
    const-string v0, "APS"

    const-string v1, "bindService"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean p2, p0, Ldef/arc;->R:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_3
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final b()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Ldef/arc;->e:Landroid/content/Context;

    iget-object v1, p0, Ldef/arc;->bDB:Lorg/json/JSONObject;

    invoke-virtual {p0, v0, v1}, Ldef/arc;->a(Landroid/content/Context;Lorg/json/JSONObject;)V

    const/4 v0, 0x1

    invoke-direct {p0, v0, v0}, Ldef/arc;->p(ZZ)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/arc;->a(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "APS"

    const-string v2, "doFusionLocation"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final declared-synchronized b(Landroid/content/Context;)V
    .locals 2

    monitor-enter p0

    :try_start_0
    sget v0, Ldef/arc;->bEi:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Ldef/arc;->d()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    sput v0, Ldef/arc;->bEi:I

    invoke-static {p1}, Ldef/arz;->a(Landroid/content/Context;)Z

    invoke-static {}, Ldef/arz;->s()I

    move-result v0

    sput v0, Ldef/arc;->bEl:I

    sget v0, Ldef/arc;->bEl:I

    invoke-static {p1, v0}, Ldef/asf;->a(Landroid/content/Context;I)V

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v0

    sput-wide v0, Ldef/arc;->bEk:J

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v0

    sput-wide v0, Ldef/arc;->bEj:J
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    :try_start_1
    const-string v0, "APS"

    const-string v1, "initAuth"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :goto_0
    monitor-exit p0

    throw p1
.end method

.method public final declared-synchronized c()V
    .locals 5
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    sput-object v0, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->d:Ljava/lang/String;

    const/4 v1, 0x0

    iput-boolean v1, p0, Ldef/arc;->bEn:Z

    sput-boolean v1, Ldef/asj;->g:Z

    invoke-direct {p0}, Ldef/arc;->v()V

    iput-object v0, p0, Ldef/arc;->bDH:Ljava/lang/Object;

    iput-object v0, p0, Ldef/arc;->M:Ljava/lang/String;

    invoke-direct {p0}, Ldef/arc;->j()V

    iget-object v2, p0, Ldef/arc;->bDQ:Ldef/ard;

    if-eqz v2, :cond_0

    iget-object v2, p0, Ldef/arc;->bDQ:Ldef/ard;

    invoke-virtual {v2}, Ldef/ard;->a()V

    iput-object v0, p0, Ldef/arc;->bDQ:Ldef/ard;

    iput-boolean v1, p0, Ldef/arc;->R:Z

    const/4 v2, -0x1

    iput v2, p0, Ldef/arc;->b:I

    :cond_0
    invoke-direct {p0}, Ldef/arc;->Wa()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {}, Ldef/arq;->Wt()Ldef/arq;

    move-result-object v2

    iget-object v3, p0, Ldef/arc;->e:Landroid/content/Context;

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Ldef/arq;->a(Landroid/content/Context;I)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catch_0
    move-exception v2

    :try_start_2
    const-string v3, "APS"

    const-string v4, "destroy part"

    invoke-static {v2, v3, v4}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    invoke-static {}, Ldef/arf;->Wg()Ldef/arf;

    move-result-object v2

    invoke-virtual {v2}, Ldef/arf;->b()V

    invoke-static {}, Ldef/asf;->g()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    iget-object v2, p0, Ldef/arc;->e:Landroid/content/Context;

    if-eqz v2, :cond_1

    iget-object v2, p0, Ldef/arc;->bDz:Ldef/arc$c;

    if-eqz v2, :cond_1

    iget-object v2, p0, Ldef/arc;->e:Landroid/content/Context;

    iget-object v3, p0, Ldef/arc;->bDz:Ldef/arc$c;

    invoke-virtual {v2, v3}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :cond_1
    :goto_1
    :try_start_4
    iput-object v0, p0, Ldef/arc;->bDz:Ldef/arc$c;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catchall_0
    move-exception v1

    goto :goto_3

    :catch_1
    move-exception v2

    :try_start_5
    const-string v3, "APS"

    const-string v4, "destroy"

    invoke-static {v2, v3, v4}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_1

    :goto_2
    :try_start_6
    iput-boolean v1, p0, Ldef/arc;->V:Z

    iget-object v2, p0, Ldef/arc;->bDw:Ldef/arl;

    if-eqz v2, :cond_2

    iget-object v2, p0, Ldef/arc;->bDw:Ldef/arl;

    invoke-virtual {v2}, Ldef/arl;->i()V

    :cond_2
    invoke-static {}, Ldef/arr;->Wu()Ldef/arr;

    move-result-object v2

    invoke-virtual {v2}, Ldef/arr;->b()V

    const-string v2, "stopOff"

    invoke-direct {p0, v2}, Ldef/arc;->a(Ljava/lang/String;)V

    const-string v2, "destroy"

    invoke-direct {p0, v2}, Ldef/arc;->a(Ljava/lang/String;)V

    iput-boolean v1, p0, Ldef/arc;->bDW:Z

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Ldef/arc;->bDL:J

    invoke-direct {p0}, Ldef/arc;->p()V

    iget-object v1, p0, Ldef/arc;->i:Ljava/util/ArrayList;

    if-eqz v1, :cond_3

    iget-object v1, p0, Ldef/arc;->i:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    :cond_3
    iput-object v0, p0, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iput-object v0, p0, Ldef/arc;->e:Landroid/content/Context;

    iget-object v1, p0, Ldef/arc;->bEc:Ljava/util/TreeMap;

    if-eqz v1, :cond_4

    iget-object v1, p0, Ldef/arc;->bEc:Ljava/util/TreeMap;

    invoke-virtual {v1}, Ljava/util/TreeMap;->clear()V

    iput-object v0, p0, Ldef/arc;->bEc:Ljava/util/TreeMap;

    :cond_4
    iput-object v0, p0, Ldef/arc;->bDH:Ljava/lang/Object;

    iput-object v0, p0, Ldef/arc;->bDI:Ljava/lang/Object;

    iput-object v0, p0, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    iput-object v0, p0, Ldef/arc;->bEa:Ljava/lang/StringBuilder;

    iput-object v0, p0, Ldef/arc;->bEb:Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ldef/arc;->i()V

    iput-object v0, p0, Ldef/arc;->bDS:Landroid/bluetooth/BluetoothAdapter;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    monitor-exit p0

    return-void

    :goto_3
    :try_start_7
    iput-object v0, p0, Ldef/arc;->bDz:Ldef/arc$c;

    throw v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final declared-synchronized cv(Z)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    .locals 10

    monitor-enter p0

    :try_start_0
    invoke-direct {p0, p1}, Ldef/arc;->b(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x0

    :try_start_1
    iget-boolean v1, p0, Ldef/arc;->u:Z

    if-nez v1, :cond_0

    iget-object v1, p0, Ldef/arc;->bDw:Ldef/arl;

    invoke-virtual {v1}, Ldef/arl;->Wk()Ldef/ark;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    :try_start_2
    const-string v2, "APS"

    const-string v3, "doFirstNetLocate"

    invoke-static {v1, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    move-object v1, v0

    :goto_0
    iget-object v2, p0, Ldef/arc;->aw:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance p1, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    const-string v0, ""

    invoke-direct {p1, v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;-><init>(Ljava/lang/String;)V

    iget v0, p0, Ldef/arc;->bDY:I

    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->setErrorCode(I)V

    iget-object v0, p0, Ldef/arc;->bDP:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->aj(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto/16 :goto_2

    :cond_1
    const/4 v2, 0x0

    :try_start_3
    invoke-direct {p0, v2, p1}, Ldef/arc;->p(ZZ)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object p1
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :catch_1
    move-object p1, v0

    :goto_1
    :try_start_4
    invoke-static {p1}, Ldef/asf;->e(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Z

    move-result v0

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    const-string v0, "new"

    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->d(Ljava/lang/String;)V

    iget-object v0, p0, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/arc;->M:Ljava/lang/String;

    iput-object v1, p0, Ldef/arc;->bDN:Ldef/ark;

    iput-object p1, p0, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-virtual {p1, v3}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->I(I)Lorg/json/JSONObject;

    move-result-object v0

    invoke-direct {p0, v0}, Ldef/arc;->b(Lorg/json/JSONObject;)V

    invoke-direct {p0}, Ldef/arc;->j()V

    goto :goto_2

    :cond_2
    iget-object v0, p0, Ldef/arc;->bEm:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ldef/arc;->e:Landroid/content/Context;

    invoke-direct {p0, v1}, Ldef/arc;->d(Landroid/content/Context;)V

    iget-object v5, p0, Ldef/arc;->aw:Ljava/lang/String;

    iget-object v7, p0, Ldef/arc;->bDB:Lorg/json/JSONObject;

    iget-object v8, p0, Ldef/arc;->e:Landroid/content/Context;

    invoke-direct {p0, v2}, Ldef/arc;->cu(Z)Ljava/lang/String;

    move-result-object v9

    move-object v4, p0

    move-object v6, v0

    invoke-direct/range {v4 .. v9}, Ldef/arc;->a(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Landroid/content/Context;Ljava/lang/String;)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object v1

    invoke-static {v1}, Ldef/asf;->e(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Z

    move-result v2

    if-eqz v2, :cond_3

    iput-object v0, p0, Ldef/arc;->M:Ljava/lang/String;

    const-string v0, "file"

    invoke-virtual {v1, v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->d(Ljava/lang/String;)V

    const/16 v0, 0x8

    invoke-virtual {v1, v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->F(I)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u79bb\u7ebf\u5b9a\u4f4d\u7ed3\u679c\uff0c\u5728\u7ebf\u5b9a\u4f4d\u5931\u8d25\u539f\u56e0:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->fU()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->aj(Ljava/lang/String;)V

    iput-object v1, p0, Ldef/arc;->bDC:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-virtual {v1, v3}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->I(I)Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {p0, p1}, Ldef/arc;->b(Lorg/json/JSONObject;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-object p1, v1

    :goto_2
    monitor-exit p0

    return-object p1

    :cond_3
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final d()Z
    .locals 7

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Ldef/arc;->e:Landroid/content/Context;

    if-nez v1, :cond_0

    return v0

    :cond_0
    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v1

    sget-wide v3, Ldef/arc;->bEj:J

    const/4 v5, 0x0

    sub-long/2addr v1, v3

    invoke-static {}, Ldef/arz;->WC()I

    move-result v3

    int-to-long v3, v3

    const/4 v5, 0x1

    cmp-long v6, v1, v3

    if-ltz v6, :cond_1

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v1

    sput-wide v1, Ldef/arc;->bEj:J

    iget-object v1, p0, Ldef/arc;->e:Landroid/content/Context;

    invoke-static {v1}, Ldef/asf;->bY(Landroid/content/Context;)I

    move-result v1

    sget v2, Ldef/arc;->bEl:I

    if-le v1, v2, :cond_1

    return v5

    :cond_1
    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v1

    sget-wide v3, Ldef/arc;->bEk:J

    const/4 v6, 0x0

    sub-long/2addr v1, v3

    invoke-static {}, Ldef/arz;->WD()I

    move-result v3
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    int-to-long v3, v3

    cmp-long v6, v1, v3

    if-ltz v6, :cond_2

    return v5

    :catch_0
    move-exception v1

    const-string v2, "APS"

    const-string v3, "isConfigNeedUpdate"

    invoke-static {v1, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return v0
.end method

.method public final f(DD)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    .locals 5

    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "output=json&radius=1000&extensions=all&location="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ldef/arc;->bDO:Ldef/arv;

    const-string v2, "UTF-8"

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    iget-object v2, p0, Ldef/arc;->e:Landroid/content/Context;

    const-string v3, "http://restapi.amap.com/v3/geocode/regeo"

    const/4 v4, 0x1

    invoke-virtual {v1, v0, v2, v3, v4}, Ldef/arv;->a([BLandroid/content/Context;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ldef/arx;

    invoke-direct {v1}, Ldef/arx;-><init>()V

    const-string v2, "\"status\":\"1\""

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1, v0}, Ldef/arx;->ei(Ljava/lang/String;)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->setLatitude(D)V

    invoke-virtual {v0, p3, p4}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->setLongitude(D)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final f()V
    .locals 9

    invoke-static {}, Ldef/arz;->t()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    iget-object v0, p0, Ldef/arc;->e:Landroid/content/Context;

    :try_start_0
    iget-object v3, p0, Ldef/arc;->bDH:Ljava/lang/Object;

    if-nez v3, :cond_2

    iget-boolean v3, p0, Ldef/arc;->ad:Z

    if-nez v3, :cond_2

    const-string v3, "Collection"

    const-string v4, "1.0.0"

    invoke-static {v3, v4}, Ldef/asj;->P(Ljava/lang/String;Ljava/lang/String;)Ldef/ast;

    move-result-object v4

    invoke-static {v0, v4}, Ldef/asc;->b(Landroid/content/Context;Ldef/ast;)Z

    move-result v3

    iput-boolean v3, p0, Ldef/arc;->ad:Z

    iget-boolean v3, p0, Ldef/arc;->ad:Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v3, :cond_1

    :try_start_1
    iget-object v5, p0, Ldef/arc;->X:Ljava/lang/String;

    const/4 v6, 0x0

    new-array v7, v2, [Ljava/lang/Class;

    const-class v3, Landroid/content/Context;

    aput-object v3, v7, v1

    new-array v8, v2, [Ljava/lang/Object;

    aput-object v0, v8, v1

    move-object v3, v0

    invoke-static/range {v3 .. v8}, Ldef/aqb;->a(Landroid/content/Context;Ldef/ast;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, p0, Ldef/arc;->bDH:Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :try_start_2
    iget-object v3, p0, Ldef/arc;->bDH:Ljava/lang/Object;

    if-nez v3, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    const/4 v3, 0x1

    :goto_0
    const-string v4, "Collertor"

    invoke-static {v0, v4, v3}, Ldef/asc;->a(Landroid/content/Context;Ljava/lang/String;I)V

    goto :goto_1

    :cond_1
    iput-boolean v2, p0, Ldef/arc;->ad:Z
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    const-string v3, "APS"

    const-string v4, "initCollection"

    invoke-static {v0, v3, v4}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_1
    iget-boolean v0, p0, Ldef/arc;->d:Z

    if-eqz v0, :cond_7

    invoke-static {}, Ldef/arz;->t()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-direct {p0}, Ldef/arc;->s()Z

    move-result v0

    if-nez v0, :cond_7

    invoke-direct {p0}, Ldef/arc;->VY()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-static {}, Ldef/arz;->t()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-direct {p0}, Ldef/arc;->v()V

    return-void

    :cond_3
    iget-object v0, p0, Ldef/arc;->bDB:Lorg/json/JSONObject;

    const-string v3, "coll"

    invoke-static {v0, v3}, Ldef/asf;->f(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    :try_start_3
    iget-object v0, p0, Ldef/arc;->bDB:Lorg/json/JSONObject;

    const-string v3, "coll"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "0"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2

    xor-int/2addr v0, v2

    goto :goto_2

    :catch_2
    move-exception v0

    const-string v3, "APS"

    const-string v4, "start3rdCM"

    invoke-static {v0, v3, v4}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    const/4 v0, 0x1

    :goto_2
    if-nez v0, :cond_5

    invoke-direct {p0}, Ldef/arc;->v()V

    return-void

    :cond_5
    invoke-direct {p0}, Ldef/arc;->s()Z

    move-result v0

    if-nez v0, :cond_7

    :try_start_4
    invoke-direct {p0}, Ldef/arc;->VZ()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_4

    :try_start_5
    iget-object v0, p0, Ldef/arc;->bDH:Ljava/lang/Object;

    const-string v3, "start"

    new-array v4, v1, [Ljava/lang/Object;

    invoke-static {v0, v3, v4}, Ldef/aqh;->f(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_3

    const/4 v1, 0x1

    :catch_3
    :try_start_6
    iget-object v0, p0, Ldef/arc;->e:Landroid/content/Context;

    if-nez v0, :cond_6

    return-void

    :cond_6
    iput-boolean v2, p0, Ldef/arc;->bDX:Z

    iget-object v0, p0, Ldef/arc;->e:Landroid/content/Context;

    const-string v2, "Collertor"

    invoke-static {v0, v2, v1}, Ldef/asc;->c(Landroid/content/Context;Ljava/lang/String;I)V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_4

    return-void

    :catch_4
    move-exception v0

    const-string v1, "APS"

    const-string v2, "start3rdCM"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    return-void
.end method

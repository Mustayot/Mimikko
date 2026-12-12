.class public Lcom/mimikko/servant/receivers/NetworkReceiver;
.super Landroid/content/BroadcastReceiver;
.source "NetworkReceiver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/servant/receivers/NetworkReceiver$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;

.field public static final dim:I = -0x1

.field public static final din:I = 0x0

.field public static final dio:I = 0x1

.field private static final dip:Ljava/lang/String; = "home_wifi_last_time"

.field private static final diq:I = 0x1


# instance fields
.field private cjt:Ldef/yw;

.field dil:Lcom/mimikko/servant/utils/f;

.field private final dir:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private dis:I

.field private dit:Ljava/lang/String;

.field private diu:I

.field private div:Ljava/lang/String;

.field private diw:Ljava/lang/Runnable;

.field private dix:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private handler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    const-class v0, Lcom/mimikko/servant/receivers/NetworkReceiver;

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/receivers/NetworkReceiver;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 53
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    const/4 v0, -0x1

    .line 44
    iput v0, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->dis:I

    const-string v0, ""

    .line 45
    iput-object v0, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->dit:Ljava/lang/String;

    const-string v0, ""

    .line 47
    iput-object v0, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->div:Ljava/lang/String;

    .line 49
    new-instance v0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/receivers/NetworkReceiver$a;-><init>(Lcom/mimikko/servant/receivers/NetworkReceiver;)V

    iput-object v0, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->diw:Ljava/lang/Runnable;

    .line 54
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->handler:Landroid/os/Handler;

    .line 55
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->dir:Ljava/lang/ref/WeakReference;

    .line 56
    invoke-static {}, Lcom/mimikko/servant/utils/f;->ayX()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->dil:Lcom/mimikko/servant/utils/f;

    .line 57
    invoke-static {p1}, Ldef/bjo;->gH(Landroid/content/Context;)Ldef/yw;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->cjt:Ldef/yw;

    .line 58
    iget-object p1, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->cjt:Ldef/yw;

    const-string v0, "home_wifi_last_time"

    const-wide/16 v1, 0x0

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ldef/yw;->b(Ljava/lang/String;Ljava/lang/Long;)Ldef/yt;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->dix:Ldef/yt;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/servant/receivers/NetworkReceiver;I)I
    .locals 0

    .line 31
    iput p1, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->dis:I

    return p1
.end method

.method static synthetic a(Lcom/mimikko/servant/receivers/NetworkReceiver;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->dir:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/servant/receivers/NetworkReceiver;Ljava/lang/String;)Z
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lcom/mimikko/servant/receivers/NetworkReceiver;->jG(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic auB()Ljava/lang/String;
    .locals 1

    .line 31
    sget-object v0, Lcom/mimikko/servant/receivers/NetworkReceiver;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic b(Lcom/mimikko/servant/receivers/NetworkReceiver;)I
    .locals 0

    .line 31
    iget p0, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->dis:I

    return p0
.end method

.method static synthetic b(Lcom/mimikko/servant/receivers/NetworkReceiver;Ljava/lang/String;)Z
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lcom/mimikko/servant/receivers/NetworkReceiver;->jH(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic c(Lcom/mimikko/servant/receivers/NetworkReceiver;)I
    .locals 0

    .line 31
    iget p0, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->diu:I

    return p0
.end method

.method static synthetic c(Lcom/mimikko/servant/receivers/NetworkReceiver;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->dit:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic d(Lcom/mimikko/servant/receivers/NetworkReceiver;)Ljava/lang/String;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->div:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/servant/receivers/NetworkReceiver;)Ljava/lang/String;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->dit:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic f(Lcom/mimikko/servant/receivers/NetworkReceiver;)Ldef/yt;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->dix:Ldef/yt;

    return-object p0
.end method

.method private gZ(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 128
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "wifi"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    if-eqz p1, :cond_0

    .line 129
    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    const-string v0, "^\"(.*?)\"$"

    const-string v1, "$1"

    .line 131
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_1
    return-object p1
.end method

.method private getFilter()Landroid/content/IntentFilter;
    .locals 2

    .line 90
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    .line 91
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    return-object v0
.end method

.method private ha(Landroid/content/Context;)I
    .locals 2

    const-string v0, "connectivity"

    .line 137
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    const/4 v0, -0x1

    if-nez p1, :cond_0

    return v0

    .line 141
    :cond_0
    invoke-virtual {p1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 142
    invoke-virtual {p1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 143
    invoke-virtual {p1}, Landroid/net/NetworkInfo;->getTypeName()Ljava/lang/String;

    move-result-object p1

    const-string v1, "WIFI"

    .line 144
    invoke-virtual {p1, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p1, 0x0

    return p1

    :cond_1
    const-string v1, "MOBILE"

    .line 146
    invoke-virtual {p1, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x1

    return p1

    :cond_2
    return v0
.end method

.method private jG(Ljava/lang/String;)Z
    .locals 5

    .line 112
    iget-object v0, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->dix:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 113
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    goto :goto_0

    :cond_0
    const-wide/16 v3, 0x0

    :goto_0
    const/4 v0, 0x0

    sub-long/2addr v1, v3

    .line 114
    sget-object v0, Ljava/util/concurrent/TimeUnit;->HOURS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x1

    invoke-virtual {v0, v3, v4}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v3

    cmp-long v0, v1, v3

    if-ltz v0, :cond_1

    invoke-direct {p0, p1}, Lcom/mimikko/servant/receivers/NetworkReceiver;->jH(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    return p1
.end method

.method private jH(Ljava/lang/String;)Z
    .locals 3

    .line 120
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->cjt:Ldef/yw;

    const-string v1, "home_wifi_ssid"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ldef/yw;->B(Ljava/lang/String;Ljava/lang/String;)Ldef/yt;

    move-result-object v0

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 122
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    .line 124
    :goto_0
    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 98
    iget-object p2, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->dil:Lcom/mimikko/servant/utils/f;

    invoke-virtual {p2}, Lcom/mimikko/servant/utils/f;->ayZ()Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    .line 103
    :cond_0
    invoke-direct {p0, p1}, Lcom/mimikko/servant/receivers/NetworkReceiver;->ha(Landroid/content/Context;)I

    move-result p2

    iput p2, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->diu:I

    .line 104
    iget p2, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->diu:I

    if-nez p2, :cond_1

    .line 105
    invoke-direct {p0, p1}, Lcom/mimikko/servant/receivers/NetworkReceiver;->gZ(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->div:Ljava/lang/String;

    .line 107
    :cond_1
    iget-object p1, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->handler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->diw:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 108
    iget-object p1, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->handler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->diw:Ljava/lang/Runnable;

    const-wide/16 v0, 0x1f4

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public register(Landroid/content/Context;)V
    .locals 2

    .line 63
    :try_start_0
    invoke-direct {p0}, Lcom/mimikko/servant/receivers/NetworkReceiver;->getFilter()Landroid/content/IntentFilter;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const-string v0, "connectivity"

    .line 65
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    if-eqz v0, :cond_1

    .line 67
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 68
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 70
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    .line 72
    iput v0, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->dis:I

    .line 73
    invoke-direct {p0, p1}, Lcom/mimikko/servant/receivers/NetworkReceiver;->gZ(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->dit:Ljava/lang/String;

    goto :goto_0

    :cond_0
    if-nez v0, :cond_1

    .line 75
    iput v1, p0, Lcom/mimikko/servant/receivers/NetworkReceiver;->dis:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 80
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 81
    sget-object v0, Lcom/mimikko/servant/receivers/NetworkReceiver;->TAG:Ljava/lang/String;

    const-string v1, "register"

    invoke-static {v0, v1, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public unregister(Landroid/content/Context;)V
    .locals 0

    .line 86
    invoke-virtual {p1, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

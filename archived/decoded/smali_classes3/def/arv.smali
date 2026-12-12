.class public final Ldef/arv;
.super Ljava/lang/Object;
.source "LocNetManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/arv$a;
    }
.end annotation


# static fields
.field private static bEY:Ldef/arv;


# instance fields
.field volatile a:I

.field private bEZ:Ldef/aqq;

.field private bFa:Ljava/util/concurrent/ExecutorService;

.field private d:Ljava/lang/Object;

.field private e:Ljava/lang/String;

.field private f:Z

.field private g:Landroid/content/Context;

.field private h:Ljava/lang/String;

.field private i:I

.field private k:I

.field private l:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ldef/arv;->bEZ:Ldef/aqq;

    iput-object v0, p0, Ldef/arv;->d:Ljava/lang/Object;

    const-string v1, "apilocatesrc.amap.com"

    iput-object v1, p0, Ldef/arv;->e:Ljava/lang/String;

    const/4 v1, 0x0

    iput-boolean v1, p0, Ldef/arv;->f:Z

    iput-object v0, p0, Ldef/arv;->g:Landroid/content/Context;

    iput v1, p0, Ldef/arv;->a:I

    const-string v2, "com.autonavi.httpdns.HttpDnsManager"

    iput-object v2, p0, Ldef/arv;->h:Ljava/lang/String;

    iput v1, p0, Ldef/arv;->i:I

    iput-object v0, p0, Ldef/arv;->bFa:Ljava/util/concurrent/ExecutorService;

    sget v0, Ldef/asj;->c:I

    iput v0, p0, Ldef/arv;->k:I

    iput-boolean v1, p0, Ldef/arv;->l:Z

    iput-object p1, p0, Ldef/arv;->g:Landroid/content/Context;

    :try_start_0
    iget-object v0, p0, Ldef/arv;->d:Ljava/lang/Object;

    if-nez v0, :cond_2

    iget-boolean v0, p0, Ldef/arv;->l:Z

    if-nez v0, :cond_2

    const-string v0, "HttpDNS"

    const-string v2, "1.0.0"

    invoke-static {v0, v2}, Ldef/asj;->P(Ljava/lang/String;Ljava/lang/String;)Ldef/ast;

    move-result-object v4

    invoke-static {p1, v4}, Ldef/asc;->b(Landroid/content/Context;Ldef/ast;)Z

    move-result v0

    iput-boolean v0, p0, Ldef/arv;->l:Z

    iget-boolean v0, p0, Ldef/arv;->l:Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    :try_start_1
    iget-object v5, p0, Ldef/arv;->h:Ljava/lang/String;

    const/4 v6, 0x0

    new-array v7, v2, [Ljava/lang/Class;

    const-class v0, Landroid/content/Context;

    aput-object v0, v7, v1

    new-array v8, v2, [Ljava/lang/Object;

    aput-object p1, v8, v1

    move-object v3, p1

    invoke-static/range {v3 .. v8}, Ldef/aqb;->a(Landroid/content/Context;Ldef/ast;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Ldef/arv;->d:Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :try_start_2
    iget-object v0, p0, Ldef/arv;->d:Ljava/lang/Object;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    :goto_0
    const-string v0, "HttpDns"

    invoke-static {p1, v0, v1}, Ldef/asc;->a(Landroid/content/Context;Ljava/lang/String;I)V

    goto :goto_1

    :cond_1
    iput-boolean v2, p0, Ldef/arv;->l:Z
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    const-string v0, "APS"

    const-string v1, "initHttpDns"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_1
    invoke-static {}, Ldef/aqq;->VQ()Ldef/aqq;

    move-result-object p1

    iput-object p1, p0, Ldef/arv;->bEZ:Ldef/aqq;

    return-void
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    invoke-direct {p0, p1}, Ldef/arv;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Ldef/arv;->d:Ljava/lang/Object;

    const-string v2, "getIpByHostAsync"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p2, v3, v0

    invoke-static {v1, v2, v3}, Ldef/aqh;->f(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-object p2

    :catch_0
    const-string p2, "HttpDns"

    invoke-static {p1, p2, v0}, Ldef/asc;->c(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private static b(Landroid/content/Context;)Z
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, -0x1

    const/4 v3, 0x0

    :try_start_0
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0xe

    if-lt v4, v5, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    if-eqz v4, :cond_2

    const-string p0, "http.proxyHost"

    invoke-static {p0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_2

    :try_start_1
    const-string v3, "http.proxyPort"

    invoke-static {v3}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    const-string v3, "-1"

    :goto_1
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    :catch_0
    move-exception v3

    goto :goto_2

    :cond_2
    :try_start_2
    invoke-static {p0}, Landroid/net/Proxy;->getHost(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    :try_start_3
    invoke-static {p0}, Landroid/net/Proxy;->getPort(Landroid/content/Context;)I

    move-result p0
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1

    move v3, p0

    move-object p0, v4

    goto :goto_3

    :catch_1
    move-exception v3

    move-object p0, v4

    goto :goto_2

    :catch_2
    move-exception p0

    move-object v6, v3

    move-object v3, p0

    move-object p0, v6

    :goto_2
    invoke-virtual {v3}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v3, -0x1

    :goto_3
    if-eqz p0, :cond_3

    if-eq v3, v2, :cond_3

    return v1

    :cond_3
    return v0
.end method

.method public static bT(Landroid/content/Context;)Ldef/arv;
    .locals 1

    sget-object v0, Ldef/arv;->bEY:Ldef/arv;

    if-nez v0, :cond_0

    new-instance v0, Ldef/arv;

    invoke-direct {v0, p0}, Ldef/arv;-><init>(Landroid/content/Context;)V

    sput-object v0, Ldef/arv;->bEY:Ldef/arv;

    :cond_0
    sget-object p0, Ldef/arv;->bEY:Ldef/arv;

    return-object p0
.end method

.method private c(Landroid/content/Context;)Z
    .locals 1

    iget-object v0, p0, Ldef/arv;->d:Ljava/lang/Object;

    if-eqz v0, :cond_0

    invoke-static {p1}, Ldef/arv;->b(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public final a()I
    .locals 1

    iget v0, p0, Ldef/arv;->i:I

    return v0
.end method

.method public final a(Landroid/content/Context;Lorg/json/JSONObject;[BLjava/lang/String;Z)Ldef/aqw;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const-string v0, "httptimeout"

    invoke-static {p2, v0}, Ldef/asf;->f(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    :try_start_0
    const-string v0, "httptimeout"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Ldef/arv;->k:I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "LocNetManager"

    const-string v2, "req"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    invoke-static {p1}, Ldef/asf;->bX(Landroid/content/Context;)Landroid/net/NetworkInfo;

    move-result-object v0

    invoke-static {v0}, Ldef/asf;->b(Landroid/net/NetworkInfo;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    const/4 p1, 0x0

    return-object p1

    :cond_1
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v1, Ldef/arw;

    const-string v2, "loc"

    invoke-static {v2}, Ldef/asj;->ej(Ljava/lang/String;)Ldef/ast;

    move-result-object v2

    invoke-direct {v1, p1, v2}, Ldef/arw;-><init>(Landroid/content/Context;Ldef/ast;)V

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const-string v2, "Content-Type"

    const-string v3, "application/octet-stream"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "Accept-Encoding"

    const-string v3, "gzip"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "gzipped"

    const-string v3, "1"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "Connection"

    const-string v3, "Keep-Alive"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "User-Agent"

    const-string v3, "AMAP_Location_SDK_Android 3.2.0"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "KEY"

    invoke-static {p1}, Ldef/asr;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "enginever"

    const-string v3, "4.7"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Ldef/ass$b;->a()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "key="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ldef/asr;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v2, v3}, Ldef/ass$b;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "ts"

    invoke-interface {v0, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "scode"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "loc"

    if-nez p5, :cond_2

    const-string v2, "locf"

    :cond_2
    const-string v3, "encr"

    const-string v4, "1"

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-boolean p5, v1, Ldef/arw;->i:Z

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v4, "platform=Android&sdkversion=%s&product=%s&loc_channel=%s"

    const/4 v5, 0x3

    new-array v6, v5, [Ljava/lang/Object;

    const-string v7, "3.2.0"

    const/4 v8, 0x0

    aput-object v7, v6, v8

    const/4 v7, 0x1

    aput-object v2, v6, v7

    const/4 v2, 0x2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v6, v2

    invoke-static {v3, v4, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Ldef/arw;->j:Ljava/lang/String;

    iput-object v0, v1, Ldef/arw;->f:Ljava/util/Map;

    iput-object p4, v1, Ldef/arw;->g:Ljava/lang/String;

    invoke-static {p3}, Ldef/asf;->a([B)[B

    move-result-object p3

    iput-object p3, v1, Ldef/arw;->h:[B

    invoke-static {p1}, Ldef/ass$b;->a(Landroid/content/Context;)Ljava/net/Proxy;

    move-result-object p3

    invoke-virtual {v1, p3}, Ldef/arw;->b(Ljava/net/Proxy;)V

    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    const-string p4, "output"

    const-string v0, "bin"

    invoke-interface {p3, p4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p4, "policy"

    const-string v0, "3103"

    invoke-interface {p3, p4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p3, v1, Ldef/arw;->k:Ljava/util/Map;

    iget p3, p0, Ldef/arv;->k:I

    invoke-virtual {v1, p3}, Ldef/arw;->a(I)V

    iget p3, p0, Ldef/arv;->k:I

    invoke-virtual {v1, p3}, Ldef/arw;->b(I)V

    iput-boolean v8, p0, Ldef/arv;->f:Z

    const-string p3, "locationProtocol"

    invoke-virtual {p2, p3, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p2

    const-wide/16 p3, 0x0

    if-eqz p2, :cond_3

    invoke-virtual {v1}, Ldef/arw;->b()Ljava/lang/String;

    move-result-object p5

    const-string v0, "http"

    const-string v2, "https"

    invoke-virtual {p5, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p5

    iput-object p5, v1, Ldef/arw;->g:Ljava/lang/String;

    goto/16 :goto_3

    :cond_3
    const-string v0, "pref"

    const-string v2, "dns_faile_count_total"

    invoke-static {p1, v0, v2, p3, p4}, Ldef/arz$a;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v2

    const-wide/16 v4, 0x2

    cmp-long v0, v2, v4

    if-ltz v0, :cond_4

    const/4 v0, 0x0

    goto :goto_1

    :cond_4
    const/4 v0, 0x1

    :goto_1
    if-eqz v0, :cond_6

    invoke-direct {p0, p1}, Ldef/arv;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "http://abroad.apilocate.amap.com/mobile/binary"

    invoke-virtual {v1}, Ldef/arw;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, p0, Ldef/arv;->e:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Ldef/arv;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez p5, :cond_5

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p5

    if-eqz p5, :cond_5

    const-string p5, "ip"

    const-string v0, "last_ip"

    const-string v2, ""

    invoke-static {p1, p5, v0, v2}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_5
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p5

    if-nez p5, :cond_6

    iput-boolean v7, p0, Ldef/arv;->f:Z

    const-string p5, "ip"

    const-string v2, "last_ip"

    :try_start_1
    invoke-virtual {p1, p5, v8}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p5

    invoke-interface {p5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p5

    invoke-interface {p5, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-static {p5}, Ldef/arz$a;->a(Landroid/content/SharedPreferences$Editor;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception p5

    const-string v2, "SPUtil"

    const-string v3, "setPrefsInt"

    invoke-static {p5, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_2
    invoke-static {}, Ldef/asj;->b()Ljava/lang/String;

    move-result-object p5

    const-string v2, "apilocatesrc.amap.com"

    invoke-virtual {p5, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p5

    iput-object p5, v1, Ldef/arw;->g:Ljava/lang/String;

    invoke-virtual {v1}, Ldef/arw;->a()Ljava/util/Map;

    move-result-object p5

    const-string v0, "host"

    const-string v2, "apilocatesrc.amap.com"

    invoke-interface {p5, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    :goto_3
    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v2

    :try_start_2
    iget-object p5, p0, Ldef/arv;->bEZ:Ldef/aqq;

    invoke-virtual {p5, v1, p2}, Ldef/aqq;->a(Ldef/aqv;Z)Ldef/aqw;

    move-result-object p2
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v0

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/Long;->intValue()I

    move-result p5

    iput p5, p0, Ldef/arv;->i:I

    iget-boolean p5, p0, Ldef/arv;->f:Z

    if-eqz p5, :cond_7

    const-string p5, "pref"

    const-string v0, "dns_faile_count_total"

    invoke-static {p1, p5, v0, p3, p4}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V

    :cond_7
    return-object p2

    :catch_2
    move-exception p1

    iget-boolean p2, p0, Ldef/arv;->f:Z

    if-eqz p2, :cond_a

    :try_start_3
    iget p2, p0, Ldef/arv;->a:I

    const/4 p3, 0x5

    if-gt p2, p3, :cond_a

    iget-object p2, p0, Ldef/arv;->bFa:Ljava/util/concurrent/ExecutorService;

    if-eqz p2, :cond_8

    iget-object p2, p0, Ldef/arv;->bFa:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p2}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result p2

    if-eqz p2, :cond_9

    :cond_8
    invoke-static {}, Ldef/aph;->VI()Ljava/util/concurrent/ExecutorService;

    move-result-object p2

    iput-object p2, p0, Ldef/arv;->bFa:Ljava/util/concurrent/ExecutorService;

    :cond_9
    iget-object p2, p0, Ldef/arv;->bFa:Ljava/util/concurrent/ExecutorService;

    new-instance p3, Ldef/arv$a;

    invoke-direct {p3, p0, v1}, Ldef/arv$a;-><init>(Ldef/arv;Ldef/arw;)V

    invoke-interface {p2, p3}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :cond_a
    throw p1
.end method

.method public final a([BLandroid/content/Context;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 11

    invoke-static {p2}, Ldef/asf;->bX(Landroid/content/Context;)Landroid/net/NetworkInfo;

    move-result-object v0

    invoke-static {v0}, Ldef/asf;->b(Landroid/net/NetworkInfo;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    return-object v1

    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v2, Ldef/arw;

    const-string v3, "loc"

    invoke-static {v3}, Ldef/asj;->ej(Ljava/lang/String;)Ldef/ast;

    move-result-object v3

    invoke-direct {v2, p2, v3}, Ldef/arw;-><init>(Landroid/content/Context;Ldef/ast;)V

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const-string v3, "Content-Type"

    const-string v4, "application/x-www-form-urlencoded"

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "Connection"

    const-string v4, "Keep-Alive"

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p4, :cond_1

    const-string v3, "User-Agent"

    const-string v4, "AMAP_Location_SDK_Android 3.2.0"

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    const-string v4, "custom"

    const-string v5, "26260A1F00020002"

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "key"

    invoke-static {p2}, Ldef/asr;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Ldef/ass$b;->a()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3}, Ldef/asy;->s(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v5

    invoke-static {p2, v4, v5}, Ldef/ass$b;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "ts"

    invoke-interface {v3, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "scode"

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2, p1}, Ldef/arw;->b([B)V

    const/4 v4, 0x1

    iput-boolean v4, v2, Ldef/arw;->i:Z

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v6, "platform=Android&sdkversion=%s&product=%s&loc_channel=%s"

    const/4 v7, 0x3

    new-array v8, v7, [Ljava/lang/Object;

    const/4 v9, 0x0

    const-string v10, "3.2.0"

    aput-object v10, v8, v9

    const-string v9, "loc"

    aput-object v9, v8, v4

    const/4 v4, 0x2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v8, v4

    invoke-static {v5, v6, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Ldef/arw;->j:Ljava/lang/String;

    iput-object v3, v2, Ldef/arw;->k:Ljava/util/Map;

    :cond_1
    iput-object v0, v2, Ldef/arw;->f:Ljava/util/Map;

    iput-object p3, v2, Ldef/arw;->g:Ljava/lang/String;

    if-nez p4, :cond_2

    iput-object p1, v2, Ldef/arw;->h:[B

    :cond_2
    invoke-static {p2}, Ldef/ass$b;->a(Landroid/content/Context;)Ljava/net/Proxy;

    move-result-object p1

    invoke-virtual {v2, p1}, Ldef/arw;->b(Ljava/net/Proxy;)V

    sget p1, Ldef/asj;->c:I

    invoke-virtual {v2, p1}, Ldef/arw;->a(I)V

    sget p1, Ldef/asj;->c:I

    invoke-virtual {v2, p1}, Ldef/arw;->b(I)V

    :try_start_0
    iget-object p1, p0, Ldef/arv;->bEZ:Ldef/aqq;

    invoke-virtual {p1, v2}, Ldef/aqq;->a(Ldef/aqv;)[B

    move-result-object p1

    new-instance p2, Ljava/lang/String;

    const-string p3, "utf-8"

    invoke-direct {p2, p1, p3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string p2, "LocNetManager"

    const-string p3, "post"

    invoke-static {p1, p2, p3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    move-object p2, v1

    :goto_0
    return-object p2
.end method

.method final declared-synchronized a(Ldef/arw;)V
    .locals 8

    monitor-enter p0

    const-wide/16 v0, 0x0

    :try_start_0
    invoke-static {}, Ldef/asj;->b()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p1, Ldef/arw;->g:Ljava/lang/String;

    iget-object v2, p0, Ldef/arv;->g:Landroid/content/Context;

    const-string v3, "pref"

    const-string v4, "dns_faile_count_total"

    invoke-static {v2, v3, v4, v0, v1}, Ldef/arz$a;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v2
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v4, 0x2

    cmp-long v6, v2, v4

    if-ltz v6, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-object v6, p0, Ldef/arv;->bEZ:Ldef/aqq;

    const/4 v7, 0x0

    invoke-virtual {v6, p1, v7}, Ldef/aqq;->a(Ldef/aqv;Z)Ldef/aqw;

    const-wide/16 v6, 0x1

    add-long/2addr v2, v6

    cmp-long p1, v2, v4

    if-ltz p1, :cond_1

    iget-object p1, p0, Ldef/arv;->g:Landroid/content/Context;

    const-string v4, "HttpDNS"

    const-string v5, "dns faile too much"

    invoke-static {p1, v4, v5}, Ldef/asd;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    iget-object p1, p0, Ldef/arv;->g:Landroid/content/Context;

    const-string v4, "pref"

    const-string v5, "dns_faile_count_total"

    invoke-static {p1, v4, v5, v2, v3}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    :try_start_2
    iget-object p1, p0, Ldef/arv;->g:Landroid/content/Context;

    const-string v2, "pref"

    const-string v3, "dns_faile_count_total"

    invoke-static {p1, v2, v3, v0, v1}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-void

    :goto_0
    monitor-exit p0

    throw p1
.end method

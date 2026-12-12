.class public final Ldef/arl;
.super Ljava/lang/Object;
.source "CgiManager.java"


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "NewApi"
    }
.end annotation


# instance fields
.field private a:Landroid/content/Context;

.field private b:I

.field private bEN:Landroid/telephony/TelephonyManager;

.field private bEO:Ldef/arj;

.field private volatile bEP:Landroid/telephony/CellLocation;

.field private c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ldef/ark;",
            ">;"
        }
    .end annotation
.end field

.field private d:Ljava/lang/String;

.field private e:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ldef/ark;",
            ">;"
        }
    .end annotation
.end field

.field private f:I

.field private i:Ljava/lang/Object;

.field private j:J

.field private l:I

.field private volatile m:Z

.field private n:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Ldef/arl;->b:I

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ldef/arl;->c:Ljava/util/ArrayList;

    const/4 v1, 0x0

    iput-object v1, p0, Ldef/arl;->d:Ljava/lang/String;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Ldef/arl;->e:Ljava/util/ArrayList;

    const/16 v2, -0x71

    iput v2, p0, Ldef/arl;->f:I

    iput-object v1, p0, Ldef/arl;->bEN:Landroid/telephony/TelephonyManager;

    iput-object v1, p0, Ldef/arl;->bEO:Ldef/arj;

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Ldef/arl;->j:J

    iput v0, p0, Ldef/arl;->l:I

    iput-boolean v0, p0, Ldef/arl;->m:Z

    iput-object v1, p0, Ldef/arl;->n:Ljava/lang/String;

    iput-object p1, p0, Ldef/arl;->a:Landroid/content/Context;

    iget-object p1, p0, Ldef/arl;->bEN:Landroid/telephony/TelephonyManager;

    if-nez p1, :cond_0

    iget-object p1, p0, Ldef/arl;->a:Landroid/content/Context;

    const-string v0, "phone"

    invoke-static {p1, v0}, Ldef/asf;->w(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/TelephonyManager;

    iput-object p1, p0, Ldef/arl;->bEN:Landroid/telephony/TelephonyManager;

    :cond_0
    new-instance p1, Ldef/arj;

    invoke-direct {p1}, Ldef/arj;-><init>()V

    iput-object p1, p0, Ldef/arl;->bEO:Ldef/arj;

    return-void
.end method

.method private Wn()Landroid/telephony/CellLocation;
    .locals 6
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    iget-object v0, p0, Ldef/arl;->bEN:Landroid/telephony/TelephonyManager;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {p0}, Ldef/arl;->Wl()Landroid/telephony/CellLocation;

    move-result-object v2

    invoke-static {}, Ldef/asf;->c()I

    move-result v3

    const/16 v4, 0x12

    if-lt v3, v4, :cond_1

    :try_start_0
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getAllCellInfo()Ljava/util/List;

    move-result-object v3

    invoke-direct {p0, v3}, Ldef/arl;->ae(Ljava/util/List;)Landroid/telephony/CellLocation;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v3

    goto :goto_0

    :catch_0
    move-exception v3

    invoke-virtual {v3}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Ldef/arl;->n:Ljava/lang/String;

    :cond_1
    :goto_0
    invoke-direct {p0, v2}, Ldef/arl;->a(Landroid/telephony/CellLocation;)Z

    move-result v3

    if-eqz v3, :cond_2

    return-object v2

    :cond_2
    if-eqz v1, :cond_3

    return-object v1

    :cond_3
    const-string v1, "getCellLocationExt"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-direct {p0, v0, v1, v3}, Ldef/arl;->h(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Landroid/telephony/CellLocation;

    move-result-object v1

    if-eqz v1, :cond_4

    return-object v1

    :cond_4
    const-string v1, "getCellLocationGemini"

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v3, v5

    invoke-direct {p0, v0, v1, v3}, Ldef/arl;->h(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Landroid/telephony/CellLocation;

    move-result-object v0

    if-eqz v0, :cond_5

    :cond_5
    return-object v0
.end method

.method private Wo()Landroid/telephony/CellLocation;
    .locals 7

    iget-object v0, p0, Ldef/arl;->i:Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    :try_start_0
    invoke-direct {p0}, Ldef/arl;->Wp()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v2, v0}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "getCellLocation"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    invoke-direct {p0, v0, v2, v4}, Ldef/arl;->h(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Landroid/telephony/CellLocation;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_2

    if-eqz v4, :cond_1

    return-object v4

    :cond_1
    const/4 v1, 0x1

    :try_start_1
    new-array v5, v1, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v3

    invoke-direct {p0, v0, v2, v5}, Ldef/arl;->h(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Landroid/telephony/CellLocation;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    if-eqz v2, :cond_2

    return-object v2

    :cond_2
    :try_start_2
    const-string v4, "getCellLocationGemini"

    new-array v5, v1, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v3

    invoke-direct {p0, v0, v4, v5}, Ldef/arl;->h(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Landroid/telephony/CellLocation;

    move-result-object v4
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    if-eqz v4, :cond_3

    return-object v4

    :cond_3
    :try_start_3
    const-string v2, "getAllCellInfo"

    new-array v5, v1, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v5, v3

    invoke-direct {p0, v0, v2, v5}, Ldef/arl;->h(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Landroid/telephony/CellLocation;

    move-result-object v1
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1

    if-eqz v1, :cond_4

    return-object v1

    :catch_0
    move-exception v0

    move-object v1, v2

    goto :goto_0

    :catch_1
    move-exception v0

    move-object v1, v4

    goto :goto_0

    :catch_2
    move-exception v0

    :goto_0
    const-string v2, "CgiManager"

    const-string v3, "getSim2Cgi"

    invoke-static {v0, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    return-object v1
.end method

.method private Wp()Ljava/lang/Class;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    invoke-static {}, Ljava/lang/ClassLoader;->getSystemClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    iget v1, p0, Ldef/arl;->l:I

    const/4 v2, 0x0

    packed-switch v1, :pswitch_data_0

    move-object v1, v2

    goto :goto_0

    :pswitch_0
    const-string v1, "android.telephony.TelephonyManager2"

    goto :goto_0

    :pswitch_1
    const-string v1, "android.telephony.MSimTelephonyManager"

    goto :goto_0

    :pswitch_2
    const-string v1, "android.telephony.TelephonyManager"

    :goto_0
    :try_start_0
    invoke-virtual {v0, v1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    const-string v1, "CgiManager"

    const-string v3, "getSim2TmClass"

    invoke-static {v0, v1, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v2

    :goto_1
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private a(Landroid/telephony/CellInfoCdma;Z)Ldef/ark;
    .locals 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    invoke-virtual {p1}, Landroid/telephony/CellInfoCdma;->getCellIdentity()Landroid/telephony/CellIdentityCdma;

    move-result-object v0

    new-instance v1, Ldef/ark;

    const/4 v2, 0x2

    invoke-direct {v1, v2, p2}, Ldef/ark;-><init>(IZ)V

    iget-object p2, p0, Ldef/arl;->bEN:Landroid/telephony/TelephonyManager;

    invoke-static {p2}, Ldef/asf;->a(Landroid/telephony/TelephonyManager;)[Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x0

    :try_start_0
    aget-object v2, p2, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, v1, Ldef/ark;->a:I

    const/4 v2, 0x1

    aget-object p2, p2, v2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    iput p2, v1, Ldef/ark;->b:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-virtual {v0}, Landroid/telephony/CellIdentityCdma;->getSystemId()I

    move-result p2

    iput p2, v1, Ldef/ark;->g:I

    invoke-virtual {v0}, Landroid/telephony/CellIdentityCdma;->getNetworkId()I

    move-result p2

    iput p2, v1, Ldef/ark;->h:I

    invoke-virtual {v0}, Landroid/telephony/CellIdentityCdma;->getBasestationId()I

    move-result p2

    iput p2, v1, Ldef/ark;->i:I

    invoke-virtual {v0}, Landroid/telephony/CellIdentityCdma;->getLatitude()I

    move-result p2

    iput p2, v1, Ldef/ark;->e:I

    invoke-virtual {v0}, Landroid/telephony/CellIdentityCdma;->getLongitude()I

    move-result p2

    iput p2, v1, Ldef/ark;->f:I

    invoke-virtual {p1}, Landroid/telephony/CellInfoCdma;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthCdma;

    move-result-object p1

    invoke-virtual {p1}, Landroid/telephony/CellSignalStrengthCdma;->getCdmaDbm()I

    move-result p1

    iput p1, v1, Ldef/ark;->j:I

    return-object v1
.end method

.method private a(Landroid/telephony/NeighboringCellInfo;)Ldef/ark;
    .locals 5

    :try_start_0
    new-instance v0, Ldef/ark;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ldef/ark;-><init>(IZ)V

    iget-object v3, p0, Ldef/arl;->bEN:Landroid/telephony/TelephonyManager;

    invoke-static {v3}, Ldef/asf;->a(Landroid/telephony/TelephonyManager;)[Ljava/lang/String;

    move-result-object v3

    aget-object v4, v3, v2

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    iput v4, v0, Ldef/ark;->a:I

    aget-object v1, v3, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Ldef/ark;->b:I

    const-string v1, "getLac"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1, v1, v2}, Ldef/aqh;->g(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)I

    move-result v1

    iput v1, v0, Ldef/ark;->c:I

    invoke-virtual {p1}, Landroid/telephony/NeighboringCellInfo;->getCid()I

    move-result v1

    iput v1, v0, Ldef/ark;->d:I

    invoke-virtual {p1}, Landroid/telephony/NeighboringCellInfo;->getRssi()I

    move-result p1

    invoke-static {p1}, Ldef/asf;->a(I)I

    move-result p1

    iput p1, v0, Ldef/ark;->j:I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p1

    const-string v0, "CgiManager"

    const-string v1, "getGsm"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method private a(Landroid/telephony/CellLocation;[Ljava/lang/String;Z)V
    .locals 4

    if-eqz p1, :cond_5

    iget-object p2, p0, Ldef/arl;->bEN:Landroid/telephony/TelephonyManager;

    if-nez p2, :cond_0

    goto/16 :goto_1

    :cond_0
    iget-object p2, p0, Ldef/arl;->c:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    invoke-direct {p0, p1}, Ldef/arl;->a(Landroid/telephony/CellLocation;)Z

    move-result p2

    if-nez p2, :cond_1

    return-void

    :cond_1
    const/4 p2, 0x1

    iput p2, p0, Ldef/arl;->b:I

    iget-object v0, p0, Ldef/arl;->c:Ljava/util/ArrayList;

    check-cast p1, Landroid/telephony/gsm/GsmCellLocation;

    new-instance v1, Ldef/ark;

    invoke-direct {v1, p2, p2}, Ldef/ark;-><init>(IZ)V

    iget-object v2, p0, Ldef/arl;->bEN:Landroid/telephony/TelephonyManager;

    invoke-static {v2}, Ldef/asf;->a(Landroid/telephony/TelephonyManager;)[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aget-object v3, v2, v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    iput v3, v1, Ldef/ark;->a:I

    aget-object p2, v2, p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    iput p2, v1, Ldef/ark;->b:I

    invoke-virtual {p1}, Landroid/telephony/gsm/GsmCellLocation;->getLac()I

    move-result p2

    iput p2, v1, Ldef/ark;->c:I

    invoke-virtual {p1}, Landroid/telephony/gsm/GsmCellLocation;->getCid()I

    move-result p1

    iput p1, v1, Ldef/ark;->d:I

    iget p1, p0, Ldef/arl;->f:I

    iput p1, v1, Ldef/ark;->j:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eqz p3, :cond_2

    return-void

    :cond_2
    iget-object p1, p0, Ldef/arl;->bEN:Landroid/telephony/TelephonyManager;

    invoke-virtual {p1}, Landroid/telephony/TelephonyManager;->getNeighboringCellInfo()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_3

    goto :goto_1

    :cond_3
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/telephony/NeighboringCellInfo;

    if-eqz p2, :cond_4

    invoke-virtual {p2}, Landroid/telephony/NeighboringCellInfo;->getLac()I

    move-result p3

    invoke-virtual {p2}, Landroid/telephony/NeighboringCellInfo;->getCid()I

    move-result v0

    invoke-static {p3, v0}, Ldef/arl;->a(II)Z

    move-result p3

    if-eqz p3, :cond_4

    invoke-direct {p0, p2}, Ldef/arl;->a(Landroid/telephony/NeighboringCellInfo;)Ldef/ark;

    move-result-object p2

    if-eqz p2, :cond_4

    iget-object p3, p0, Ldef/arl;->c:Ljava/util/ArrayList;

    invoke-virtual {p3, p2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_4

    iget-object p3, p0, Ldef/arl;->c:Ljava/util/ArrayList;

    invoke-virtual {p3, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_5
    :goto_1
    return-void
.end method

.method private static a(I)Z
    .locals 1

    const/4 v0, -0x1

    if-eq p0, v0, :cond_1

    if-eqz p0, :cond_1

    const v0, 0xffff

    if-le p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private static a(II)Z
    .locals 2

    const/4 v0, -0x1

    if-eq p0, v0, :cond_1

    if-eqz p0, :cond_1

    const v1, 0xffff

    if-gt p0, v1, :cond_1

    if-eq p1, v0, :cond_1

    if-eqz p1, :cond_1

    if-eq p1, v1, :cond_1

    const p0, 0xfffffff

    if-lt p1, p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method private a(Landroid/telephony/CellLocation;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    iget-boolean v2, p0, Ldef/arl;->m:Z

    iget-object v3, p0, Ldef/arl;->a:Landroid/content/Context;

    invoke-static {v2, p1}, Ldef/asf;->a(ZLandroid/telephony/CellLocation;)I

    move-result v2

    packed-switch v2, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    :try_start_0
    const-string v2, "getSystemId"

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {p1, v2, v3}, Ldef/aqh;->g(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)I

    move-result v2

    if-lez v2, :cond_1

    const-string v2, "getNetworkId"

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {p1, v2, v3}, Ldef/aqh;->g(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)I

    move-result v2

    if-ltz v2, :cond_1

    const-string v2, "getBaseStationId"

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {p1, v2, v3}, Ldef/aqh;->g(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    if-gez p1, :cond_2

    :cond_1
    const/4 v1, 0x0

    goto :goto_1

    :catch_0
    move-exception p1

    const-string v2, "CgiManager"

    const-string v3, "cgiUseful Cgi.iCdmaT"

    goto :goto_0

    :pswitch_1
    :try_start_1
    check-cast p1, Landroid/telephony/gsm/GsmCellLocation;

    invoke-virtual {p1}, Landroid/telephony/gsm/GsmCellLocation;->getLac()I

    move-result v2

    invoke-virtual {p1}, Landroid/telephony/gsm/GsmCellLocation;->getCid()I

    move-result p1

    invoke-static {v2, p1}, Ldef/arl;->a(II)Z

    move-result p1
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    move v1, p1

    goto :goto_1

    :catch_1
    move-exception p1

    const-string v2, "CgiManager"

    const-string v3, "cgiUseful Cgi.iGsmT"

    :goto_0
    invoke-static {p1, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_1
    if-nez v1, :cond_3

    iput v0, p0, Ldef/arl;->b:I

    :cond_3
    return v1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private ae(Ljava/util/List;)Landroid/telephony/CellLocation;
    .locals 18
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/CellInfo;",
            ">;)",
            "Landroid/telephony/CellLocation;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v1, :cond_17

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_d

    :cond_0
    iget-object v3, v0, Ldef/arl;->e:Ljava/util/ArrayList;

    iget-object v4, v0, Ldef/arl;->bEO:Ldef/arj;

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, 0x4

    const/4 v7, 0x1

    if-eqz v5, :cond_12

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    :cond_1
    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_0
    if-ge v9, v5, :cond_13

    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/telephony/CellInfo;

    if-eqz v11, :cond_11

    :try_start_0
    invoke-virtual {v11}, Landroid/telephony/CellInfo;->isRegistered()Z

    move-result v12

    instance-of v13, v11, Landroid/telephony/CellInfoCdma;

    const-wide/32 v14, 0xffff

    if-eqz v13, :cond_5

    check-cast v11, Landroid/telephony/CellInfoCdma;

    invoke-virtual {v11}, Landroid/telephony/CellInfoCdma;->getCellIdentity()Landroid/telephony/CellIdentityCdma;

    move-result-object v13

    if-nez v13, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v13}, Landroid/telephony/CellIdentityCdma;->getSystemId()I

    move-result v16

    if-lez v16, :cond_3

    invoke-virtual {v13}, Landroid/telephony/CellIdentityCdma;->getNetworkId()I

    move-result v16

    if-ltz v16, :cond_3

    invoke-virtual {v13}, Landroid/telephony/CellIdentityCdma;->getBasestationId()I

    move-result v13

    if-ltz v13, :cond_3

    const/4 v13, 0x1

    goto :goto_2

    :cond_3
    :goto_1
    const/4 v13, 0x0

    :goto_2
    if-nez v13, :cond_4

    goto/16 :goto_a

    :cond_4
    invoke-direct {v0, v11, v12}, Ldef/arl;->a(Landroid/telephony/CellInfoCdma;Z)Ldef/ark;

    move-result-object v11
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_3

    :try_start_1
    invoke-virtual {v4, v11}, Ldef/arj;->a(Ldef/ark;)J

    move-result-wide v12

    invoke-static {v14, v15, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v12

    long-to-int v10, v12

    int-to-short v10, v10

    iput-short v10, v11, Ldef/ark;->l:S

    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    move-object v10, v11

    goto/16 :goto_a

    :cond_5
    :try_start_2
    instance-of v13, v11, Landroid/telephony/CellInfoGsm;

    if-eqz v13, :cond_9

    check-cast v11, Landroid/telephony/CellInfoGsm;

    invoke-virtual {v11}, Landroid/telephony/CellInfoGsm;->getCellIdentity()Landroid/telephony/CellIdentityGsm;

    move-result-object v13

    if-nez v13, :cond_6

    goto :goto_3

    :cond_6
    invoke-virtual {v13}, Landroid/telephony/CellIdentityGsm;->getLac()I

    move-result v16

    invoke-static/range {v16 .. v16}, Ldef/arl;->a(I)Z

    move-result v16

    if-eqz v16, :cond_7

    invoke-virtual {v13}, Landroid/telephony/CellIdentityGsm;->getCid()I

    move-result v13

    invoke-static {v13}, Ldef/arl;->b(I)Z

    move-result v13

    if-eqz v13, :cond_7

    const/4 v13, 0x1

    goto :goto_4

    :cond_7
    :goto_3
    const/4 v13, 0x0

    :goto_4
    if-nez v13, :cond_8

    goto/16 :goto_a

    :cond_8
    invoke-virtual {v11}, Landroid/telephony/CellInfoGsm;->getCellIdentity()Landroid/telephony/CellIdentityGsm;

    move-result-object v13

    new-instance v8, Ldef/ark;

    invoke-direct {v8, v7, v12}, Ldef/ark;-><init>(IZ)V

    invoke-virtual {v13}, Landroid/telephony/CellIdentityGsm;->getMcc()I

    move-result v12

    iput v12, v8, Ldef/ark;->a:I

    invoke-virtual {v13}, Landroid/telephony/CellIdentityGsm;->getMnc()I

    move-result v12

    iput v12, v8, Ldef/ark;->b:I

    invoke-virtual {v13}, Landroid/telephony/CellIdentityGsm;->getLac()I

    move-result v12

    iput v12, v8, Ldef/ark;->c:I

    invoke-virtual {v13}, Landroid/telephony/CellIdentityGsm;->getCid()I

    move-result v12

    iput v12, v8, Ldef/ark;->d:I

    invoke-virtual {v11}, Landroid/telephony/CellInfoGsm;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthGsm;

    move-result-object v11

    invoke-virtual {v11}, Landroid/telephony/CellSignalStrengthGsm;->getDbm()I

    move-result v11

    iput v11, v8, Ldef/ark;->j:I
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_3

    :try_start_3
    invoke-virtual {v4, v8}, Ldef/arj;->a(Ldef/ark;)J

    move-result-wide v10

    invoke-static {v14, v15, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    long-to-int v10, v10

    int-to-short v10, v10

    iput-short v10, v8, Ldef/ark;->l:S

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1

    :catch_1
    move-object v10, v8

    goto/16 :goto_a

    :cond_9
    :try_start_4
    instance-of v8, v11, Landroid/telephony/CellInfoWcdma;

    if-eqz v8, :cond_d

    check-cast v11, Landroid/telephony/CellInfoWcdma;

    invoke-virtual {v11}, Landroid/telephony/CellInfoWcdma;->getCellIdentity()Landroid/telephony/CellIdentityWcdma;

    move-result-object v8

    if-nez v8, :cond_a

    goto :goto_5

    :cond_a
    invoke-virtual {v8}, Landroid/telephony/CellIdentityWcdma;->getLac()I

    move-result v13

    invoke-static {v13}, Ldef/arl;->a(I)Z

    move-result v13

    if-eqz v13, :cond_b

    invoke-virtual {v8}, Landroid/telephony/CellIdentityWcdma;->getCid()I

    move-result v8

    invoke-static {v8}, Ldef/arl;->b(I)Z

    move-result v8

    if-eqz v8, :cond_b

    const/4 v8, 0x1

    goto :goto_6

    :cond_b
    :goto_5
    const/4 v8, 0x0

    :goto_6
    if-nez v8, :cond_c

    goto/16 :goto_a

    :cond_c
    invoke-virtual {v11}, Landroid/telephony/CellInfoWcdma;->getCellIdentity()Landroid/telephony/CellIdentityWcdma;

    move-result-object v8

    new-instance v13, Ldef/ark;

    invoke-direct {v13, v6, v12}, Ldef/ark;-><init>(IZ)V

    invoke-virtual {v8}, Landroid/telephony/CellIdentityWcdma;->getMcc()I

    move-result v12

    iput v12, v13, Ldef/ark;->a:I

    invoke-virtual {v8}, Landroid/telephony/CellIdentityWcdma;->getMnc()I

    move-result v12

    iput v12, v13, Ldef/ark;->b:I

    invoke-virtual {v8}, Landroid/telephony/CellIdentityWcdma;->getLac()I

    move-result v12

    iput v12, v13, Ldef/ark;->c:I

    invoke-virtual {v8}, Landroid/telephony/CellIdentityWcdma;->getCid()I

    move-result v8

    iput v8, v13, Ldef/ark;->d:I

    invoke-virtual {v11}, Landroid/telephony/CellInfoWcdma;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthWcdma;

    move-result-object v8

    invoke-virtual {v8}, Landroid/telephony/CellSignalStrengthWcdma;->getDbm()I

    move-result v8

    iput v8, v13, Ldef/ark;->j:I
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_3

    :try_start_5
    invoke-virtual {v4, v13}, Ldef/arj;->a(Ldef/ark;)J

    move-result-wide v10

    invoke-static {v14, v15, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    long-to-int v8, v10

    int-to-short v8, v8

    iput-short v8, v13, Ldef/ark;->l:S

    :goto_7
    invoke-virtual {v3, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_2

    :catch_2
    move-object v10, v13

    goto :goto_a

    :cond_d
    :try_start_6
    instance-of v8, v11, Landroid/telephony/CellInfoLte;

    if-eqz v8, :cond_11

    check-cast v11, Landroid/telephony/CellInfoLte;

    invoke-virtual {v11}, Landroid/telephony/CellInfoLte;->getCellIdentity()Landroid/telephony/CellIdentityLte;

    move-result-object v8

    if-nez v8, :cond_e

    goto :goto_8

    :cond_e
    invoke-virtual {v8}, Landroid/telephony/CellIdentityLte;->getTac()I

    move-result v13

    invoke-static {v13}, Ldef/arl;->a(I)Z

    move-result v13

    if-eqz v13, :cond_f

    invoke-virtual {v8}, Landroid/telephony/CellIdentityLte;->getCi()I

    move-result v8

    invoke-static {v8}, Ldef/arl;->b(I)Z

    move-result v8

    if-eqz v8, :cond_f

    const/4 v8, 0x1

    goto :goto_9

    :cond_f
    :goto_8
    const/4 v8, 0x0

    :goto_9
    if-nez v8, :cond_10

    goto :goto_a

    :cond_10
    invoke-virtual {v11}, Landroid/telephony/CellInfoLte;->getCellIdentity()Landroid/telephony/CellIdentityLte;

    move-result-object v8

    new-instance v13, Ldef/ark;

    const/4 v2, 0x3

    invoke-direct {v13, v2, v12}, Ldef/ark;-><init>(IZ)V

    invoke-virtual {v8}, Landroid/telephony/CellIdentityLte;->getMcc()I

    move-result v2

    iput v2, v13, Ldef/ark;->a:I

    invoke-virtual {v8}, Landroid/telephony/CellIdentityLte;->getMnc()I

    move-result v2

    iput v2, v13, Ldef/ark;->b:I

    invoke-virtual {v8}, Landroid/telephony/CellIdentityLte;->getTac()I

    move-result v2

    iput v2, v13, Ldef/ark;->c:I

    invoke-virtual {v8}, Landroid/telephony/CellIdentityLte;->getCi()I

    move-result v2

    iput v2, v13, Ldef/ark;->d:I

    invoke-virtual {v11}, Landroid/telephony/CellInfoLte;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthLte;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthLte;->getDbm()I

    move-result v2

    iput v2, v13, Ldef/ark;->j:I
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_3

    :try_start_7
    invoke-virtual {v4, v13}, Ldef/arj;->a(Ldef/ark;)J

    move-result-wide v10

    invoke-static {v14, v15, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    long-to-int v2, v10

    int-to-short v2, v2

    iput-short v2, v13, Ldef/ark;->l:S
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_2

    goto :goto_7

    :catch_3
    :cond_11
    :goto_a
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_0

    :cond_12
    const/4 v10, 0x0

    :cond_13
    if-eqz v3, :cond_15

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_15

    iget v1, v0, Ldef/arl;->b:I

    or-int/2addr v1, v6

    iput v1, v0, Ldef/arl;->b:I

    invoke-virtual {v4, v3}, Ldef/arj;->r(Ljava/util/ArrayList;)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v7

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/ark;

    if-eqz v1, :cond_14

    iget v2, v1, Ldef/ark;->k:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_14

    new-instance v2, Landroid/telephony/cdma/CdmaCellLocation;

    invoke-direct {v2}, Landroid/telephony/cdma/CdmaCellLocation;-><init>()V

    iget v5, v1, Ldef/ark;->i:I

    iget v6, v1, Ldef/ark;->e:I

    iget v7, v1, Ldef/ark;->f:I

    iget v8, v1, Ldef/ark;->g:I

    iget v9, v1, Ldef/ark;->h:I

    move-object v4, v2

    invoke-virtual/range {v4 .. v9}, Landroid/telephony/cdma/CdmaCellLocation;->setCellLocationData(IIIII)V

    move-object/from16 v17, v2

    const/4 v2, 0x0

    goto :goto_c

    :cond_14
    new-instance v2, Landroid/telephony/gsm/GsmCellLocation;

    invoke-direct {v2}, Landroid/telephony/gsm/GsmCellLocation;-><init>()V

    iget v1, v10, Ldef/ark;->c:I

    iget v3, v10, Ldef/ark;->d:I

    invoke-virtual {v2, v1, v3}, Landroid/telephony/gsm/GsmCellLocation;->setLacAndCid(II)V

    goto :goto_b

    :cond_15
    const/4 v2, 0x0

    :goto_b
    const/16 v17, 0x0

    :goto_c
    if-nez v17, :cond_16

    return-object v2

    :cond_16
    return-object v17

    :cond_17
    :goto_d
    const/4 v1, 0x0

    return-object v1
.end method

.method private static b(I)Z
    .locals 1

    const/4 v0, -0x1

    if-eq p0, v0, :cond_1

    if-eqz p0, :cond_1

    const v0, 0xffff

    if-eq p0, v0, :cond_1

    const v0, 0xfffffff

    if-lt p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private varargs h(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Landroid/telephony/CellLocation;
    .locals 1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    :try_start_0
    invoke-static {p1, p2, p3}, Ldef/aqh;->f(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_1

    check-cast p1, Landroid/telephony/CellLocation;

    goto :goto_0

    :cond_1
    move-object p1, v0

    :goto_0
    invoke-direct {p0, p1}, Ldef/arl;->a(Landroid/telephony/CellLocation;)Z

    move-result p2
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p2, :cond_2

    return-object p1

    :catch_0
    :cond_2
    return-object v0
.end method

.method private q()I
    .locals 1

    :try_start_0
    const-string v0, "android.telephony.MSimTelephonyManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    const/4 v0, 0x1

    iput v0, p0, Ldef/arl;->l:I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    iget v0, p0, Ldef/arl;->l:I

    if-nez v0, :cond_0

    :try_start_1
    const-string v0, "android.telephony.TelephonyManager2"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    const/4 v0, 0x2

    iput v0, p0, Ldef/arl;->l:I
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_0
    iget v0, p0, Ldef/arl;->l:I

    return v0
.end method

.method private declared-synchronized q(ZZ)V
    .locals 5

    monitor-enter p0

    :try_start_0
    iput-boolean p1, p0, Ldef/arl;->m:Z

    iget-boolean p1, p0, Ldef/arl;->m:Z

    if-nez p1, :cond_1

    iget-object p1, p0, Ldef/arl;->bEN:Landroid/telephony/TelephonyManager;

    if-eqz p1, :cond_1

    invoke-direct {p0}, Ldef/arl;->Wn()Landroid/telephony/CellLocation;

    move-result-object p1

    invoke-direct {p0, p1}, Ldef/arl;->a(Landroid/telephony/CellLocation;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Ldef/arl;->Wo()Landroid/telephony/CellLocation;

    move-result-object p1

    :cond_0
    invoke-direct {p0, p1}, Ldef/arl;->a(Landroid/telephony/CellLocation;)Z

    move-result v0

    if-eqz v0, :cond_1

    iput-object p1, p0, Ldef/arl;->bEP:Landroid/telephony/CellLocation;

    :cond_1
    iget-object p1, p0, Ldef/arl;->bEP:Landroid/telephony/CellLocation;

    invoke-direct {p0, p1}, Ldef/arl;->a(Landroid/telephony/CellLocation;)Z

    move-result p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Ldef/arl;->bEN:Landroid/telephony/TelephonyManager;

    invoke-static {p1}, Ldef/asf;->a(Landroid/telephony/TelephonyManager;)[Ljava/lang/String;

    move-result-object p1

    iget-boolean v0, p0, Ldef/arl;->m:Z

    iget-object v1, p0, Ldef/arl;->bEP:Landroid/telephony/CellLocation;

    iget-object v2, p0, Ldef/arl;->a:Landroid/content/Context;

    invoke-static {v0, v1}, Ldef/asf;->a(ZLandroid/telephony/CellLocation;)I

    move-result v0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_1

    :pswitch_0
    iget-object v0, p0, Ldef/arl;->bEP:Landroid/telephony/CellLocation;

    if-eqz v0, :cond_8

    iget-object v1, p0, Ldef/arl;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    invoke-static {}, Ldef/asf;->c()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x5

    if-lt v1, v2, :cond_8

    :try_start_1
    iget-object v1, p0, Ldef/arl;->i:Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_4

    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v4, "mGsmCellLoc"

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/reflect/Field;->isAccessible()Z

    move-result v4

    if-nez v4, :cond_2

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    :cond_2
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/gsm/GsmCellLocation;

    if-eqz v1, :cond_3

    invoke-direct {p0, v1}, Ldef/arl;->a(Landroid/telephony/CellLocation;)Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-direct {p0, v1, p1, p2}, Ldef/arl;->a(Landroid/telephony/CellLocation;[Ljava/lang/String;Z)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 p2, 0x1

    goto :goto_0

    :catch_0
    :cond_3
    const/4 p2, 0x0

    :goto_0
    if-eqz p2, :cond_4

    goto/16 :goto_1

    :cond_4
    :try_start_3
    invoke-direct {p0, v0}, Ldef/arl;->a(Landroid/telephony/CellLocation;)Z

    move-result p2

    if-nez p2, :cond_5

    goto/16 :goto_1

    :cond_5
    const/4 p2, 0x2

    iput p2, p0, Ldef/arl;->b:I

    new-instance v1, Ldef/ark;

    invoke-direct {v1, p2, v2}, Ldef/ark;-><init>(IZ)V

    aget-object p2, p1, v3

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    iput p2, v1, Ldef/ark;->a:I

    aget-object p1, p1, v2

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, v1, Ldef/ark;->b:I

    const-string p1, "getSystemId"

    new-array p2, v3, [Ljava/lang/Object;

    invoke-static {v0, p1, p2}, Ldef/aqh;->g(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)I

    move-result p1

    iput p1, v1, Ldef/ark;->g:I

    const-string p1, "getNetworkId"

    new-array p2, v3, [Ljava/lang/Object;

    invoke-static {v0, p1, p2}, Ldef/aqh;->g(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)I

    move-result p1

    iput p1, v1, Ldef/ark;->h:I

    const-string p1, "getBaseStationId"

    new-array p2, v3, [Ljava/lang/Object;

    invoke-static {v0, p1, p2}, Ldef/aqh;->g(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)I

    move-result p1

    iput p1, v1, Ldef/ark;->i:I

    iget p1, p0, Ldef/arl;->f:I

    iput p1, v1, Ldef/ark;->j:I

    const-string p1, "getBaseStationLatitude"

    new-array p2, v3, [Ljava/lang/Object;

    invoke-static {v0, p1, p2}, Ldef/aqh;->g(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)I

    move-result p1

    iput p1, v1, Ldef/ark;->e:I

    const-string p1, "getBaseStationLongitude"

    new-array p2, v3, [Ljava/lang/Object;

    invoke-static {v0, p1, p2}, Ldef/aqh;->g(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)I

    move-result p1

    iput p1, v1, Ldef/ark;->f:I

    iget p1, v1, Ldef/ark;->e:I

    if-ltz p1, :cond_6

    iget p1, v1, Ldef/ark;->f:I

    if-ltz p1, :cond_6

    iget p1, v1, Ldef/ark;->e:I

    const p2, 0x7fffffff

    if-eq p1, p2, :cond_6

    iget p1, v1, Ldef/ark;->f:I

    if-eq p1, p2, :cond_6

    iget p1, v1, Ldef/ark;->e:I

    iget p2, v1, Ldef/ark;->f:I

    if-ne p1, p2, :cond_7

    iget p1, v1, Ldef/ark;->e:I

    if-lez p1, :cond_7

    :cond_6
    iput v3, v1, Ldef/ark;->e:I

    iput v3, v1, Ldef/ark;->f:I

    :cond_7
    iget-object p1, p0, Ldef/arl;->c:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    iget-object p1, p0, Ldef/arl;->c:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :catch_1
    move-exception p1

    :try_start_4
    const-string p2, "CgiManager"

    const-string v0, "hdlCdmaLocChange"

    invoke-static {p1, p2, v0}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :pswitch_1
    iget-object v0, p0, Ldef/arl;->bEP:Landroid/telephony/CellLocation;

    invoke-direct {p0, v0, p1, p2}, Ldef/arl;->a(Landroid/telephony/CellLocation;[Ljava/lang/String;Z)V

    :cond_8
    :goto_1
    iget-object p1, p0, Ldef/arl;->bEN:Landroid/telephony/TelephonyManager;

    if-eqz p1, :cond_9

    iget-object p1, p0, Ldef/arl;->bEN:Landroid/telephony/TelephonyManager;

    invoke-virtual {p1}, Landroid/telephony/TelephonyManager;->getNetworkOperator()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/arl;->d:Ljava/lang/String;

    iget-object p1, p0, Ldef/arl;->d:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_9

    iget p1, p0, Ldef/arl;->b:I

    or-int/lit8 p1, p1, 0x8

    iput p1, p0, Ldef/arl;->b:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :cond_9
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public final Wk()Ldef/ark;
    .locals 2

    iget-object v0, p0, Ldef/arl;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/ark;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final Wl()Landroid/telephony/CellLocation;
    .locals 4

    iget-object v0, p0, Ldef/arl;->bEN:Landroid/telephony/TelephonyManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Ldef/arl;->bEN:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getCellLocation()Landroid/telephony/CellLocation;

    move-result-object v0

    iput-object v1, p0, Ldef/arl;->n:Ljava/lang/String;

    invoke-direct {p0, v0}, Ldef/arl;->a(Landroid/telephony/CellLocation;)Z

    move-result v2

    if-eqz v2, :cond_0

    iput-object v0, p0, Ldef/arl;->bEP:Landroid/telephony/CellLocation;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    iput-object v1, p0, Ldef/arl;->n:Ljava/lang/String;

    const-string v2, "CgiManager"

    const-string v3, "getCellLocation"

    invoke-static {v0, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/arl;->n:Ljava/lang/String;

    :cond_0
    :goto_0
    return-object v1
.end method

.method public final Wm()Landroid/telephony/TelephonyManager;
    .locals 1

    iget-object v0, p0, Ldef/arl;->bEN:Landroid/telephony/TelephonyManager;

    return-object v0
.end method

.method public final Wq()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ldef/ark;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Ldef/arl;->e:Ljava/util/ArrayList;

    return-object v0
.end method

.method public final a()V
    .locals 3

    iget-object v0, p0, Ldef/arl;->bEN:Landroid/telephony/TelephonyManager;

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-boolean v0, p0, Ldef/arl;->m:Z

    iget-object v1, p0, Ldef/arl;->bEN:Landroid/telephony/TelephonyManager;

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getCellLocation()Landroid/telephony/CellLocation;

    move-result-object v1

    iget-object v2, p0, Ldef/arl;->a:Landroid/content/Context;

    invoke-static {v0, v1}, Ldef/asf;->a(ZLandroid/telephony/CellLocation;)I

    move-result v0

    iput v0, p0, Ldef/arl;->b:I
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    iput-object v1, p0, Ldef/arl;->n:Ljava/lang/String;

    const-string v1, "CgiManager"

    const-string v2, "CgiManager"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput v0, p0, Ldef/arl;->b:I

    goto :goto_0

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/arl;->n:Ljava/lang/String;

    :goto_0
    :try_start_1
    invoke-direct {p0}, Ldef/arl;->q()I

    move-result v0

    iput v0, p0, Ldef/arl;->l:I

    iget v0, p0, Ldef/arl;->l:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Ldef/arl;->a:Landroid/content/Context;

    goto :goto_2

    :pswitch_0
    iget-object v0, p0, Ldef/arl;->a:Landroid/content/Context;

    const-string v1, "phone2"

    :goto_1
    invoke-static {v0, v1}, Ldef/asf;->w(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Ldef/arl;->i:Ljava/lang/Object;

    goto :goto_3

    :pswitch_1
    iget-object v0, p0, Ldef/arl;->a:Landroid/content/Context;

    const-string v1, "phone_msim"

    goto :goto_1

    :goto_2
    const-string v1, "phone2"

    invoke-static {v0, v1}, Ldef/asf;->w(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Ldef/arl;->i:Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_2

    :catch_2
    :goto_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final a(ZZ)V
    .locals 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v2

    iget-wide v4, p0, Ldef/arl;->j:J

    const/4 v6, 0x0

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x2710

    cmp-long v6, v2, v4

    if-gez v6, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    :goto_0
    if-eqz v1, :cond_2

    invoke-direct {p0, p1, p2}, Ldef/arl;->q(ZZ)V

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide p1

    iput-wide p1, p0, Ldef/arl;->j:J
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    return-void

    :catch_0
    move-exception p1

    const-string p2, "CgiManager"

    const-string v0, "refresh"

    invoke-static {p1, p2, v0}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catch_1
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/arl;->n:Ljava/lang/String;

    return-void
.end method

.method public final b()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ldef/ark;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Ldef/arl;->c:Ljava/util/ArrayList;

    return-object v0
.end method

.method public final d()I
    .locals 1

    iget v0, p0, Ldef/arl;->b:I

    return v0
.end method

.method public final e()I
    .locals 1

    iget v0, p0, Ldef/arl;->b:I

    and-int/lit8 v0, v0, 0x3

    return v0
.end method

.method public final h()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Ldef/arl;->n:Ljava/lang/String;

    iput-object v0, p0, Ldef/arl;->bEP:Landroid/telephony/CellLocation;

    const/4 v0, 0x0

    iput v0, p0, Ldef/arl;->b:I

    iget-object v0, p0, Ldef/arl;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public final i()V
    .locals 2

    iget-object v0, p0, Ldef/arl;->bEO:Ldef/arj;

    invoke-virtual {v0}, Ldef/arj;->a()V

    iget-object v0, p0, Ldef/arl;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/16 v0, -0x71

    iput v0, p0, Ldef/arl;->f:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ldef/arl;->j:J

    const/4 v0, 0x0

    iput-object v0, p0, Ldef/arl;->bEN:Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Ldef/arl;->i:Ljava/lang/Object;

    return-void
.end method

.method public final j()V
    .locals 2

    iget v0, p0, Ldef/arl;->b:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Ldef/arl;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iput v1, p0, Ldef/arl;->b:I

    goto :goto_0

    :pswitch_1
    iget-object v0, p0, Ldef/arl;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iput v1, p0, Ldef/arl;->b:I

    :cond_0
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final k()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Ldef/arl;->n:Ljava/lang/String;

    return-object v0
.end method

.method public final l()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Ldef/arl;->d:Ljava/lang/String;

    return-object v0
.end method

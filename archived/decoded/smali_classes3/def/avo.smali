.class public Ldef/avo;
.super Ljava/lang/Object;
.source "PhoneModelMatchUtil.java"


# static fields
.field public static bUt:Z

.field public static bUu:Z

.field public static bUv:Z

.field public static bUw:Z

.field public static bUx:Z

.field public static bUy:Z

.field public static bUz:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 23
    invoke-static {}, Ldef/avo;->aaG()V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static aaG()V
    .locals 1

    .line 27
    invoke-static {}, Ldef/avo;->aaI()V

    .line 28
    invoke-static {}, Ldef/avo;->aaH()V

    .line 29
    invoke-static {}, Ldef/avo;->aaK()Z

    .line 31
    invoke-static {}, Ldef/avo;->aaJ()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Ldef/avo;->aaL()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Ldef/avo;->eH()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Ldef/avo;->aaM()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private static aaH()V
    .locals 2

    const-string v0, "ro.mediatek.platform"

    const-string v1, "-101"

    .line 37
    invoke-static {v0, v1}, Ldef/avw;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 38
    sput-boolean v0, Ldef/avo;->bUz:Z

    :cond_0
    return-void
.end method

.method private static aaI()V
    .locals 2

    :try_start_0
    const-string v0, "ro.rom.different.version"

    const-string v1, ""

    .line 45
    invoke-static {v0, v1}, Ldef/avw;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 47
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    .line 49
    :goto_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "ColorOS"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 50
    sput-boolean v0, Ldef/avo;->bUy:Z

    :cond_0
    return-void
.end method

.method public static aaJ()Z
    .locals 2

    .line 55
    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "huawei"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "honor"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    .line 56
    sput-boolean v0, Ldef/avo;->bUt:Z

    .line 58
    :cond_1
    sget-boolean v0, Ldef/avo;->bUt:Z

    return v0
.end method

.method public static aaK()Z
    .locals 2

    .line 62
    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "meizu"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 63
    sput-boolean v0, Ldef/avo;->bUu:Z

    .line 65
    :cond_0
    sget-boolean v0, Ldef/avo;->bUu:Z

    return v0
.end method

.method private static aaL()Z
    .locals 2

    .line 69
    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "oppo"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 70
    sput-boolean v0, Ldef/avo;->bUv:Z

    .line 72
    :cond_0
    sget-boolean v0, Ldef/avo;->bUv:Z

    return v0
.end method

.method private static aaM()Z
    .locals 2

    .line 83
    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "xiaomi"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 84
    sput-boolean v0, Ldef/avo;->bUx:Z

    .line 86
    :cond_0
    sget-boolean v0, Ldef/avo;->bUx:Z

    return v0
.end method

.method private static eH()Z
    .locals 2

    .line 76
    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "vivo"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 77
    sput-boolean v0, Ldef/avo;->bUw:Z

    .line 79
    :cond_0
    sget-boolean v0, Ldef/avo;->bUw:Z

    return v0
.end method

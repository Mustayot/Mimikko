.class public Lcom/mimikko/mimikkoui/desktopresolver/b;
.super Ljava/lang/Object;
.source "DesktopResolverManager.java"


# static fields
.field private static bTt:Lcom/mimikko/mimikkoui/desktopresolver/b;

.field public static bTu:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    new-instance v0, Lcom/mimikko/mimikkoui/desktopresolver/b;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/desktopresolver/b;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/desktopresolver/b;->bTt:Lcom/mimikko/mimikkoui/desktopresolver/b;

    const/4 v0, 0x0

    .line 21
    sput v0, Lcom/mimikko/mimikkoui/desktopresolver/b;->bTu:F

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static aal()Lcom/mimikko/mimikkoui/desktopresolver/b;
    .locals 1

    .line 27
    sget-object v0, Lcom/mimikko/mimikkoui/desktopresolver/b;->bTt:Lcom/mimikko/mimikkoui/desktopresolver/b;

    return-object v0
.end method

.method private cE(Landroid/content/Context;)V
    .locals 2

    .line 81
    sget v0, Lcom/mimikko/mimikkoui/desktopresolver/b;->bTu:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_0

    return-void

    .line 85
    :cond_0
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 86
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    .line 87
    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    sput p1, Lcom/mimikko/mimikkoui/desktopresolver/b;->bTu:F

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Lcom/mimikko/mimikkoui/desktopresolver/c;)V
    .locals 1

    .line 35
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/desktopresolver/b;->init(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 37
    :try_start_0
    invoke-static {p1, p2}, Ldef/avq;->a(Landroid/content/Context;Lcom/mimikko/mimikkoui/desktopresolver/c;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 42
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 43
    invoke-interface {p2, v0}, Lcom/mimikko/mimikkoui/desktopresolver/c;->onSetDeskHomeEnd(Z)V

    goto :goto_0

    :catch_1
    move-exception p1

    .line 39
    invoke-virtual {p1}, Landroid/content/ActivityNotFoundException;->printStackTrace()V

    .line 40
    invoke-interface {p2, v0}, Lcom/mimikko/mimikkoui/desktopresolver/c;->onSetDeskHomeEnd(Z)V

    :goto_0
    return-void
.end method

.method public b(ILandroid/content/Context;)V
    .locals 3

    const/16 v0, 0x83

    const/16 v1, 0x80

    if-eq p1, v1, :cond_0

    const/16 v1, 0x81

    if-eq p1, v1, :cond_0

    const/16 v1, 0x82

    if-eq p1, v1, :cond_0

    if-ne p1, v0, :cond_2

    :cond_0
    const-string v1, "HongLi"

    const-string v2, "requestCode == RESULT_CANCEL_DEFAULT_LAUNCHER_DESK_AUTO|RESULT_CANCEL_DEFAULT_LAUNCHER_DESK_MANU|OPPOR9S_SYSTEM_SET_DESPTOR|RESULT_DEFAULT_LAUNCHER_DESK_VIVO_SWITCH"

    .line 57
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-ne p1, v0, :cond_1

    const-string p1, "HongLi"

    const-string v0, "requestCode == RESULT_DEFAULT_LAUNCHER_DESK_VIVO_SWITCH"

    .line 60
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    invoke-static {}, Ldef/avy;->abL()V

    .line 63
    :cond_1
    invoke-static {p2}, Ldef/avq;->dh(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    const-string v0, "."

    .line 64
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "HongLi"

    const-string v0, "currentHomePackage != null && currentHomePackage.contains(\".\")"

    .line 65
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    invoke-static {p2}, Ldef/avq;->cD(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 67
    invoke-static {}, Ldef/avp;->aaX()Z

    .line 71
    invoke-static {p2}, Ldef/avq;->dd(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 72
    invoke-static {p2}, Ldef/avq;->cZ(Landroid/content/Context;)V

    :cond_2
    return-void
.end method

.method public cD(Landroid/content/Context;)Z
    .locals 0

    .line 51
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/desktopresolver/b;->init(Landroid/content/Context;)V

    .line 52
    invoke-static {p1}, Ldef/avq;->cD(Landroid/content/Context;)Z

    move-result p1

    return p1
.end method

.method public init(Landroid/content/Context;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/desktopresolver/b;->cE(Landroid/content/Context;)V

    return-void
.end method

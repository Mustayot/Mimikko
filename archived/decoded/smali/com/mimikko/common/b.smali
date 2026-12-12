.class public Lcom/mimikko/common/b;
.super Ljava/lang/Object;
.source "LocalResolver.java"


# static fields
.field public static CONTENT_URI:Landroid/net/Uri; = null

.field public static final EZ:Ljava/lang/String; = "value"

.field private static final TAG:Ljava/lang/String; = "LocalResolver"

.field private static final bHA:Ljava/lang/String; = "method_logout"

.field private static final bHB:Ljava/lang/String; = "get_token"

.field private static final bHC:Ljava/lang/String; = "get_skin_info"

.field private static final bHD:Ljava/lang/String; = "is_login"

.field public static final bHE:Ljava/lang/String; = "save_skin_info"

.field private static final bHw:Ljava/lang/String; = "get_request_vip_status_time"

.field private static final bHx:Ljava/lang/String; = "set_request_vip_status_time"

.field private static final bHy:Ljava/lang/String; = "get_vip_status"

.field private static final bHz:Ljava/lang/String; = "set_vip_status"

.field private static sContext:Landroid/content/Context;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Xl()V
    .locals 1

    const-string v0, "method_logout"

    .line 48
    invoke-static {v0}, Lcom/mimikko/common/b;->ep(Ljava/lang/String;)Landroid/os/Bundle;

    return-void
.end method

.method public static Xm()Z
    .locals 5

    .line 58
    invoke-static {}, Lcom/mimikko/common/b;->Xn()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static Xn()J
    .locals 2

    const-string v0, "get_request_vip_status_time"

    .line 63
    invoke-static {v0}, Lcom/mimikko/common/b;->ep(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_0
    const-string v1, "value"

    .line 67
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static Xo()Z
    .locals 2

    const/4 v0, 0x1

    return v0
.end method

.method public static Xp()Lcom/mimikko/common/bean/SkinInfo;
    .locals 2
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    const-string v0, "get_skin_info"

    .line 112
    invoke-static {v0}, Lcom/mimikko/common/b;->ep(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 115
    const-class v1, Lcom/mimikko/common/bean/SkinInfo;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const-string v1, "value"

    .line 116
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/mimikko/common/bean/SkinInfo;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    .line 119
    new-instance v0, Lcom/mimikko/common/bean/SkinInfo;

    invoke-direct {v0}, Lcom/mimikko/common/bean/SkinInfo;-><init>()V

    :cond_1
    return-object v0
.end method

.method public static Xq()Z
    .locals 3

    const/4 v0, 0x1

    return v0
.end method

.method public static a(IIIILjava/lang/String;)Z
    .locals 1

    .line 135
    new-instance v0, Lcom/mimikko/common/bean/SkinInfo;

    invoke-direct {v0}, Lcom/mimikko/common/bean/SkinInfo;-><init>()V

    .line 136
    invoke-virtual {v0, p0}, Lcom/mimikko/common/bean/SkinInfo;->setSkinThemeColor(I)V

    .line 137
    invoke-virtual {v0, p1}, Lcom/mimikko/common/bean/SkinInfo;->setSkinFuzzy(I)V

    .line 138
    invoke-virtual {v0, p2}, Lcom/mimikko/common/bean/SkinInfo;->setSkinAlpha(I)V

    .line 139
    invoke-virtual {v0, p3}, Lcom/mimikko/common/bean/SkinInfo;->setSkinType(I)V

    .line 140
    invoke-virtual {v0, p4}, Lcom/mimikko/common/bean/SkinInfo;->setSkinImgUrl(Ljava/lang/String;)V

    .line 141
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    const-string p1, "value"

    .line 142
    invoke-virtual {p0, p1, v0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string p1, "save_skin_info"

    .line 143
    invoke-static {p1, p0}, Lcom/mimikko/common/b;->c(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string p1, "value"

    .line 145
    invoke-virtual {p0, p1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static bW(J)V
    .locals 2

    .line 52
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "value"

    .line 53
    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    const-string p0, "set_request_vip_status_time"

    .line 54
    invoke-static {p0, v0}, Lcom/mimikko/common/b;->c(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    return-void
.end method

.method private static c(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 1

    const/4 v0, 0x0

    .line 93
    invoke-static {p0, v0, p1}, Lcom/mimikko/common/b;->call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method public static cA(Z)V
    .locals 2

    .line 79
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "value"

    .line 80
    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string p0, "set_vip_status"

    .line 81
    invoke-static {p0, v0}, Lcom/mimikko/common/b;->c(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    return-void
.end method

.method private static call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 2

    .line 86
    :try_start_0
    sget-object v0, Lcom/mimikko/common/b;->sContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/mimikko/common/b;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v0, v1, p0, p1, p2}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static ep(Ljava/lang/String;)Landroid/os/Bundle;
    .locals 1

    const/4 v0, 0x0

    .line 98
    invoke-static {p0, v0}, Lcom/mimikko/common/b;->c(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method public static getToken()Ljava/lang/String;
    .locals 3

    const-string v0, "get_token"

    .line 102
    invoke-static {v0}, Lcom/mimikko/common/b;->ep(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v2, "value"

    .line 103
    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_0
    return-object v1
.end method

.method public static init(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 39
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/mimikko/common/b;->sContext:Landroid/content/Context;

    .line 40
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "content://"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ""

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    sput-object p0, Lcom/mimikko/common/b;->CONTENT_URI:Landroid/net/Uri;

    return-void
.end method

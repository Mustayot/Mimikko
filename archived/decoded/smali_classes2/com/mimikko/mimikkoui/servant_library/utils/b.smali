.class public Lcom/mimikko/mimikkoui/servant_library/utils/b;
.super Ljava/lang/Object;
.source "ServantHelper.java"


# static fields
.field private static cOA:Ljava/lang/Boolean;

.field public static final cOw:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static cOx:Z

.field private static cOy:Lcom/mimikko/mimikkoui/servant_service/IServantService;

.field private static cOz:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 18
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOw:Landroid/util/ArrayMap;

    const/4 v0, 0x0

    .line 20
    sput-boolean v0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOx:Z

    .line 26
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOw:Landroid/util/ArrayMap;

    const-string v1, "acfc5434-a131-4cb9-855f-88d6ac07fe3a"

    const-string v2, "\u68a6\u68a6\u5948"

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOw:Landroid/util/ArrayMap;

    const-string v1, "c5c7026d-fc46-4972-81f6-ceb4978b691d"

    const-string v2, "\u5948\u59c6\u5229"

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x0

    .line 30
    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOA:Ljava/lang/Boolean;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static P(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 75
    sget-object p0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOw:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public static Q(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 125
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_MUSIC:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->getType()I

    move-result v0

    invoke-static {p0, p1, v0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->f(Landroid/content/Context;Ljava/lang/String;I)V

    return-void
.end method

.method public static ab(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 71
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOw:Landroid/util/ArrayMap;

    invoke-virtual {v0, p0, p1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static ac(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .param p0    # Ljava/lang/Class;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 173
    invoke-static {p0}, Ljava/util/ServiceLoader;->load(Ljava/lang/Class;)Ljava/util/ServiceLoader;

    move-result-object p0

    .line 174
    invoke-virtual {p0}, Ljava/util/ServiceLoader;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 175
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 176
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static asA()Z
    .locals 1

    .line 44
    sget-boolean v0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOx:Z

    return v0
.end method

.method public static asB()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method private static asC()V
    .locals 1

    .line 165
    sget-boolean v0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOz:Z

    if-nez v0, :cond_0

    .line 166
    const-class v0, Lcom/mimikko/mimikkoui/servant_service/IServantService;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->ac(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/servant_service/IServantService;

    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOy:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    const/4 v0, 0x1

    .line 167
    sput-boolean v0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOz:Z

    :cond_0
    return-void
.end method

.method public static c(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 108
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_MUSIC:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->getType()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {p0, p1, v0, p2, v1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->doOrder(Landroid/content/Context;Ljava/lang/String;IZLjava/lang/String;)V

    return-void
.end method

.method public static doOrder(Landroid/content/Context;Ljava/lang/String;IZ)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 104
    invoke-static {p0, p1, p2, p3, v0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->doOrder(Landroid/content/Context;Ljava/lang/String;IZLjava/lang/String;)V

    return-void
.end method

.method public static doOrder(Landroid/content/Context;Ljava/lang/String;IZLjava/lang/String;)V
    .locals 7
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 113
    invoke-static {}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->asC()V

    .line 114
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOy:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    if-eqz v0, :cond_0

    .line 115
    sget-object v1, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOy:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p4

    invoke-interface/range {v1 .. v6}, Lcom/mimikko/mimikkoui/servant_service/IServantService;->doOrder(Landroid/content/Context;Ljava/lang/String;IZLjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static e(Landroid/content/Context;Ljava/lang/String;Z)Z
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Z
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 183
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fv(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 184
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fw(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0

    .line 186
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/mimikko/mimikkoui/servant_library/utils/c;->e(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static ez(Z)V
    .locals 0

    .line 40
    sput-boolean p0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOx:Z

    return-void
.end method

.method public static f(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x1

    .line 121
    invoke-static {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->doOrder(Landroid/content/Context;Ljava/lang/String;IZ)V

    return-void
.end method

.method public static fA(Landroid/content/Context;)Z
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 200
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fw(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "key_servant_pkg_version"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x6

    if-eq p0, v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public static fB(Landroid/content/Context;)V
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 205
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fw(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 206
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "key_servant_pkg_version"

    const/4 v1, 0x6

    .line 207
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 208
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static fv(Landroid/content/Context;)Z
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 33
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOA:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    const-string v0, ""

    .line 34
    invoke-static {p0, v0}, Lcom/mimikko/mimikkoui/servant_library/utils/a;->O(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    sput-object p0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOA:Ljava/lang/Boolean;

    .line 36
    :cond_0
    sget-object p0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOA:Ljava/lang/Boolean;

    if-eqz p0, :cond_1

    sget-object p0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOA:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    :goto_0
    return p0
.end method

.method public static fw(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "mimikko_servant_sp"

    const/4 v1, 0x0

    .line 49
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static fx(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "mimikko_sp"

    const/4 v1, 0x0

    .line 53
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static fy(Landroid/content/Context;)Ljava/lang/String;
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 63
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fv(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 64
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fw(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "key_servant_id"

    const-string v1, "acfc5434-a131-4cb9-855f-88d6ac07fe3a"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 66
    :cond_0
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/c;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static fz(Landroid/content/Context;)Z
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 89
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fw(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "key_servant_has_nml"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static getServantDefAppearanceId(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 147
    invoke-static {}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->asC()V

    .line 148
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOy:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    if-eqz v0, :cond_0

    .line 149
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOy:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    invoke-interface {v0, p0}, Lcom/mimikko/mimikkoui/servant_service/IServantService;->getServantDefAppearanceId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static hR(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 79
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOw:Landroid/util/ArrayMap;

    invoke-virtual {v0, p0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public static hS(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 212
    invoke-static {}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->asC()V

    .line 213
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOy:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    if-eqz v0, :cond_0

    .line 214
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOy:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    invoke-interface {v0, p0}, Lcom/mimikko/mimikkoui/servant_service/IServantService;->getServantFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static isAppSilent()Z
    .locals 1

    .line 160
    invoke-static {}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->asC()V

    .line 161
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOy:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOy:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/servant_service/IServantService;->isAppSilent()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static j(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 192
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fv(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 193
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fw(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 195
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/mimikko/mimikkoui/servant_library/utils/c;->j(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static o(Landroid/content/Context;Z)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 99
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fw(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "key_servant_has_nml"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static playSound(Landroid/content/Context;Lcom/mimikko/mimikkoui/servant_service/MediaInfo;)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/servant_service/MediaInfo;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 129
    invoke-static {}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->asC()V

    .line 130
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOy:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    if-eqz v0, :cond_0

    .line 131
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOy:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    invoke-interface {v0, p0, p1}, Lcom/mimikko/mimikkoui/servant_service/IServantService;->playSound(Landroid/content/Context;Lcom/mimikko/mimikkoui/servant_service/MediaInfo;)V

    :cond_0
    return-void
.end method

.method public static stopPlaySound(Landroid/content/Context;)V
    .locals 1

    .line 136
    invoke-static {}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->asC()V

    .line 137
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOy:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    if-eqz v0, :cond_0

    .line 138
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/b;->cOy:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    invoke-interface {v0, p0}, Lcom/mimikko/mimikkoui/servant_service/IServantService;->stopPlaySound(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

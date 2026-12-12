.class public Ldef/avq;
.super Ljava/lang/Object;
.source "ResolverUtil.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "ResolverUtil"

.field public static final bUA:Ljava/lang/String; = "com.mimikko.mimikkoui.launcher3.customization.MimikkoLauncher"

.field private static final bUB:[Ljava/lang/String;

.field private static final bUC:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const-string v0, "V3.0"

    const-string v1, "V3.1"

    const-string v2, "V3.2"

    const-string v3, "V5.0"

    const-string v4, "V5.1"

    const-string v5, "V5.2"

    .line 35
    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/avq;->bUB:[Ljava/lang/String;

    const-string v0, "Funtouch OS_4.5"

    .line 36
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/avq;->bUC:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static D(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    .line 305
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    .line 307
    iget p1, p0, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v1, 0x1

    and-int/2addr p1, v1

    if-eqz p1, :cond_0

    .line 308
    iget p0, p0, Landroid/content/pm/ApplicationInfo;->flags:I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const/high16 p1, 0x2000000

    and-int/2addr p0, p1

    if-nez p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    :catch_0
    move-exception p0

    .line 316
    invoke-virtual {p0}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    return v0
.end method

.method public static a(Landroid/content/Context;Lcom/mimikko/mimikkoui/desktopresolver/c;)V
    .locals 2

    const-string v0, "ResolverUtil"

    const-string v1, "setDefaultHome start"

    .line 39
    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    invoke-static {p0}, Ldef/avq;->df(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    .line 42
    invoke-interface {p1, p0}, Lcom/mimikko/mimikkoui/desktopresolver/c;->onSetDeskHomeEnd(Z)V

    const-string p0, "ResolverUtil"

    const-string p1, "setDefaultHome current phone can not set default desktop,than do especially action."

    .line 43
    invoke-static {p0, p1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 46
    :cond_0
    check-cast p0, Landroid/app/Activity;

    invoke-static {p0}, Ldef/avq;->n(Landroid/app/Activity;)V

    const/4 p0, 0x1

    .line 48
    invoke-interface {p1, p0}, Lcom/mimikko/mimikkoui/desktopresolver/c;->onSetDeskHomeEnd(Z)V

    return-void
.end method

.method public static final b(Landroid/app/Activity;Z)V
    .locals 4

    .line 283
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 284
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const/16 v1, 0x9

    if-ge p1, v1, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    .line 289
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "package"

    .line 290
    invoke-static {p0}, Ldef/avq;->dh(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 292
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 294
    :goto_0
    invoke-virtual {p0, v0, p1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 295
    invoke-static {p0}, Ldef/avu;->dp(Landroid/content/Context;)V

    return-void
.end method

.method public static cD(Landroid/content/Context;)Z
    .locals 2

    .line 381
    invoke-static {p0}, Ldef/avq;->dh(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 382
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {p0}, Ldef/avq;->getPackageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static cZ(Landroid/content/Context;)V
    .locals 3

    const-string v0, "ResolverUtil"

    const-string v1, "in setDefaultLauncher"

    .line 87
    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    sget-boolean v0, Ldef/avr;->Jy:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_11

    const-string v0, "ResolverUtil"

    const-string v2, "LauncherApplication.sIsShow16"

    .line 89
    invoke-static {v0, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    invoke-static {}, Ldef/avp;->aaO()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 91
    invoke-static {p0}, Ldef/avy;->du(Landroid/content/Context;)V

    .line 92
    invoke-static {p0}, Ldef/avu;->dk(Landroid/content/Context;)V

    return-void

    .line 95
    :cond_0
    invoke-static {}, Ldef/avp;->abs()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 96
    invoke-static {p0}, Ldef/avn;->cF(Landroid/content/Context;)V

    .line 97
    invoke-static {p0}, Ldef/avu;->dk(Landroid/content/Context;)V

    return-void

    .line 100
    :cond_1
    invoke-static {}, Ldef/avp;->abx()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 101
    invoke-static {p0}, Ldef/avn;->cG(Landroid/content/Context;)V

    .line 102
    invoke-static {p0}, Ldef/avu;->dn(Landroid/content/Context;)V

    return-void

    .line 105
    :cond_2
    invoke-static {}, Ldef/avp;->aaP()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 106
    invoke-static {p0}, Ldef/avn;->cG(Landroid/content/Context;)V

    .line 107
    invoke-static {p0}, Ldef/avu;->do(Landroid/content/Context;)V

    return-void

    .line 110
    :cond_3
    invoke-static {}, Ldef/avp;->abh()Z

    move-result v0

    if-nez v0, :cond_10

    invoke-static {}, Ldef/avp;->abo()Z

    move-result v0

    if-nez v0, :cond_10

    invoke-static {}, Ldef/avp;->aaN()Z

    move-result v0

    if-eqz v0, :cond_4

    goto/16 :goto_1

    .line 116
    :cond_4
    invoke-static {}, Ldef/avp;->abl()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 117
    invoke-static {p0}, Ldef/avv;->dt(Landroid/content/Context;)V

    .line 118
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Ldef/avz;->dw(Landroid/content/Context;)Ldef/avz;

    move-result-object p0

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Ldef/avz;->jU(I)V

    return-void

    .line 121
    :cond_5
    invoke-static {}, Ldef/avp;->abw()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 122
    invoke-static {p0}, Ldef/avv;->dt(Landroid/content/Context;)V

    .line 123
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_6

    .line 124
    sget v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->d:I

    invoke-static {p0, v0}, Ldef/avu;->p(Landroid/content/Context;I)V

    return-void

    .line 127
    :cond_6
    invoke-static {p0}, Ldef/avu;->dk(Landroid/content/Context;)V

    return-void

    .line 130
    :cond_7
    invoke-static {}, Ldef/avp;->aaW()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 131
    invoke-static {p0}, Ldef/avn;->cH(Landroid/content/Context;)V

    return-void

    .line 134
    :cond_8
    invoke-static {}, Ldef/avp;->abb()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 135
    invoke-static {p0}, Ldef/avn;->cI(Landroid/content/Context;)V

    return-void

    .line 138
    :cond_9
    invoke-static {}, Ldef/avp;->abB()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 139
    invoke-static {p0}, Ldef/avp;->cJ(Landroid/content/Context;)Z

    move-result v0

    .line 140
    invoke-static {}, Ldef/avp;->abg()Z

    move-result v2

    if-eqz v0, :cond_a

    if-eqz v2, :cond_b

    .line 142
    :cond_a
    invoke-static {p0}, Ldef/avq;->dc(Landroid/content/Context;)V

    :cond_b
    if-eqz v2, :cond_d

    .line 145
    invoke-static {p0}, Ldef/avq;->db(Landroid/content/Context;)V

    .line 146
    invoke-static {p0}, Ldef/avp;->cT(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_c

    invoke-static {}, Ldef/avp;->abf()Z

    move-result v0

    if-nez v0, :cond_c

    invoke-static {}, Ldef/avp;->abv()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 147
    :cond_c
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/avz;->dw(Landroid/content/Context;)Ldef/avz;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Ldef/avz;->jU(I)V

    goto :goto_0

    .line 150
    :cond_d
    invoke-static {p0, v1}, Ldef/avq;->g(Landroid/content/Context;Z)V

    .line 151
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/avz;->dw(Landroid/content/Context;)Ldef/avz;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ldef/avz;->jU(I)V

    .line 153
    :cond_e
    :goto_0
    invoke-static {p0}, Ldef/avq;->da(Landroid/content/Context;)Z

    return-void

    .line 156
    :cond_f
    invoke-static {p0}, Ldef/avq;->da(Landroid/content/Context;)Z

    .line 157
    invoke-static {p0, v1}, Ldef/avq;->g(Landroid/content/Context;Z)V

    return-void

    :cond_10
    :goto_1
    const-string v0, "ResolverUtil"

    const-string v1, "isSpecialMiui() || isSpecialVivo() || is360Moto()"

    .line 111
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    invoke-static {p0}, Ldef/avq;->da(Landroid/content/Context;)Z

    return-void

    .line 160
    :cond_11
    invoke-static {p0}, Ldef/avq;->da(Landroid/content/Context;)Z

    .line 161
    invoke-static {p0, v1}, Ldef/avq;->g(Landroid/content/Context;Z)V

    return-void
.end method

.method public static da(Landroid/content/Context;)Z
    .locals 4

    .line 166
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "android.intent.action.MAIN"

    .line 167
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.category.HOME"

    .line 168
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    .line 169
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 170
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "android"

    const-string v3, "com.android.internal.app.ResolverActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 171
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    const-string p0, "ResolverUtil"

    const-string v0, "startDefaultHomeResolver error"

    .line 174
    invoke-static {p0, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static db(Landroid/content/Context;)V
    .locals 4

    .line 181
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x40000000    # 2.0f

    .line 182
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v1, "android.intent.category.HOME"

    .line 183
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 185
    invoke-static {}, Ldef/avp;->abh()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {}, Ldef/avp;->abc()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {p0}, Ldef/avp;->cR(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 186
    invoke-static {p0}, Ldef/avp;->cV(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {}, Ldef/avp;->abf()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {p0}, Ldef/avp;->cS(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 187
    invoke-static {}, Ldef/avp;->aby()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 188
    :cond_0
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "android"

    const-string v3, "com.android.internal.app.ResolverActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 190
    :cond_1
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "ResolverUtil"

    const-string v1, "startSystemHomeResolver"

    .line 193
    invoke-static {v0, v1, p0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static dc(Landroid/content/Context;)V
    .locals 13

    .line 205
    :try_start_0
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.MAIN"

    .line 206
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.category.HOME"

    .line 207
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addCategory(Ljava/lang/String;)V

    const-string v1, "android.intent.category.DEFAULT"

    .line 208
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addCategory(Ljava/lang/String;)V

    .line 209
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.category.HOME"

    .line 210
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 211
    new-instance v2, Landroid/content/ComponentName;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "com.mimikko.mimikkoui.launcher3.customization.MimikkoLauncher"

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const-string v2, "android.app.AppGlobals"

    .line 212
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getPackageManager"

    const/4 v4, 0x0

    .line 213
    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const/4 v5, 0x0

    check-cast v5, [Ljava/lang/Object;

    invoke-virtual {v3, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "android.content.pm.IPackageManager"

    .line 214
    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const/4 v5, 0x6

    .line 215
    new-array v6, v5, [Ljava/lang/Class;

    .line 216
    const-class v7, Landroid/content/Intent;

    aput-object v7, v6, v4

    .line 217
    const-class v7, Ljava/lang/String;

    const/4 v8, 0x1

    aput-object v7, v6, v8

    .line 218
    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v9, 0x2

    aput-object v7, v6, v9

    .line 219
    const-class v7, Landroid/content/IntentFilter;

    const/4 v10, 0x3

    aput-object v7, v6, v10

    .line 220
    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v11, 0x4

    aput-object v7, v6, v11

    .line 221
    const-class v7, Landroid/content/ComponentName;

    const/4 v12, 0x5

    aput-object v7, v6, v12

    const-string v7, "setLastChosenActivity"

    .line 222
    invoke-virtual {v3, v7, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 223
    new-array v5, v5, [Ljava/lang/Object;

    aput-object v1, v5, v4

    .line 225
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/content/Intent;->resolveTypeIfNeeded(Landroid/content/ContentResolver;)Ljava/lang/String;

    move-result-object p0

    aput-object p0, v5, v8

    const/high16 p0, 0x10000

    .line 226
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v5, v9

    aput-object v0, v5, v10

    const p0, 0x108000

    .line 228
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v5, v11

    .line 229
    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p0

    aput-object p0, v5, v12

    .line 230
    invoke-virtual {v3, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "ResolverUtil"

    const-string v1, "setLastChosenActivity"

    .line 233
    invoke-static {v0, v1, p0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static dd(Landroid/content/Context;)Z
    .locals 3

    const-string v0, "ResolverUtil"

    const-string v1, "in openHomeSettingsSuccess"

    .line 239
    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 240
    sget-boolean v0, Ldef/avr;->Jv:Z

    if-eqz v0, :cond_8

    sget-boolean v0, Ldef/avo;->bUx:Z

    if-nez v0, :cond_0

    invoke-static {}, Ldef/avp;->aba()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Ldef/avp;->cT(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 241
    invoke-static {p0}, Ldef/avp;->cV(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Ldef/avp;->abC()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Ldef/avp;->abq()Z

    move-result v0

    if-nez v0, :cond_0

    .line 242
    invoke-static {}, Ldef/avp;->aby()Z

    move-result v0

    if-eqz v0, :cond_8

    :cond_0
    const-string v0, "ResolverUtil"

    const-string v1, "LauncherApplication.sIsXiaoMi || isSamsungManu() || isSpecialOppoOS() || isSpecialVivoOS() || isLollipopEnterSettingHome() || isSpecialYunosFlyme() || isZUK()"

    .line 243
    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 245
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x40000000    # 2.0f

    .line 246
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v1, "android.settings.HOME_SETTINGS"

    .line 247
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "com.android.settings"

    const-string v2, "com.android.settings.Settings$HomeSettingsActivity"

    .line 248
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 249
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/high16 v2, 0x10000

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_7

    .line 250
    invoke-static {}, Ldef/avp;->aaX()Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "ResolverUtil"

    const-string v2, "!isOppoR9sSystem() = true"

    .line 251
    invoke-static {v1, v2}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 252
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    :cond_1
    const-string v1, "ResolverUtil"

    const-string v2, "isOppoR9sSystem() = true"

    .line 254
    invoke-static {v1, v2}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 255
    move-object v1, p0

    check-cast v1, Landroid/app/Activity;

    const/16 v2, 0x82

    invoke-virtual {v1, v0, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 257
    :goto_0
    invoke-static {p0}, Ldef/avp;->cQ(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "ResolverUtil"

    const-string v0, "openHomeSettingsSuccess():isColorOS300()"

    .line 258
    invoke-static {p0, v0}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 261
    :cond_2
    invoke-static {p0}, Ldef/avp;->cT(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Ldef/avp;->abk()Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "ResolverUtil"

    const-string v1, "isSpecialOppoOS() && !isSpecialOppoColor3OS()"

    .line 262
    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 263
    sget v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->f:I

    invoke-static {p0, v0}, Ldef/avu;->p(Landroid/content/Context;I)V

    goto :goto_1

    .line 264
    :cond_3
    invoke-static {}, Ldef/avp;->abq()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "ResolverUtil"

    const-string v1, "ResolverUtil.isSpecialYunosFlyme()"

    .line 265
    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 266
    sget v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->g:I

    invoke-static {p0, v0}, Ldef/avu;->p(Landroid/content/Context;I)V

    goto :goto_1

    .line 267
    :cond_4
    invoke-static {}, Ldef/avp;->abA()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "ResolverUtil"

    const-string v1, "isMIUI8System()"

    .line 268
    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 269
    sget v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->i:I

    invoke-static {p0, v0}, Ldef/avu;->p(Landroid/content/Context;I)V

    goto :goto_1

    .line 270
    :cond_5
    invoke-static {}, Ldef/avy;->abK()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 271
    invoke-static {p0}, Ldef/avu;->dn(Landroid/content/Context;)V

    goto :goto_1

    .line 273
    :cond_6
    sget v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->e:I

    invoke-static {p0, v0}, Ldef/avu;->p(Landroid/content/Context;I)V

    :goto_1
    const/4 p0, 0x1

    return p0

    :cond_7
    const-string p0, "ResolverUtil"

    const-string v0, "SD_HomeScreen_OpenFail_CX"

    .line 277
    invoke-static {p0, v0}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static de(Landroid/content/Context;)Z
    .locals 1

    .line 299
    invoke-static {p0}, Ldef/avq;->dh(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldef/avq;->D(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static df(Landroid/content/Context;)Z
    .locals 10

    .line 326
    invoke-static {}, Ldef/avp;->eC()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    sget-boolean v0, Ldef/avr;->Jp:Z

    if-eqz v0, :cond_0

    const-string p0, "ResolverUtil"

    const-string v0, "isNotCanSetDefPhone isHuawei and sdk is OREO_MR1"

    .line 327
    invoke-static {p0, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    .line 331
    :cond_0
    invoke-static {p0}, Ldef/avp;->cN(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 332
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_3

    const-string p0, "ResolverUtil"

    .line 333
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isNotCanSetDefPhone colorOsVersion = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 334
    sget-object p0, Ldef/avq;->bUB:[Ljava/lang/String;

    array-length v2, p0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_2

    aget-object v5, p0, v4

    .line 335
    invoke-virtual {v0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    const-string p0, "ResolverUtil"

    const-string v0, "isNotCanSetDefPhone is true"

    .line 336
    invoke-static {p0, v0}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    const-string p0, "ResolverUtil"

    const-string v0, "isNotCanSetDefPhone is false"

    .line 340
    invoke-static {p0, v0}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    return v3

    .line 344
    :cond_3
    invoke-static {p0}, Ldef/avp;->cO(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 345
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "ResolverUtil"

    .line 346
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isNotCanSetDefPhone vivoOsVersion = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 347
    sget-object v0, Ldef/avq;->bUC:[Ljava/lang/String;

    array-length v2, v0

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v2, :cond_5

    aget-object v5, v0, v4

    .line 348
    invoke-virtual {p0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    const-string p0, "ResolverUtil"

    const-string v0, "isNotCanSetDefPhone is true"

    .line 349
    invoke-static {p0, v0}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_5
    const-string p0, "ResolverUtil"

    const-string v0, "isNotCanSetDefPhone is false"

    .line 353
    invoke-static {p0, v0}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    return v3

    .line 358
    :cond_6
    sget-object p0, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    const-string v0, "Flyme"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_8

    invoke-static {}, Ldef/awa;->abN()Z

    move-result p0

    if-eqz p0, :cond_8

    const-string v4, "3.1.0"

    const-string v5, "3.0.1"

    const-string v6, "3.0.3"

    const-string v7, "2.7.1"

    const-string v8, "2.3.0"

    const-string v9, "3.2.0"

    .line 359
    filled-new-array/range {v4 .. v9}, [Ljava/lang/String;

    move-result-object p0

    .line 361
    invoke-static {}, Ldef/awa;->abO()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    .line 362
    :goto_2
    array-length v4, p0

    if-ge v2, v4, :cond_8

    .line 363
    aget-object v4, p0, v2

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    const-string p0, "ResolverUtil"

    .line 364
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isNotCanSetDefPhone yunOsVersion="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_8
    const-string p0, "ResolverUtil"

    const-string v0, "isNotCanSetDefPhone false"

    .line 370
    invoke-static {p0, v0}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    return v3
.end method

.method public static dg(Landroid/content/Context;)Z
    .locals 3

    .line 395
    invoke-static {p0}, Ldef/avq;->dh(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "ResolverUtil"

    .line 396
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hasDefaultLauncher currentHomePackage = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p0, :cond_0

    const-string v0, "."

    .line 397
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "ResolverUtil"

    const-string v0, "hasDefaultLauncher() = true"

    .line 398
    invoke-static {p0, v0}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const-string p0, "ResolverUtil"

    const-string v0, "hasDefaultLauncher() = false"

    .line 401
    invoke-static {p0, v0}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static dh(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 412
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.HOME"

    .line 413
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 414
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/high16 v1, 0x10000

    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 415
    iget-object v0, p0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-nez v0, :cond_0

    goto :goto_0

    .line 419
    :cond_0
    iget-object v0, p0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    const-string v1, "android"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "android"

    return-object p0

    .line 422
    :cond_1
    iget-object p0, p0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object p0, p0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    return-object p0

    :cond_2
    :goto_0
    const-string p0, ""

    return-object p0
.end method

.method public static g(Landroid/content/Context;Z)V
    .locals 2

    const-string v0, "com.mimikkoui.action.resolver.preferences"

    const/4 v1, 0x0

    .line 198
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "resolvershowwindow"

    .line 199
    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 200
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public static getPackageName(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 433
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 435
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 436
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 438
    invoke-virtual {p0}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    const-string p0, ""

    return-object p0
.end method

.method public static n(Landroid/app/Activity;)V
    .locals 2

    .line 52
    invoke-static {p0}, Ldef/avy;->dv(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "ResolverUtil"

    const-string v1, "guideOpenDskSwitchForVivo()"

    .line 53
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    invoke-static {p0}, Ldef/avy;->o(Landroid/app/Activity;)V

    return-void

    .line 57
    :cond_0
    invoke-static {p0}, Ldef/avq;->dd(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    const-string v0, "ResolverUtil"

    const-string v1, "hasDefaultLauncher() && !ismimikkouiCurrentDefault()"

    .line 61
    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    invoke-static {}, Ldef/avp;->eD()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "ResolverUtil"

    const-string v1, "startMiuiHomeResolver()"

    .line 63
    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    invoke-static {p0}, Ldef/avv;->ds(Landroid/content/Context;)V

    return-void

    .line 67
    :cond_2
    invoke-static {}, Ldef/avp;->abc()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "ResolverUtil"

    const-string v1, "startEmuiHomeResolver()"

    .line 68
    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    invoke-static {p0}, Ldef/avv;->dr(Landroid/content/Context;)V

    return-void

    .line 80
    :cond_3
    invoke-static {p0}, Ldef/avq;->cZ(Landroid/content/Context;)V

    return-void
.end method

.class public Lcom/android/launcher3/ad;
.super Ljava/lang/Object;
.source "LauncherAppState.java"


# static fields
.field public static final BC:Z = false

.field private static BD:Lcom/android/launcher3/ad;


# instance fields
.field private final BE:Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

.field private final BF:Lcom/mimikko/mimikkoui/launcher3/customization/model/a;

.field private final BG:Lcom/android/launcher3/bh;

.field private final BH:Lcom/android/launcher3/y;

.field private final BI:Lcom/android/launcher3/util/z;

.field private final BJ:Ldef/azr;

.field private final mContext:Landroid/content/Context;

.field private final pk:Lcom/android/launcher3/t;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "MimikkoLauncher"

    const-string v1, "in LauncherAppState"

    .line 110
    invoke-static {v0, v1}, Ldef/bjm;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    invoke-static {p1}, Lcom/android/launcher3/ad;->V(Landroid/content/Context;)Lcom/android/launcher3/LauncherProvider;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v0, "MimikkoLauncher"

    const-string v1, "LauncherAppState initiated"

    .line 115
    invoke-static {v0, v1}, Ldef/bjm;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    invoke-static {}, Lcom/android/launcher3/util/v;->ta()V

    .line 117
    iput-object p1, p0, Lcom/android/launcher3/ad;->mContext:Landroid/content/Context;

    .line 123
    new-instance p1, Lcom/android/launcher3/y;

    iget-object v0, p0, Lcom/android/launcher3/ad;->mContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/android/launcher3/y;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/android/launcher3/ad;->BH:Lcom/android/launcher3/y;

    .line 124
    new-instance p1, Lcom/android/launcher3/t;

    iget-object v0, p0, Lcom/android/launcher3/ad;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/launcher3/ad;->BH:Lcom/android/launcher3/y;

    invoke-direct {p1, v0, v1}, Lcom/android/launcher3/t;-><init>(Landroid/content/Context;Lcom/android/launcher3/y;)V

    iput-object p1, p0, Lcom/android/launcher3/ad;->pk:Lcom/android/launcher3/t;

    .line 125
    new-instance p1, Lcom/android/launcher3/bh;

    iget-object v0, p0, Lcom/android/launcher3/ad;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/launcher3/ad;->pk:Lcom/android/launcher3/t;

    invoke-direct {p1, v0, v1}, Lcom/android/launcher3/bh;-><init>(Landroid/content/Context;Lcom/android/launcher3/t;)V

    iput-object p1, p0, Lcom/android/launcher3/ad;->BG:Lcom/android/launcher3/bh;

    .line 127
    new-instance p1, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    iget-object v0, p0, Lcom/android/launcher3/ad;->pk:Lcom/android/launcher3/t;

    iget-object v1, p0, Lcom/android/launcher3/ad;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/launcher3/d;->J(Landroid/content/Context;)Lcom/android/launcher3/d;

    move-result-object v1

    invoke-direct {p1, p0, v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;-><init>(Lcom/android/launcher3/ad;Lcom/android/launcher3/t;Lcom/android/launcher3/d;)V

    iput-object p1, p0, Lcom/android/launcher3/ad;->BE:Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    .line 128
    new-instance p1, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;

    iget-object v0, p0, Lcom/android/launcher3/ad;->mContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/android/launcher3/ad;->BF:Lcom/mimikko/mimikkoui/launcher3/customization/model/a;

    .line 130
    iget-object p1, p0, Lcom/android/launcher3/ad;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/android/launcher3/compat/i;->an(Landroid/content/Context;)Lcom/android/launcher3/compat/i;

    move-result-object p1

    iget-object v0, p0, Lcom/android/launcher3/ad;->BE:Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    invoke-virtual {p1, v0}, Lcom/android/launcher3/compat/i;->a(Lcom/android/launcher3/compat/i$a;)V

    .line 133
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    const-string v0, "android.intent.action.LOCALE_CHANGED"

    .line 134
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "android.intent.action.MANAGED_PROFILE_ADDED"

    .line 136
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "android.intent.action.MANAGED_PROFILE_REMOVED"

    .line 137
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "android.intent.action.MANAGED_PROFILE_AVAILABLE"

    .line 138
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "android.intent.action.MANAGED_PROFILE_UNAVAILABLE"

    .line 139
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "android.intent.action.MANAGED_PROFILE_UNLOCKED"

    .line 140
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "android.intent.action.WALLPAPER_CHANGED"

    .line 142
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "android.intent.action.TIME_TICK"

    .line 143
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "android.intent.action.TIMEZONE_CHANGED"

    .line 144
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "android.intent.action.TIME_SET"

    .line 145
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    .line 146
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 148
    iget-object v0, p0, Lcom/android/launcher3/ad;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/launcher3/ad;->BE:Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    invoke-virtual {v0, v1, p1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 149
    iget-object p1, p0, Lcom/android/launcher3/ad;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/android/launcher3/compat/s;->ap(Landroid/content/Context;)Lcom/android/launcher3/compat/s;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/compat/s;->oZ()V

    .line 150
    new-instance p1, Lcom/android/launcher3/util/ConfigMonitor;

    iget-object v0, p0, Lcom/android/launcher3/ad;->mContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/android/launcher3/util/ConfigMonitor;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Lcom/android/launcher3/util/ConfigMonitor;->sP()V

    .line 152
    iget-object p1, p0, Lcom/android/launcher3/ad;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/android/launcher3/dynamicui/c;->av(Landroid/content/Context;)V

    .line 154
    iget-object p1, p0, Lcom/android/launcher3/ad;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/android/launcher3/ba$e;->notification_badging_enabled:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 155
    iput-object p1, p0, Lcom/android/launcher3/ad;->BI:Lcom/android/launcher3/util/z;

    goto :goto_0

    .line 158
    :cond_0
    new-instance p1, Lcom/android/launcher3/ad$2;

    iget-object v0, p0, Lcom/android/launcher3/ad;->mContext:Landroid/content/Context;

    .line 159
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Lcom/android/launcher3/ad$2;-><init>(Lcom/android/launcher3/ad;Landroid/content/ContentResolver;)V

    iput-object p1, p0, Lcom/android/launcher3/ad;->BI:Lcom/android/launcher3/util/z;

    .line 168
    iget-object p1, p0, Lcom/android/launcher3/ad;->BI:Lcom/android/launcher3/util/z;

    const-string v0, "notification_badging"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Lcom/android/launcher3/util/z;->b(Ljava/lang/String;[Ljava/lang/String;)V

    .line 171
    :goto_0
    new-instance p1, Ldef/azr;

    invoke-direct {p1}, Ldef/azr;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/ad;->BJ:Ldef/azr;

    .line 172
    invoke-static {}, Ldef/bfc;->atp()Ldef/bfc;

    move-result-object p1

    iget-object v0, p0, Lcom/android/launcher3/ad;->BJ:Ldef/azr;

    invoke-virtual {p1, v0}, Ldef/bfc;->a(Ldef/bfc$a;)V

    const-string p1, "MimikkoLauncher"

    const-string v0, "end LauncherAppState"

    .line 173
    invoke-static {p1, v0}, Ldef/bjm;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 112
    :cond_1
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Initializing LauncherAppState in the absence of LauncherProvider"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static T(Landroid/content/Context;)Lcom/android/launcher3/ad;
    .locals 2

    .line 71
    sget-object v0, Lcom/android/launcher3/ad;->BD:Lcom/android/launcher3/ad;

    if-nez v0, :cond_1

    .line 72
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 73
    new-instance v0, Lcom/android/launcher3/ad;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/launcher3/ad;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/android/launcher3/ad;->BD:Lcom/android/launcher3/ad;

    goto :goto_0

    .line 76
    :cond_0
    :try_start_0
    new-instance v0, Lcom/android/launcher3/ap;

    invoke-direct {v0}, Lcom/android/launcher3/ap;-><init>()V

    new-instance v1, Lcom/android/launcher3/ad$1;

    invoke-direct {v1, p0}, Lcom/android/launcher3/ad$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ap;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p0

    .line 81
    invoke-interface {p0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/launcher3/ad;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 83
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 87
    :cond_1
    :goto_0
    sget-object p0, Lcom/android/launcher3/ad;->BD:Lcom/android/launcher3/ad;

    return-object p0
.end method

.method public static U(Landroid/content/Context;)Lcom/android/launcher3/y;
    .locals 0

    .line 221
    invoke-static {p0}, Lcom/android/launcher3/ad;->T(Landroid/content/Context;)Lcom/android/launcher3/ad;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/launcher3/ad;->kA()Lcom/android/launcher3/y;

    move-result-object p0

    return-object p0
.end method

.method private static V(Landroid/content/Context;)Lcom/android/launcher3/LauncherProvider;
    .locals 2

    .line 234
    sget-boolean v0, Lcom/android/launcher3/bf;->Js:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 235
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Lcom/android/launcher3/LauncherProvider;->AUTHORITY:Ljava/lang/String;

    .line 236
    invoke-virtual {p0, v0}, Landroid/content/ContentResolver;->acquireContentProviderClient(Ljava/lang/String;)Landroid/content/ContentProviderClient;

    move-result-object p0

    .line 237
    :try_start_0
    invoke-virtual {p0}, Landroid/content/ContentProviderClient;->getLocalContentProvider()Landroid/content/ContentProvider;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/LauncherProvider;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    .line 238
    invoke-virtual {p0}, Landroid/content/ContentProviderClient;->close()V

    :cond_0
    return-object v0

    :catchall_0
    move-exception v0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object v1, v0

    .line 235
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    if-eqz p0, :cond_2

    if-eqz v1, :cond_1

    .line 238
    :try_start_2
    invoke-virtual {p0}, Landroid/content/ContentProviderClient;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception p0

    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Landroid/content/ContentProviderClient;->close()V

    :cond_2
    :goto_1
    throw v0

    .line 243
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Lcom/android/launcher3/LauncherProvider;->AUTHORITY:Ljava/lang/String;

    .line 244
    invoke-virtual {p0, v0}, Landroid/content/ContentResolver;->acquireContentProviderClient(Ljava/lang/String;)Landroid/content/ContentProviderClient;

    move-result-object p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 245
    :try_start_4
    invoke-virtual {p0}, Landroid/content/ContentProviderClient;->getLocalContentProvider()Landroid/content/ContentProvider;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/LauncherProvider;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz p0, :cond_4

    .line 248
    invoke-virtual {p0}, Landroid/content/ContentProviderClient;->release()Z

    :cond_4
    return-object v0

    :catchall_1
    move-exception v0

    move-object v1, p0

    goto :goto_2

    :catchall_2
    move-exception v0

    :goto_2
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Landroid/content/ContentProviderClient;->release()Z

    .line 250
    :cond_5
    throw v0
.end method

.method static synthetic a(Lcom/android/launcher3/ad;)Landroid/content/Context;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/android/launcher3/ad;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method public static kB()Lcom/android/launcher3/y;
    .locals 1
    .annotation build Lio/reactivex/annotations/NonNull;
    .end annotation

    .line 226
    invoke-static {}, Lcom/android/launcher3/ad;->kv()Lcom/android/launcher3/ad;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 227
    invoke-static {}, Lcom/android/launcher3/ad;->kv()Lcom/android/launcher3/ad;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/ad;->U(Landroid/content/Context;)Lcom/android/launcher3/y;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static ku()Lcom/android/launcher3/ad;
    .locals 1

    .line 93
    sget-object v0, Lcom/android/launcher3/ad;->BD:Lcom/android/launcher3/ad;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 96
    :cond_0
    sget-object v0, Lcom/android/launcher3/ad;->BD:Lcom/android/launcher3/ad;

    return-object v0
.end method

.method public static kv()Lcom/android/launcher3/ad;
    .locals 1

    .line 102
    sget-object v0, Lcom/android/launcher3/ad;->BD:Lcom/android/launcher3/ad;

    return-object v0
.end method


# virtual methods
.method d(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/LauncherModel;
    .locals 1

    .line 190
    iget-object v0, p0, Lcom/android/launcher3/ad;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/launcher3/ad;->V(Landroid/content/Context;)Lcom/android/launcher3/LauncherProvider;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/launcher3/LauncherProvider;->a(Lcom/android/launcher3/aj;)V

    .line 191
    iget-object v0, p0, Lcom/android/launcher3/ad;->BE:Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->a(Lcom/android/launcher3/LauncherModel$b;)V

    .line 192
    iget-object p1, p0, Lcom/android/launcher3/ad;->BE:Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    return-object p1
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 106
    iget-object v0, p0, Lcom/android/launcher3/ad;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public iB()V
    .locals 1

    .line 265
    iget-object v0, p0, Lcom/android/launcher3/ad;->pk:Lcom/android/launcher3/t;

    if-eqz v0, :cond_0

    .line 266
    iget-object v0, p0, Lcom/android/launcher3/ad;->pk:Lcom/android/launcher3/t;

    invoke-virtual {v0}, Lcom/android/launcher3/t;->iB()V

    .line 268
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/ad;->BG:Lcom/android/launcher3/bh;

    if-eqz v0, :cond_1

    .line 269
    iget-object v0, p0, Lcom/android/launcher3/ad;->BG:Lcom/android/launcher3/bh;

    invoke-virtual {v0}, Lcom/android/launcher3/bh;->iB()V

    :cond_1
    return-void
.end method

.method public kA()Lcom/android/launcher3/y;
    .locals 1

    .line 214
    iget-object v0, p0, Lcom/android/launcher3/ad;->BH:Lcom/android/launcher3/y;

    return-object v0
.end method

.method public declared-synchronized kC()V
    .locals 2

    monitor-enter p0

    :try_start_0
    const-string v0, "initXThemeAgent"

    .line 257
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 258
    iget-object v0, p0, Lcom/android/launcher3/ad;->BJ:Ldef/azr;

    invoke-virtual {p0}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/azr;->eE(Landroid/content/Context;)V

    .line 259
    iget-object v0, p0, Lcom/android/launcher3/ad;->BE:Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    invoke-static {v0}, Ldef/azs;->a(Ldef/azq;)V

    const-string v0, "initXThemeAgent"

    .line 260
    invoke-static {v0}, Ldef/bhr;->end(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 261
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 256
    monitor-exit p0

    throw v0
.end method

.method public kD()Ldef/azr;
    .locals 1

    .line 274
    iget-object v0, p0, Lcom/android/launcher3/ad;->BJ:Ldef/azr;

    return-object v0
.end method

.method public kw()Lcom/android/launcher3/t;
    .locals 1

    .line 196
    iget-object v0, p0, Lcom/android/launcher3/ad;->pk:Lcom/android/launcher3/t;

    return-object v0
.end method

.method public kx()Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;
    .locals 1

    .line 201
    iget-object v0, p0, Lcom/android/launcher3/ad;->BE:Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    return-object v0
.end method

.method public ky()Lcom/mimikko/mimikkoui/launcher3/customization/model/a;
    .locals 1

    .line 205
    iget-object v0, p0, Lcom/android/launcher3/ad;->BF:Lcom/mimikko/mimikkoui/launcher3/customization/model/a;

    return-object v0
.end method

.method public kz()Lcom/android/launcher3/bh;
    .locals 1

    .line 210
    iget-object v0, p0, Lcom/android/launcher3/ad;->BG:Lcom/android/launcher3/bh;

    return-object v0
.end method

.method public onTerminate()V
    .locals 2

    .line 180
    iget-object v0, p0, Lcom/android/launcher3/ad;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/launcher3/ad;->BE:Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 181
    iget-object v0, p0, Lcom/android/launcher3/ad;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/launcher3/compat/i;->an(Landroid/content/Context;)Lcom/android/launcher3/compat/i;

    move-result-object v0

    .line 182
    iget-object v1, p0, Lcom/android/launcher3/ad;->BE:Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/compat/i;->b(Lcom/android/launcher3/compat/i$a;)V

    .line 183
    iget-object v0, p0, Lcom/android/launcher3/ad;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/launcher3/compat/m;->ao(Landroid/content/Context;)Lcom/android/launcher3/compat/m;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/compat/m;->onStop()V

    .line 184
    iget-object v0, p0, Lcom/android/launcher3/ad;->BI:Lcom/android/launcher3/util/z;

    if-eqz v0, :cond_0

    .line 185
    iget-object v0, p0, Lcom/android/launcher3/ad;->BI:Lcom/android/launcher3/util/z;

    invoke-interface {v0}, Lcom/android/launcher3/util/z;->unregister()V

    :cond_0
    return-void
.end method

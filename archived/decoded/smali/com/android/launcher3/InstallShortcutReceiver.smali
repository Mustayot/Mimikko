.class public Lcom/android/launcher3/InstallShortcutReceiver;
.super Landroid/content/BroadcastReceiver;
.source "InstallShortcutReceiver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/InstallShortcutReceiver$b;,
        Lcom/android/launcher3/InstallShortcutReceiver$a;,
        Lcom/android/launcher3/InstallShortcutReceiver$c;
    }
.end annotation


# static fields
.field private static final ACTION_INSTALL_SHORTCUT:Ljava/lang/String; = "com.android.launcher.action.INSTALL_SHORTCUT"

.field private static final DBG:Z = false

.field private static final ICON_KEY:Ljava/lang/String; = "icon"

.field private static final NAME_KEY:Ljava/lang/String; = "name"

.field private static final TAG:Ljava/lang/String; = "InstallShortcutReceiver"

.field private static final sLock:Ljava/lang/Object;

.field public static final xV:I = 0x1

.field public static final xW:I = 0x2

.field public static final xX:I = 0x4

.field public static final xY:I = 0x4

.field private static xZ:I = 0x0

.field private static final ya:Ljava/lang/String; = "intent.launch"

.field private static final yb:Ljava/lang/String; = "iconResource"

.field private static final yc:Ljava/lang/String; = "iconResourcePackage"

.field private static final yd:Ljava/lang/String; = "isAppShortcut"

.field private static final ye:Ljava/lang/String; = "isDeepShortcut"

.field private static final yf:Ljava/lang/String; = "isAppWidget"

.field private static final yg:Ljava/lang/String; = "userHandle"

.field private static final yh:Ljava/lang/String; = "apps_to_install"

.field public static final yi:I = 0x1c2

.field public static final yj:I = 0x55


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 97
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/launcher3/InstallShortcutReceiver;->sLock:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 63
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private static M(Landroid/content/Context;)Ljava/util/ArrayList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/InstallShortcutReceiver$c;",
            ">;"
        }
    .end annotation

    .line 147
    invoke-static {p0}, Lcom/android/launcher3/bf;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 148
    sget-object v1, Lcom/android/launcher3/InstallShortcutReceiver;->sLock:Ljava/lang/Object;

    monitor-enter v1

    .line 149
    :try_start_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const-string v3, "apps_to_install"

    const/4 v4, 0x0

    .line 150
    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    if-nez v3, :cond_0

    .line 153
    monitor-exit v1

    return-object v2

    .line 155
    :cond_0
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 156
    invoke-static {v4, p0}, Lcom/android/launcher3/InstallShortcutReceiver;->b(Ljava/lang/String;Landroid/content/Context;)Lcom/android/launcher3/InstallShortcutReceiver$c;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 158
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 161
    :cond_2
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "apps_to_install"

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    invoke-interface {p0, v0, v3}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 162
    monitor-exit v1

    return-object v2

    :catchall_0
    move-exception p0

    .line 163
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static N(Landroid/content/Context;)Ljava/util/HashSet;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/HashSet<",
            "Lcom/android/launcher3/shortcuts/f;",
            ">;"
        }
    .end annotation

    .line 244
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 246
    invoke-static {p0}, Lcom/android/launcher3/bf;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "apps_to_install"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    .line 247
    invoke-static {v1}, Lcom/android/launcher3/bf;->a(Ljava/util/Collection;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v0

    .line 251
    :cond_0
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 253
    :try_start_0
    new-instance v4, Lcom/android/launcher3/InstallShortcutReceiver$a;

    invoke-direct {v4, v2, p0, v3}, Lcom/android/launcher3/InstallShortcutReceiver$a;-><init>(Ljava/lang/String;Landroid/content/Context;Lcom/android/launcher3/InstallShortcutReceiver$1;)V

    const-string v2, "isDeepShortcut"

    .line 254
    invoke-virtual {v4, v2}, Lcom/android/launcher3/InstallShortcutReceiver$a;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 255
    iget-object v2, v4, Lcom/android/launcher3/InstallShortcutReceiver$a;->yk:Landroid/content/Intent;

    iget-object v4, v4, Lcom/android/launcher3/InstallShortcutReceiver$a;->yl:Landroid/os/UserHandle;

    invoke-static {v2, v4}, Lcom/android/launcher3/shortcuts/f;->c(Landroid/content/Intent;Landroid/os/UserHandle;)Lcom/android/launcher3/shortcuts/f;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    const-string v4, "InstallShortcutReceiver"

    .line 258
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Exception reading shortcut to add: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method static O(Landroid/content/Context;)V
    .locals 3

    .line 279
    invoke-static {p0}, Lcom/android/launcher3/ad;->T(Landroid/content/Context;)Lcom/android/launcher3/ad;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/ad;->kx()Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    move-result-object v0

    .line 280
    invoke-virtual {v0}, Lcom/android/launcher3/LauncherModel;->le()Lcom/android/launcher3/LauncherModel$b;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 281
    :goto_0
    sget v2, Lcom/android/launcher3/InstallShortcutReceiver;->xZ:I

    if-nez v2, :cond_3

    if-eqz v1, :cond_1

    goto :goto_1

    .line 285
    :cond_1
    invoke-static {p0}, Lcom/android/launcher3/InstallShortcutReceiver;->M(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v1

    .line 286
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 287
    new-instance v2, Lcom/android/launcher3/InstallShortcutReceiver$b;

    .line 288
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v2, p0, v1}, Lcom/android/launcher3/InstallShortcutReceiver$b;-><init>(Landroid/content/Context;Ljava/util/ArrayList;)V

    .line 287
    invoke-virtual {v0, v2}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/util/w;)V

    :cond_2
    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method public static W(I)V
    .locals 1

    .line 271
    sget v0, Lcom/android/launcher3/InstallShortcutReceiver;->xZ:I

    or-int/2addr p0, v0

    sput p0, Lcom/android/launcher3/InstallShortcutReceiver;->xZ:I

    return-void
.end method

.method private static a(Lcom/android/launcher3/InstallShortcutReceiver$c;)Lcom/android/launcher3/InstallShortcutReceiver$c;
    .locals 3

    .line 594
    invoke-virtual {p0}, Lcom/android/launcher3/InstallShortcutReceiver$c;->iK()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 598
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yr:Landroid/content/Intent;

    invoke-static {v0}, Lcom/android/launcher3/bf;->e(Landroid/content/Intent;)Z

    move-result v0

    if-nez v0, :cond_1

    return-object p0

    .line 602
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/launcher3/compat/i;->an(Landroid/content/Context;)Lcom/android/launcher3/compat/i;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yr:Landroid/content/Intent;

    iget-object v2, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yl:Landroid/os/UserHandle;

    .line 603
    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/compat/i;->b(Landroid/content/Intent;Landroid/os/UserHandle;)Lcom/android/launcher3/compat/f;

    move-result-object v0

    if-nez v0, :cond_2

    return-object p0

    .line 608
    :cond_2
    new-instance v1, Lcom/android/launcher3/InstallShortcutReceiver$c;

    iget-object p0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->mContext:Landroid/content/Context;

    invoke-direct {v1, v0, p0}, Lcom/android/launcher3/InstallShortcutReceiver$c;-><init>(Lcom/android/launcher3/compat/f;Landroid/content/Context;)V

    return-object v1
.end method

.method private static a(Landroid/content/Intent;Lcom/android/launcher3/ad;)Lcom/android/launcher3/bb;
    .locals 5

    const-string v0, "android.intent.extra.shortcut.INTENT"

    .line 648
    invoke-virtual {p0, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/content/Intent;

    const-string v1, "android.intent.extra.shortcut.NAME"

    .line 649
    invoke-virtual {p0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.extra.shortcut.ICON"

    .line 650
    invoke-virtual {p0, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    if-nez v0, :cond_0

    const-string p0, "InstallShortcutReceiver"

    const-string p1, "Can\'t construct ShorcutInfo with null intent"

    .line 654
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 658
    :cond_0
    invoke-virtual {p1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v1, v0}, Lcom/android/launcher3/bf;->a(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v1

    .line 660
    new-instance v3, Lcom/android/launcher3/bb;

    invoke-direct {v3}, Lcom/android/launcher3/bb;-><init>()V

    .line 664
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v4

    iput-object v4, v3, Lcom/android/launcher3/bb;->yl:Landroid/os/UserHandle;

    .line 666
    instance-of v4, v2, Landroid/graphics/Bitmap;

    if-eqz v4, :cond_1

    .line 667
    check-cast v2, Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/android/launcher3/graphics/LauncherIcons;->createIconBitmap(Landroid/graphics/Bitmap;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object p0

    iput-object p0, v3, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    goto :goto_0

    :cond_1
    const-string v2, "android.intent.extra.shortcut.ICON_RESOURCE"

    .line 669
    invoke-virtual {p0, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p0

    .line 670
    instance-of v2, p0, Landroid/content/Intent$ShortcutIconResource;

    if-eqz v2, :cond_2

    .line 671
    check-cast p0, Landroid/content/Intent$ShortcutIconResource;

    iput-object p0, v3, Lcom/android/launcher3/bb;->Iv:Landroid/content/Intent$ShortcutIconResource;

    .line 672
    iget-object p0, v3, Lcom/android/launcher3/bb;->Iv:Landroid/content/Intent$ShortcutIconResource;

    invoke-virtual {p1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/android/launcher3/graphics/LauncherIcons;->createIconBitmap(Landroid/content/Intent$ShortcutIconResource;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object p0

    iput-object p0, v3, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    .line 675
    :cond_2
    :goto_0
    iget-object p0, v3, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    if-nez p0, :cond_3

    .line 676
    invoke-virtual {p1}, Lcom/android/launcher3/ad;->kw()Lcom/android/launcher3/t;

    move-result-object p0

    iget-object v2, v3, Lcom/android/launcher3/bb;->yl:Landroid/os/UserHandle;

    invoke-virtual {p0, v2}, Lcom/android/launcher3/t;->b(Landroid/os/UserHandle;)Landroid/graphics/Bitmap;

    move-result-object p0

    iput-object p0, v3, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    .line 679
    :cond_3
    invoke-static {v1}, Lcom/android/launcher3/bf;->b(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v3, Lcom/android/launcher3/bb;->title:Ljava/lang/CharSequence;

    .line 680
    invoke-virtual {p1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/android/launcher3/compat/s;->ap(Landroid/content/Context;)Lcom/android/launcher3/compat/s;

    move-result-object p0

    iget-object p1, v3, Lcom/android/launcher3/bb;->title:Ljava/lang/CharSequence;

    iget-object v1, v3, Lcom/android/launcher3/bb;->yl:Landroid/os/UserHandle;

    .line 681
    invoke-virtual {p0, p1, v1}, Lcom/android/launcher3/compat/s;->a(Ljava/lang/CharSequence;Landroid/os/UserHandle;)Ljava/lang/CharSequence;

    move-result-object p0

    iput-object p0, v3, Lcom/android/launcher3/bb;->xC:Ljava/lang/CharSequence;

    .line 682
    iput-object v0, v3, Lcom/android/launcher3/bb;->intent:Landroid/content/Intent;

    return-object v3
.end method

.method public static a(Lcom/android/launcher3/compat/f;Landroid/content/Context;)Lcom/android/launcher3/bb;
    .locals 1

    .line 223
    new-instance v0, Lcom/android/launcher3/InstallShortcutReceiver$c;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/InstallShortcutReceiver$c;-><init>(Lcom/android/launcher3/compat/f;Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/android/launcher3/InstallShortcutReceiver$c;->iJ()Landroid/util/Pair;

    move-result-object p0

    iget-object p0, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p0, Lcom/android/launcher3/bb;

    return-object p0
.end method

.method static a(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 0

    if-nez p2, :cond_0

    .line 299
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 300
    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object p1

    .line 301
    invoke-virtual {p1, p0}, Landroid/content/pm/ActivityInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p2
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p0, ""

    return-object p0

    :cond_0
    :goto_0
    return-object p2
.end method

.method public static a(ILandroid/content/Context;)V
    .locals 1

    .line 274
    sget v0, Lcom/android/launcher3/InstallShortcutReceiver;->xZ:I

    xor-int/lit8 p0, p0, -0x1

    and-int/2addr p0, v0

    sput p0, Lcom/android/launcher3/InstallShortcutReceiver;->xZ:I

    .line 275
    invoke-static {p1}, Lcom/android/launcher3/InstallShortcutReceiver;->O(Landroid/content/Context;)V

    return-void
.end method

.method public static a(Landroid/appwidget/AppWidgetProviderInfo;ILandroid/content/Context;)V
    .locals 1

    .line 231
    new-instance v0, Lcom/android/launcher3/InstallShortcutReceiver$c;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/launcher3/InstallShortcutReceiver$c;-><init>(Landroid/appwidget/AppWidgetProviderInfo;ILandroid/content/Context;)V

    invoke-static {v0, p2}, Lcom/android/launcher3/InstallShortcutReceiver;->a(Lcom/android/launcher3/InstallShortcutReceiver$c;Landroid/content/Context;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/util/HashSet;Landroid/os/UserHandle;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/os/UserHandle;",
            ")V"
        }
    .end annotation

    .line 114
    invoke-virtual {p1}, Ljava/util/HashSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 117
    :cond_0
    invoke-static {p0}, Lcom/android/launcher3/bf;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 118
    sget-object v1, Lcom/android/launcher3/InstallShortcutReceiver;->sLock:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    const-string v2, "apps_to_install"

    const/4 v3, 0x0

    .line 119
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    .line 124
    invoke-static {v2}, Lcom/android/launcher3/bf;->a(Ljava/util/Collection;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 125
    monitor-exit v1

    return-void

    .line 127
    :cond_1
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 128
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 129
    :cond_2
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 130
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 132
    :try_start_1
    new-instance v6, Lcom/android/launcher3/InstallShortcutReceiver$a;

    invoke-direct {v6, v5, p0, v3}, Lcom/android/launcher3/InstallShortcutReceiver$a;-><init>(Ljava/lang/String;Landroid/content/Context;Lcom/android/launcher3/InstallShortcutReceiver$1;)V

    .line 133
    iget-object v5, v6, Lcom/android/launcher3/InstallShortcutReceiver$a;->yk:Landroid/content/Intent;

    invoke-static {v5}, Lcom/android/launcher3/InstallShortcutReceiver;->c(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    iget-object v5, v6, Lcom/android/launcher3/InstallShortcutReceiver$a;->yl:Landroid/os/UserHandle;

    .line 134
    invoke-virtual {p2, v5}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 135
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/net/URISyntaxException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v5

    :try_start_2
    const-string v6, "InstallShortcutReceiver"

    .line 138
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Exception reading shortcut to add: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 142
    :cond_3
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "apps_to_install"

    invoke-interface {p0, p1, v4}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 143
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method private static a(Landroid/content/SharedPreferences;Lcom/android/launcher3/InstallShortcutReceiver$c;)V
    .locals 3

    .line 101
    sget-object v0, Lcom/android/launcher3/InstallShortcutReceiver;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 102
    :try_start_0
    invoke-virtual {p1}, Lcom/android/launcher3/InstallShortcutReceiver$c;->iI()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    const-string v1, "apps_to_install"

    const/4 v2, 0x0

    .line 104
    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 105
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/util/HashSet;

    const/4 v1, 0x1

    invoke-direct {v2, v1}, Ljava/util/HashSet;-><init>(I)V

    .line 106
    :goto_0
    invoke-interface {v2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 107
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "apps_to_install"

    invoke-interface {p0, p1, v2}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 109
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static a(Lcom/android/launcher3/InstallShortcutReceiver$c;Landroid/content/Context;)V
    .locals 1

    .line 266
    invoke-static {p1}, Lcom/android/launcher3/bf;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/android/launcher3/InstallShortcutReceiver;->a(Landroid/content/SharedPreferences;Lcom/android/launcher3/InstallShortcutReceiver$c;)V

    .line 267
    invoke-static {p1}, Lcom/android/launcher3/InstallShortcutReceiver;->O(Landroid/content/Context;)V

    return-void
.end method

.method public static a(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;)V
    .locals 1

    .line 227
    new-instance v0, Lcom/android/launcher3/InstallShortcutReceiver$c;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/InstallShortcutReceiver$c;-><init>(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;)V

    invoke-static {v0, p1}, Lcom/android/launcher3/InstallShortcutReceiver;->a(Lcom/android/launcher3/InstallShortcutReceiver$c;Landroid/content/Context;)V

    return-void
.end method

.method private static a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/Class;)Z
    .locals 0

    .line 190
    invoke-virtual {p0, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 191
    invoke-virtual {p2, p0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static b(Ljava/lang/String;Landroid/content/Context;)Lcom/android/launcher3/InstallShortcutReceiver$c;
    .locals 7

    const/4 v0, 0x0

    .line 516
    :try_start_0
    new-instance v1, Lcom/android/launcher3/InstallShortcutReceiver$a;

    invoke-direct {v1, p0, p1, v0}, Lcom/android/launcher3/InstallShortcutReceiver$a;-><init>(Ljava/lang/String;Landroid/content/Context;Lcom/android/launcher3/InstallShortcutReceiver$1;)V

    const-string p0, "isAppShortcut"

    .line 517
    invoke-virtual {v1, p0}, Lcom/android/launcher3/InstallShortcutReceiver$a;->optBoolean(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 518
    invoke-static {p1}, Lcom/android/launcher3/compat/i;->an(Landroid/content/Context;)Lcom/android/launcher3/compat/i;

    move-result-object p0

    iget-object v2, v1, Lcom/android/launcher3/InstallShortcutReceiver$a;->yk:Landroid/content/Intent;

    iget-object v1, v1, Lcom/android/launcher3/InstallShortcutReceiver$a;->yl:Landroid/os/UserHandle;

    .line 519
    invoke-virtual {p0, v2, v1}, Lcom/android/launcher3/compat/i;->b(Landroid/content/Intent;Landroid/os/UserHandle;)Lcom/android/launcher3/compat/f;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    .line 520
    :cond_0
    new-instance v1, Lcom/android/launcher3/InstallShortcutReceiver$c;

    invoke-direct {v1, p0, p1}, Lcom/android/launcher3/InstallShortcutReceiver$c;-><init>(Lcom/android/launcher3/compat/f;Landroid/content/Context;)V

    move-object v0, v1

    :goto_0
    return-object v0

    :cond_1
    const-string p0, "isDeepShortcut"

    .line 521
    invoke-virtual {v1, p0}, Lcom/android/launcher3/InstallShortcutReceiver$a;->optBoolean(Ljava/lang/String;)Z

    move-result p0

    const/4 v2, 0x0

    if-eqz p0, :cond_3

    .line 522
    invoke-static {p1}, Lcom/android/launcher3/shortcuts/a;->aM(Landroid/content/Context;)Lcom/android/launcher3/shortcuts/a;

    move-result-object p0

    .line 523
    iget-object v3, v1, Lcom/android/launcher3/InstallShortcutReceiver$a;->yk:Landroid/content/Intent;

    .line 524
    invoke-virtual {v3}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    iget-object v5, v1, Lcom/android/launcher3/InstallShortcutReceiver$a;->yk:Landroid/content/Intent;

    const-string v6, "shortcut_id"

    .line 525
    invoke-virtual {v5, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v2

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    iget-object v1, v1, Lcom/android/launcher3/InstallShortcutReceiver$a;->yl:Landroid/os/UserHandle;

    .line 523
    invoke-virtual {p0, v3, v4, v1}, Lcom/android/launcher3/shortcuts/a;->b(Ljava/lang/String;Ljava/util/List;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object p0

    .line 528
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    return-object v0

    .line 531
    :cond_2
    new-instance v1, Lcom/android/launcher3/InstallShortcutReceiver$c;

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/launcher3/shortcuts/e;

    invoke-direct {v1, p0, p1}, Lcom/android/launcher3/InstallShortcutReceiver$c;-><init>(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;)V

    return-object v1

    :cond_3
    const-string p0, "isAppWidget"

    .line 533
    invoke-virtual {v1, p0}, Lcom/android/launcher3/InstallShortcutReceiver$a;->optBoolean(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_6

    .line 534
    iget-object p0, v1, Lcom/android/launcher3/InstallShortcutReceiver$a;->yk:Landroid/content/Intent;

    const-string v3, "appWidgetId"

    .line 535
    invoke-virtual {p0, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p0

    .line 536
    invoke-static {p1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v2

    .line 537
    invoke-virtual {v2, p0}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 538
    iget-object v3, v2, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    iget-object v4, v1, Lcom/android/launcher3/InstallShortcutReceiver$a;->yk:Landroid/content/Intent;

    invoke-virtual {v4}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 539
    invoke-virtual {v2}, Landroid/appwidget/AppWidgetProviderInfo;->getProfile()Landroid/os/UserHandle;

    move-result-object v3

    iget-object v1, v1, Lcom/android/launcher3/InstallShortcutReceiver$a;->yl:Landroid/os/UserHandle;

    invoke-virtual {v3, v1}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_1

    .line 542
    :cond_4
    new-instance v1, Lcom/android/launcher3/InstallShortcutReceiver$c;

    invoke-direct {v1, v2, p0, p1}, Lcom/android/launcher3/InstallShortcutReceiver$c;-><init>(Landroid/appwidget/AppWidgetProviderInfo;ILandroid/content/Context;)V

    return-object v1

    :cond_5
    :goto_1
    return-object v0

    .line 545
    :cond_6
    new-instance p0, Landroid/content/Intent;

    invoke-direct {p0}, Landroid/content/Intent;-><init>()V

    const-string v3, "android.intent.extra.shortcut.INTENT"

    .line 546
    iget-object v4, v1, Lcom/android/launcher3/InstallShortcutReceiver$a;->yk:Landroid/content/Intent;

    invoke-virtual {p0, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v3, "android.intent.extra.shortcut.NAME"

    const-string v4, "name"

    .line 547
    invoke-virtual {v1, v4}, Lcom/android/launcher3/InstallShortcutReceiver$a;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v3, "icon"

    .line 549
    invoke-virtual {v1, v3}, Lcom/android/launcher3/InstallShortcutReceiver$a;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "iconResource"

    .line 550
    invoke-virtual {v1, v4}, Lcom/android/launcher3/InstallShortcutReceiver$a;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "iconResourcePackage"

    .line 551
    invoke-virtual {v1, v5}, Lcom/android/launcher3/InstallShortcutReceiver$a;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v3, :cond_7

    .line 552
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_7

    .line 553
    invoke-static {v3, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    .line 554
    array-length v4, v3

    invoke-static {v3, v2, v4}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v2

    const-string v3, "android.intent.extra.shortcut.ICON"

    .line 555
    invoke-virtual {p0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    goto :goto_2

    :cond_7
    if-eqz v4, :cond_8

    .line 556
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_8

    .line 557
    new-instance v2, Landroid/content/Intent$ShortcutIconResource;

    invoke-direct {v2}, Landroid/content/Intent$ShortcutIconResource;-><init>()V

    .line 559
    iput-object v4, v2, Landroid/content/Intent$ShortcutIconResource;->resourceName:Ljava/lang/String;

    .line 560
    iput-object v5, v2, Landroid/content/Intent$ShortcutIconResource;->packageName:Ljava/lang/String;

    const-string v3, "android.intent.extra.shortcut.ICON_RESOURCE"

    .line 561
    invoke-virtual {p0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 564
    :cond_8
    :goto_2
    new-instance v2, Lcom/android/launcher3/InstallShortcutReceiver$c;

    iget-object v1, v1, Lcom/android/launcher3/InstallShortcutReceiver$a;->yl:Landroid/os/UserHandle;

    invoke-direct {v2, p0, v1, p1}, Lcom/android/launcher3/InstallShortcutReceiver$c;-><init>(Landroid/content/Intent;Landroid/os/UserHandle;Landroid/content/Context;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    :catch_0
    move-exception p0

    const-string p1, "InstallShortcutReceiver"

    .line 566
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Exception reading shortcut to add: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method static synthetic b(Landroid/content/Intent;Lcom/android/launcher3/ad;)Lcom/android/launcher3/bb;
    .locals 0

    .line 63
    invoke-static {p0, p1}, Lcom/android/launcher3/InstallShortcutReceiver;->a(Landroid/content/Intent;Lcom/android/launcher3/ad;)Lcom/android/launcher3/bb;

    move-result-object p0

    return-object p0
.end method

.method public static b(Lcom/android/launcher3/compat/f;Landroid/content/Context;)V
    .locals 1

    .line 236
    new-instance v0, Lcom/android/launcher3/InstallShortcutReceiver$c;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/InstallShortcutReceiver$c;-><init>(Lcom/android/launcher3/compat/f;Landroid/content/Context;)V

    invoke-static {v0, p1}, Lcom/android/launcher3/InstallShortcutReceiver;->a(Lcom/android/launcher3/InstallShortcutReceiver$c;Landroid/content/Context;)V

    return-void
.end method

.method private static c(Landroid/content/Intent;)Ljava/lang/String;
    .locals 1

    .line 510
    invoke-virtual {p0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    if-nez v0, :cond_0

    .line 511
    invoke-virtual {p0}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static d(Landroid/content/Context;Landroid/content/Intent;)Lcom/android/launcher3/InstallShortcutReceiver$c;
    .locals 3

    const-string v0, "android.intent.extra.shortcut.INTENT"

    .line 198
    const-class v1, Landroid/content/Intent;

    invoke-static {p1, v0, v1}, Lcom/android/launcher3/InstallShortcutReceiver;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/Class;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    const-string v0, "android.intent.extra.shortcut.ICON_RESOURCE"

    const-class v2, Landroid/content/Intent$ShortcutIconResource;

    .line 199
    invoke-static {p1, v0, v2}, Lcom/android/launcher3/InstallShortcutReceiver;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "android.intent.extra.shortcut.ICON"

    const-class v2, Landroid/graphics/Bitmap;

    .line 201
    invoke-static {p1, v0, v2}, Lcom/android/launcher3/InstallShortcutReceiver;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/Class;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 207
    :cond_0
    new-instance v0, Lcom/android/launcher3/InstallShortcutReceiver$c;

    .line 208
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v2

    invoke-direct {v0, p1, v2, p0}, Lcom/android/launcher3/InstallShortcutReceiver$c;-><init>(Landroid/content/Intent;Landroid/os/UserHandle;Landroid/content/Context;)V

    .line 209
    iget-object p0, v0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yr:Landroid/content/Intent;

    if-eqz p0, :cond_2

    iget-object p0, v0, Lcom/android/launcher3/InstallShortcutReceiver$c;->label:Ljava/lang/String;

    if-nez p0, :cond_1

    goto :goto_0

    .line 214
    :cond_1
    invoke-static {v0}, Lcom/android/launcher3/InstallShortcutReceiver;->a(Lcom/android/launcher3/InstallShortcutReceiver$c;)Lcom/android/launcher3/InstallShortcutReceiver$c;

    move-result-object p0

    return-object p0

    :cond_2
    :goto_0
    return-object v1

    :cond_3
    :goto_1
    return-object v1
.end method

.method static synthetic d(Landroid/content/Intent;)Ljava/lang/String;
    .locals 0

    .line 63
    invoke-static {p0}, Lcom/android/launcher3/InstallShortcutReceiver;->c(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static e(Landroid/content/Context;Landroid/content/Intent;)Lcom/android/launcher3/bb;
    .locals 0

    .line 218
    invoke-static {p0, p1}, Lcom/android/launcher3/InstallShortcutReceiver;->d(Landroid/content/Context;Landroid/content/Intent;)Lcom/android/launcher3/InstallShortcutReceiver$c;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 219
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/InstallShortcutReceiver$c;->iJ()Landroid/util/Pair;

    move-result-object p0

    iget-object p0, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p0, Lcom/android/launcher3/bb;

    :goto_0
    return-object p0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    const-string v0, "com.android.launcher.action.INSTALL_SHORTCUT"

    .line 168
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 171
    :cond_0
    invoke-static {p1, p2}, Lcom/android/launcher3/InstallShortcutReceiver;->d(Landroid/content/Context;Landroid/content/Intent;)Lcom/android/launcher3/InstallShortcutReceiver$c;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 173
    invoke-virtual {p2}, Lcom/android/launcher3/InstallShortcutReceiver$c;->iK()Z

    move-result v0

    if-nez v0, :cond_1

    .line 175
    new-instance v0, Lcom/android/launcher3/util/t;

    invoke-direct {v0, p1}, Lcom/android/launcher3/util/t;-><init>(Landroid/content/Context;)V

    iget-object v1, p2, Lcom/android/launcher3/InstallShortcutReceiver$c;->yr:Landroid/content/Intent;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/util/t;->b(Landroid/content/Intent;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string p1, "InstallShortcutReceiver"

    .line 178
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Ignoring malicious intent "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p2, Lcom/android/launcher3/InstallShortcutReceiver$c;->yr:Landroid/content/Intent;

    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 182
    :cond_1
    invoke-static {p2, p1}, Lcom/android/launcher3/InstallShortcutReceiver;->a(Lcom/android/launcher3/InstallShortcutReceiver$c;Landroid/content/Context;)V

    :cond_2
    return-void
.end method

.class public Lcom/android/launcher3/LauncherModel;
.super Landroid/content/BroadcastReceiver;
.source "LauncherModel.java"

# interfaces
.implements Lcom/android/launcher3/compat/i$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/LauncherModel$d;,
        Lcom/android/launcher3/LauncherModel$a;,
        Lcom/android/launcher3/LauncherModel$c;,
        Lcom/android/launcher3/LauncherModel$b;
    }
.end annotation


# static fields
.field private static final CE:Z = false

.field static final CJ:Landroid/os/HandlerThread;

.field static final CK:Landroid/os/Handler;

.field public static final CO:Lcom/android/launcher3/model/c;

.field protected static final TAG:Ljava/lang/String; = "Launcher.Model"


# instance fields
.field protected final CF:Lcom/android/launcher3/ap;

.field protected final CG:Lcom/android/launcher3/ad;

.field protected CH:Lcom/android/launcher3/model/i;

.field CI:Z

.field private CL:Z

.field CM:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/android/launcher3/LauncherModel$b;",
            ">;"
        }
    .end annotation
.end field

.field public final CN:Lcom/android/launcher3/b;

.field private final CP:Ljava/lang/Runnable;

.field final mLock:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 110
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "launcher-loader"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/android/launcher3/LauncherModel;->CJ:Landroid/os/HandlerThread;

    .line 112
    sget-object v0, Lcom/android/launcher3/LauncherModel;->CJ:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 114
    new-instance v0, Landroid/os/Handler;

    sget-object v1, Lcom/android/launcher3/LauncherModel;->CJ:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/android/launcher3/LauncherModel;->CK:Landroid/os/Handler;

    .line 136
    new-instance v0, Lcom/android/launcher3/model/c;

    invoke-direct {v0}, Lcom/android/launcher3/model/c;-><init>()V

    sput-object v0, Lcom/android/launcher3/LauncherModel;->CO:Lcom/android/launcher3/model/c;

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/ad;Lcom/android/launcher3/t;Lcom/android/launcher3/d;)V
    .locals 1

    .line 183
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 103
    new-instance v0, Lcom/android/launcher3/ap;

    invoke-direct {v0}, Lcom/android/launcher3/ap;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/LauncherModel;->CF:Lcom/android/launcher3/ap;

    .line 105
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/LauncherModel;->mLock:Ljava/lang/Object;

    .line 139
    new-instance v0, Lcom/android/launcher3/LauncherModel$1;

    invoke-direct {v0, p0}, Lcom/android/launcher3/LauncherModel$1;-><init>(Lcom/android/launcher3/LauncherModel;)V

    iput-object v0, p0, Lcom/android/launcher3/LauncherModel;->CP:Ljava/lang/Runnable;

    .line 184
    iput-object p1, p0, Lcom/android/launcher3/LauncherModel;->CG:Lcom/android/launcher3/ad;

    .line 185
    new-instance p1, Lcom/mimikko/mimikkoui/launcher3/customization/b;

    invoke-direct {p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/b;-><init>(Lcom/android/launcher3/t;Lcom/android/launcher3/d;)V

    iput-object p1, p0, Lcom/android/launcher3/LauncherModel;->CN:Lcom/android/launcher3/b;

    return-void
.end method

.method public static Y(Landroid/content/Context;)Ljava/util/ArrayList;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 615
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 616
    sget-object v1, Lcom/android/launcher3/al$f;->CONTENT_URI:Landroid/net/Uri;

    const-string v5, "screenRank"

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 619
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    invoke-static {p0}, Ldef/hh;->c(Landroid/database/Cursor;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method private synthetic Z(Landroid/content/Context;)V
    .locals 3

    .line 490
    invoke-static {p1}, Lcom/android/launcher3/at;->aa(Landroid/content/Context;)Lcom/android/launcher3/bg;

    move-result-object p1

    const-string v0, "Launcher.Model"

    .line 491
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mayRefreshWallpaperColorMode: WallpaperPartMode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 492
    invoke-direct {p0, p1}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/bg;)V

    return-void
.end method

.method static a(JLcom/android/launcher3/aa;[Ljava/lang/StackTraceElement;)V
    .locals 6

    .line 227
    sget-object v0, Lcom/android/launcher3/LauncherModel;->CO:Lcom/android/launcher3/model/c;

    iget-object v0, v0, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    invoke-virtual {v0, p0, p1}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/launcher3/aa;

    if-eqz p0, :cond_4

    if-eq p2, p0, :cond_4

    .line 230
    instance-of p1, p0, Lcom/android/launcher3/bb;

    if-eqz p1, :cond_0

    instance-of p1, p2, Lcom/android/launcher3/bb;

    if-eqz p1, :cond_0

    .line 231
    move-object p1, p0

    check-cast p1, Lcom/android/launcher3/bb;

    .line 232
    move-object v0, p2

    check-cast v0, Lcom/android/launcher3/bb;

    .line 233
    iget-object v1, p1, Lcom/android/launcher3/bb;->title:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lcom/android/launcher3/bb;->title:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p1, Lcom/android/launcher3/bb;->intent:Landroid/content/Intent;

    iget-object v2, v0, Lcom/android/launcher3/bb;->intent:Landroid/content/Intent;

    .line 234
    invoke-virtual {v1, v2}, Landroid/content/Intent;->filterEquals(Landroid/content/Intent;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-wide v1, p1, Lcom/android/launcher3/bb;->id:J

    iget-wide v3, v0, Lcom/android/launcher3/bb;->id:J

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    iget v1, p1, Lcom/android/launcher3/bb;->ze:I

    iget v2, v0, Lcom/android/launcher3/bb;->ze:I

    if-ne v1, v2, :cond_0

    iget-wide v1, p1, Lcom/android/launcher3/bb;->tH:J

    iget-wide v3, v0, Lcom/android/launcher3/bb;->tH:J

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    iget-wide v1, p1, Lcom/android/launcher3/bb;->tG:J

    iget-wide v3, v0, Lcom/android/launcher3/bb;->tG:J

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    iget v1, p1, Lcom/android/launcher3/bb;->tN:I

    iget v2, v0, Lcom/android/launcher3/bb;->tN:I

    if-ne v1, v2, :cond_0

    iget v1, p1, Lcom/android/launcher3/bb;->tO:I

    iget v2, v0, Lcom/android/launcher3/bb;->tO:I

    if-ne v1, v2, :cond_0

    iget v1, p1, Lcom/android/launcher3/bb;->spanX:I

    iget v2, v0, Lcom/android/launcher3/bb;->spanX:I

    if-ne v1, v2, :cond_0

    iget p1, p1, Lcom/android/launcher3/bb;->spanY:I

    iget v0, v0, Lcom/android/launcher3/bb;->spanY:I

    if-ne p1, v0, :cond_0

    return-void

    .line 251
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "item: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lcom/android/launcher3/aa;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_1
    const-string p2, "null"

    :goto_0
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "modelItem: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p0, :cond_2

    .line 253
    invoke-virtual {p0}, Lcom/android/launcher3/aa;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_2
    const-string p0, "null"

    :goto_1
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "Error: ItemInfo passed to checkItemInfo doesn\'t match original"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 255
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    if-eqz p3, :cond_3

    .line 257
    invoke-virtual {p1, p3}, Ljava/lang/RuntimeException;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 259
    :cond_3
    throw p1

    :cond_4
    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/util/ArrayList;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .line 281
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 282
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 283
    sget-object p1, Lcom/android/launcher3/al$f;->CONTENT_URI:Landroid/net/Uri;

    .line 286
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 287
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 288
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-gez v6, :cond_0

    .line 290
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 294
    :cond_1
    new-instance v1, Lcom/android/launcher3/LauncherModel$3;

    invoke-direct {v1, p1, v0, p0}, Lcom/android/launcher3/LauncherModel$3;-><init>(Landroid/net/Uri;Ljava/util/ArrayList;Landroid/content/ContentResolver;)V

    .line 321
    invoke-static {v1}, Lcom/android/launcher3/LauncherModel;->h(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(Lcom/android/launcher3/bg;)V
    .locals 2
    .param p1    # Lcom/android/launcher3/bg;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/AnyThread;
    .end annotation

    .line 503
    iget-object v0, p0, Lcom/android/launcher3/LauncherModel;->CF:Lcom/android/launcher3/ap;

    new-instance v1, Lcom/android/launcher3/-$$Lambda$LauncherModel$0X_hCXEi_BvRJuX5biYe1yuubuE;

    invoke-direct {v1, p0, p1}, Lcom/android/launcher3/-$$Lambda$LauncherModel$0X_hCXEi_BvRJuX5biYe1yuubuE;-><init>(Lcom/android/launcher3/LauncherModel;Lcom/android/launcher3/bg;)V

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ap;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/android/launcher3/bb;)Z
    .locals 6

    .line 806
    iget v0, p1, Lcom/android/launcher3/bb;->ze:I

    const/4 v1, 0x0

    const/4 v2, 0x6

    if-eq v0, v2, :cond_0

    return v1

    .line 809
    :cond_0
    iget-object v0, p1, Lcom/android/launcher3/bb;->intent:Landroid/content/Intent;

    iget-object v2, p1, Lcom/android/launcher3/bb;->yl:Landroid/os/UserHandle;

    invoke-static {v0, v2}, Lcom/android/launcher3/shortcuts/f;->c(Landroid/content/Intent;Landroid/os/UserHandle;)Lcom/android/launcher3/shortcuts/f;

    move-result-object v0

    .line 810
    invoke-static {p0}, Lcom/android/launcher3/shortcuts/a;->aM(Landroid/content/Context;)Lcom/android/launcher3/shortcuts/a;

    move-result-object v2

    .line 811
    invoke-virtual {v2}, Lcom/android/launcher3/shortcuts/a;->sn()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 812
    iget-object v3, v0, Lcom/android/launcher3/shortcuts/f;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lcom/android/launcher3/shortcuts/f;->componentName:Landroid/content/ComponentName;

    .line 813
    invoke-virtual {v4}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lcom/android/launcher3/shortcuts/f;->yl:Landroid/os/UserHandle;

    .line 812
    invoke-virtual {v2, v3, v4, v5}, Lcom/android/launcher3/shortcuts/a;->a(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 814
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    .line 815
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/shortcuts/e;

    .line 816
    invoke-static {v3}, Lcom/android/launcher3/shortcuts/f;->a(Lcom/android/launcher3/shortcuts/e;)Lcom/android/launcher3/shortcuts/f;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/android/launcher3/shortcuts/f;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 817
    iget-object v0, p1, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    invoke-static {v3, p0, v0}, Lcom/android/launcher3/graphics/LauncherIcons;->createShortcutIcon(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p0

    iput-object p0, p1, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    const/4 p0, 0x1

    return p0

    :cond_2
    return v1
.end method

.method static synthetic a(Lcom/android/launcher3/LauncherModel;)Z
    .locals 0

    .line 98
    iget-boolean p0, p0, Lcom/android/launcher3/LauncherModel;->CL:Z

    return p0
.end method

.method static synthetic a(Lcom/android/launcher3/LauncherModel;Z)Z
    .locals 0

    .line 98
    iput-boolean p1, p0, Lcom/android/launcher3/LauncherModel;->CL:Z

    return p1
.end method

.method public static ae(I)V
    .locals 1

    .line 788
    sget-object v0, Lcom/android/launcher3/LauncherModel;->CJ:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getThreadId()I

    move-result v0

    invoke-static {v0, p0}, Landroid/os/Process;->setThreadPriority(II)V

    return-void
.end method

.method private static synthetic b(Landroid/content/Context;Z)V
    .locals 2

    const-string v0, "Launcher.Model"

    const-string v1, "startLauncher....."

    .line 455
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 456
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "android.intent.action.MAIN"

    .line 457
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    .line 458
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v1, "home_has_focus"

    .line 459
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 460
    invoke-static {p0, v0}, Lcom/mimikko/common/utils/b;->h(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method

.method private synthetic b(Lcom/android/launcher3/bg;)V
    .locals 1

    .line 504
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherModel;->le()Lcom/android/launcher3/LauncherModel$b;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 506
    invoke-interface {v0, p1}, Lcom/android/launcher3/LauncherModel$b;->a(Lcom/android/launcher3/bg;)V

    :cond_0
    return-void
.end method

.method static e(Lcom/android/launcher3/aa;)V
    .locals 4

    .line 264
    new-instance v0, Ljava/lang/Throwable;

    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    .line 265
    iget-wide v1, p0, Lcom/android/launcher3/aa;->id:J

    .line 266
    new-instance v3, Lcom/android/launcher3/LauncherModel$2;

    invoke-direct {v3, v1, v2, p0, v0}, Lcom/android/launcher3/LauncherModel$2;-><init>(JLcom/android/launcher3/aa;[Ljava/lang/StackTraceElement;)V

    .line 273
    invoke-static {v3}, Lcom/android/launcher3/LauncherModel;->h(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected static h(Ljava/lang/Runnable;)V
    .locals 2

    .line 191
    sget-object v0, Lcom/android/launcher3/LauncherModel;->CJ:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getThreadId()I

    move-result v0

    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 192
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 195
    :cond_0
    sget-object v0, Lcom/android/launcher3/LauncherModel;->CK:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method private kY()V
    .locals 5
    .annotation build Landroid/support/annotation/WorkerThread;
    .end annotation

    .line 470
    invoke-static {}, Ldef/bfl;->aty()Ldef/bfl;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/LauncherModel;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {v1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/bfl;->fN(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 471
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "Launcher.Model"

    .line 472
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onTimeChanged RefreshCalendar pkgs="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x2

    .line 474
    new-instance v2, Lcom/android/launcher3/model/m;

    invoke-static {}, Lcom/android/launcher3/compat/r;->oY()Landroid/os/UserHandle;

    move-result-object v3

    .line 475
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v4

    new-array v4, v4, [Ljava/lang/String;

    invoke-interface {v0, v4}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-direct {v2, v1, v3, v0}, Lcom/android/launcher3/model/m;-><init>(ILandroid/os/UserHandle;[Ljava/lang/String;)V

    .line 474
    invoke-virtual {p0, v2}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/LauncherModel$d;)V

    :cond_0
    return-void
.end method

.method public static synthetic lambda$0X_hCXEi_BvRJuX5biYe1yuubuE(Lcom/android/launcher3/LauncherModel;Lcom/android/launcher3/bg;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/launcher3/LauncherModel;->b(Lcom/android/launcher3/bg;)V

    return-void
.end method

.method public static synthetic lambda$Gq3azcjarl0EeN1dWJHCqyHebO4(Lcom/android/launcher3/LauncherModel;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/launcher3/LauncherModel;->Z(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic lambda$cYBxaxG5sv-I-ZCs0doKivdgkHc(Lcom/android/launcher3/LauncherModel;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/launcher3/LauncherModel;->lh()V

    return-void
.end method

.method public static synthetic lambda$utO0jGZaogfxboAxSqBspMgNR7c(Landroid/content/Context;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/android/launcher3/LauncherModel;->b(Landroid/content/Context;Z)V

    return-void
.end method

.method public static lf()Landroid/os/Looper;
    .locals 1

    .line 784
    sget-object v0, Lcom/android/launcher3/LauncherModel;->CJ:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lh()V
    .locals 0

    .line 442
    invoke-direct {p0}, Lcom/android/launcher3/LauncherModel;->kY()V

    return-void
.end method


# virtual methods
.method public X(Landroid/content/Context;)Z
    .locals 2

    const-string v0, "settings_key_enable_adaptation_light_wallpaper"

    const/4 v1, 0x0

    .line 482
    invoke-static {p1, v0, v1}, Lcom/mimikko/common/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    return v1

    .line 488
    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 489
    new-instance v0, Lcom/android/launcher3/-$$Lambda$LauncherModel$Gq3azcjarl0EeN1dWJHCqyHebO4;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/-$$Lambda$LauncherModel$Gq3azcjarl0EeN1dWJHCqyHebO4;-><init>(Lcom/android/launcher3/LauncherModel;Landroid/content/Context;)V

    invoke-static {v0}, Lcom/android/launcher3/LauncherModel;->h(Ljava/lang/Runnable;)V

    const/4 p1, 0x1

    return p1
.end method

.method public a(Lcom/android/launcher3/model/i;)Lcom/android/launcher3/LauncherModel$c;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/concurrent/CancellationException;
        }
    .end annotation

    .line 677
    new-instance v0, Lcom/android/launcher3/LauncherModel$c;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/android/launcher3/LauncherModel$c;-><init>(Lcom/android/launcher3/LauncherModel;Lcom/android/launcher3/model/i;Lcom/android/launcher3/LauncherModel$1;)V

    return-object v0
.end method

.method public varargs a(Landroid/os/UserHandle;[Ljava/lang/String;)V
    .locals 2

    .line 347
    new-instance v0, Lcom/android/launcher3/model/m;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p1, p2}, Lcom/android/launcher3/model/m;-><init>(ILandroid/os/UserHandle;[Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/LauncherModel$d;)V

    return-void
.end method

.method public a(Lcom/android/launcher3/LauncherModel$b;)V
    .locals 2

    .line 328
    iget-object v0, p0, Lcom/android/launcher3/LauncherModel;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 329
    :try_start_0
    invoke-static {}, Lcom/android/launcher3/util/v;->ta()V

    .line 330
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/android/launcher3/LauncherModel;->CM:Ljava/lang/ref/WeakReference;

    .line 331
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public a(Lcom/android/launcher3/LauncherModel$d;)V
    .locals 6

    .line 703
    iget-object v1, p0, Lcom/android/launcher3/LauncherModel;->CG:Lcom/android/launcher3/ad;

    sget-object v3, Lcom/android/launcher3/LauncherModel;->CO:Lcom/android/launcher3/model/c;

    iget-object v4, p0, Lcom/android/launcher3/LauncherModel;->CN:Lcom/android/launcher3/b;

    iget-object v5, p0, Lcom/android/launcher3/LauncherModel;->CF:Lcom/android/launcher3/ap;

    move-object v0, p1

    move-object v2, p0

    invoke-interface/range {v0 .. v5}, Lcom/android/launcher3/LauncherModel$d;->a(Lcom/android/launcher3/ad;Lcom/android/launcher3/LauncherModel;Lcom/android/launcher3/model/c;Lcom/android/launcher3/b;Ljava/util/concurrent/Executor;)V

    .line 704
    invoke-static {p1}, Lcom/android/launcher3/LauncherModel;->h(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Lcom/android/launcher3/bb;Lcom/android/launcher3/shortcuts/e;)V
    .locals 1

    .line 730
    new-instance v0, Lcom/android/launcher3/LauncherModel$6;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/launcher3/LauncherModel$6;-><init>(Lcom/android/launcher3/LauncherModel;Lcom/android/launcher3/bb;Lcom/android/launcher3/shortcuts/e;)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/LauncherModel;->b(Lcom/android/launcher3/util/w;)V

    return-void
.end method

.method public a(Lcom/android/launcher3/compat/m$a;)V
    .locals 1

    .line 200
    new-instance v0, Lcom/android/launcher3/model/k;

    invoke-direct {v0, p1}, Lcom/android/launcher3/model/k;-><init>(Lcom/android/launcher3/compat/m$a;)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/LauncherModel$d;)V

    return-void
.end method

.method public a(Lcom/android/launcher3/model/h;)V
    .locals 5

    .line 604
    iget-object v0, p0, Lcom/android/launcher3/LauncherModel;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 605
    :try_start_0
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherModel;->lc()V

    .line 606
    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;

    iget-object v2, p0, Lcom/android/launcher3/LauncherModel;->CG:Lcom/android/launcher3/ad;

    iget-object v3, p0, Lcom/android/launcher3/LauncherModel;->CN:Lcom/android/launcher3/b;

    sget-object v4, Lcom/android/launcher3/LauncherModel;->CO:Lcom/android/launcher3/model/c;

    invoke-direct {v1, v2, v3, v4, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;-><init>(Lcom/android/launcher3/ad;Lcom/android/launcher3/b;Lcom/android/launcher3/model/c;Lcom/android/launcher3/model/h;)V

    iput-object v1, p0, Lcom/android/launcher3/LauncherModel;->CH:Lcom/android/launcher3/model/i;

    .line 607
    iget-object p1, p0, Lcom/android/launcher3/LauncherModel;->CH:Lcom/android/launcher3/model/i;

    invoke-static {p1}, Lcom/android/launcher3/LauncherModel;->h(Ljava/lang/Runnable;)V

    .line 608
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public a(Lcom/android/launcher3/util/w;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/util/w<",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Lcom/android/launcher3/aa;",
            "Ljava/lang/Object;",
            ">;>;>;)V"
        }
    .end annotation

    .line 218
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/model/b;

    invoke-direct {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/b;-><init>(Lcom/android/launcher3/util/w;)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/LauncherModel$d;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 4

    .line 766
    array-length v0, p4

    if-lez v0, :cond_0

    const/4 v0, 0x0

    aget-object v0, p4, v0

    const-string v1, "--all"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 767
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "All apps list: size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/launcher3/LauncherModel;->CN:Lcom/android/launcher3/b;

    iget-object v1, v1, Lcom/android/launcher3/b;->pg:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 768
    iget-object v0, p0, Lcom/android/launcher3/LauncherModel;->CN:Lcom/android/launcher3/b;

    iget-object v0, v0, Lcom/android/launcher3/b;->pg:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/e;

    .line 769
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "   title=\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/android/launcher3/e;->title:Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "\" iconBitmap="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/android/launcher3/e;->zi:Landroid/graphics/Bitmap;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " componentName="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v1, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    .line 770
    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 769
    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 773
    :cond_0
    sget-object v0, Lcom/android/launcher3/LauncherModel;->CO:Lcom/android/launcher3/model/c;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/android/launcher3/model/c;->dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/util/List;Landroid/os/UserHandle;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/android/launcher3/shortcuts/e;",
            ">;",
            "Landroid/os/UserHandle;",
            ")V"
        }
    .end annotation

    .line 392
    new-instance v0, Lcom/android/launcher3/model/n;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p2, p3, v1}, Lcom/android/launcher3/model/n;-><init>(Ljava/lang/String;Ljava/util/List;Landroid/os/UserHandle;Z)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/LauncherModel$d;)V

    return-void
.end method

.method public a(Ljava/util/HashSet;Landroid/os/UserHandle;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/os/UserHandle;",
            ")V"
        }
    .end annotation

    .line 698
    new-instance v0, Lcom/android/launcher3/model/d;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p2, p1}, Lcom/android/launcher3/model/d;-><init>(ILandroid/os/UserHandle;Ljava/util/HashSet;)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/LauncherModel$d;)V

    return-void
.end method

.method public ad(I)Z
    .locals 10

    const/4 v0, 0x2

    .line 556
    invoke-static {v0}, Lcom/android/launcher3/InstallShortcutReceiver;->W(I)V

    .line 557
    iget-object v0, p0, Lcom/android/launcher3/LauncherModel;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 559
    :try_start_0
    iget-object v1, p0, Lcom/android/launcher3/LauncherModel;->CM:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/android/launcher3/LauncherModel;->CM:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 560
    iget-object v1, p0, Lcom/android/launcher3/LauncherModel;->CM:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/LauncherModel$b;

    .line 562
    iget-object v2, p0, Lcom/android/launcher3/LauncherModel;->CF:Lcom/android/launcher3/ap;

    new-instance v3, Lcom/android/launcher3/LauncherModel$4;

    invoke-direct {v3, p0, v1}, Lcom/android/launcher3/LauncherModel$4;-><init>(Lcom/android/launcher3/LauncherModel;Lcom/android/launcher3/LauncherModel$b;)V

    invoke-virtual {v2, v3}, Lcom/android/launcher3/ap;->execute(Ljava/lang/Runnable;)V

    .line 569
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherModel;->lc()V

    .line 570
    new-instance v1, Lcom/android/launcher3/model/h;

    iget-object v5, p0, Lcom/android/launcher3/LauncherModel;->CG:Lcom/android/launcher3/ad;

    sget-object v6, Lcom/android/launcher3/LauncherModel;->CO:Lcom/android/launcher3/model/c;

    iget-object v7, p0, Lcom/android/launcher3/LauncherModel;->CN:Lcom/android/launcher3/b;

    iget-object v9, p0, Lcom/android/launcher3/LauncherModel;->CM:Ljava/lang/ref/WeakReference;

    move-object v4, v1

    move v8, p1

    invoke-direct/range {v4 .. v9}, Lcom/android/launcher3/model/h;-><init>(Lcom/android/launcher3/ad;Lcom/android/launcher3/model/c;Lcom/android/launcher3/b;ILjava/lang/ref/WeakReference;)V

    .line 572
    iget-boolean p1, p0, Lcom/android/launcher3/LauncherModel;->CL:Z

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lcom/android/launcher3/LauncherModel;->CI:Z

    if-nez p1, :cond_0

    .line 575
    invoke-virtual {v1}, Lcom/android/launcher3/model/h;->rw()V

    .line 578
    invoke-virtual {v1}, Lcom/android/launcher3/model/h;->ry()V

    .line 579
    invoke-virtual {v1}, Lcom/android/launcher3/model/h;->rx()V

    .line 580
    invoke-virtual {v1}, Lcom/android/launcher3/model/h;->rz()V

    const/4 p1, 0x1

    .line 581
    monitor-exit v0

    return p1

    .line 583
    :cond_0
    invoke-virtual {p0, v1}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/model/h;)V

    .line 586
    :cond_1
    monitor-exit v0

    const/4 p1, 0x0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public ak(Z)Lcom/android/launcher3/model/j;
    .locals 3

    .line 222
    new-instance v0, Lcom/android/launcher3/model/j;

    iget-object v1, p0, Lcom/android/launcher3/LauncherModel;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {v1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v1

    sget-object v2, Lcom/android/launcher3/LauncherModel;->CO:Lcom/android/launcher3/model/c;

    invoke-direct {v0, v1, v2, p1}, Lcom/android/launcher3/model/j;-><init>(Landroid/content/Context;Lcom/android/launcher3/model/c;Z)V

    return-object v0
.end method

.method public az(Ljava/lang/String;)V
    .locals 3

    .line 207
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 208
    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 209
    new-instance p1, Lcom/android/launcher3/model/d;

    .line 210
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    const/4 v2, 0x2

    invoke-direct {p1, v2, v1, v0}, Lcom/android/launcher3/model/d;-><init>(ILandroid/os/UserHandle;Ljava/util/HashSet;)V

    .line 209
    invoke-virtual {p0, p1}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/LauncherModel$d;)V

    return-void
.end method

.method public b(Lcom/android/launcher3/compat/m$a;)V
    .locals 1

    .line 624
    new-instance v0, Lcom/android/launcher3/LauncherModel$5;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/LauncherModel$5;-><init>(Lcom/android/launcher3/LauncherModel;Lcom/android/launcher3/compat/m$a;)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/LauncherModel$d;)V

    return-void
.end method

.method public b(Lcom/android/launcher3/util/w;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/util/w<",
            "Lcom/android/launcher3/bb;",
            ">;)V"
        }
    .end annotation

    .line 744
    new-instance v0, Lcom/android/launcher3/LauncherModel$7;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/LauncherModel$7;-><init>(Lcom/android/launcher3/LauncherModel;Lcom/android/launcher3/util/w;)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/LauncherModel$d;)V

    return-void
.end method

.method public b(Lcom/android/launcher3/LauncherModel$b;)Z
    .locals 1

    .line 547
    iget-object v0, p0, Lcom/android/launcher3/LauncherModel;->CM:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/LauncherModel;->CM:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public c(Lcom/android/launcher3/util/u;)V
    .locals 1
    .param p1    # Lcom/android/launcher3/util/u;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 756
    new-instance v0, Lcom/android/launcher3/LauncherModel$8;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/LauncherModel$8;-><init>(Lcom/android/launcher3/LauncherModel;Lcom/android/launcher3/util/u;)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/LauncherModel$d;)V

    return-void
.end method

.method public kX()Z
    .locals 2

    .line 122
    iget-object v0, p0, Lcom/android/launcher3/LauncherModel;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 123
    :try_start_0
    iget-boolean v1, p0, Lcom/android/launcher3/LauncherModel;->CL:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/android/launcher3/LauncherModel;->CH:Lcom/android/launcher3/model/i;

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 124
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public kZ()V
    .locals 1

    .line 498
    invoke-static {}, Lcom/android/launcher3/bg;->mA()Lcom/android/launcher3/bg;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/bg;)V

    return-void
.end method

.method public la()V
    .locals 2

    .line 518
    iget-object v0, p0, Lcom/android/launcher3/LauncherModel;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 520
    :try_start_0
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherModel;->lc()V

    const/4 v1, 0x0

    .line 521
    iput-boolean v1, p0, Lcom/android/launcher3/LauncherModel;->CL:Z

    .line 522
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 527
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherModel;->lb()V

    return-void

    :catchall_0
    move-exception v1

    .line 522
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public lb()V
    .locals 2

    .line 537
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherModel;->le()Lcom/android/launcher3/LauncherModel$b;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 540
    invoke-interface {v0}, Lcom/android/launcher3/LauncherModel$b;->jV()Z

    move-result v1

    if-nez v1, :cond_0

    .line 541
    invoke-interface {v0}, Lcom/android/launcher3/LauncherModel$b;->jW()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/launcher3/LauncherModel;->ad(I)Z

    :cond_0
    return-void
.end method

.method public lc()V
    .locals 3

    .line 594
    iget-object v0, p0, Lcom/android/launcher3/LauncherModel;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 595
    :try_start_0
    iget-object v1, p0, Lcom/android/launcher3/LauncherModel;->CH:Lcom/android/launcher3/model/i;

    const/4 v2, 0x0

    .line 596
    iput-object v2, p0, Lcom/android/launcher3/LauncherModel;->CH:Lcom/android/launcher3/model/i;

    if-eqz v1, :cond_0

    .line 598
    invoke-virtual {v1}, Lcom/android/launcher3/model/i;->rC()V

    .line 600
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public ld()V
    .locals 2

    .line 686
    sget-boolean v0, Lcom/android/launcher3/bf;->Jr:Z

    if-eqz v0, :cond_0

    .line 687
    sget-object v0, Lcom/android/launcher3/LauncherModel;->CK:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/launcher3/LauncherModel;->CP:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 688
    sget-object v0, Lcom/android/launcher3/LauncherModel;->CK:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/launcher3/LauncherModel;->CP:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public le()Lcom/android/launcher3/LauncherModel$b;
    .locals 1

    .line 777
    iget-object v0, p0, Lcom/android/launcher3/LauncherModel;->CM:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/LauncherModel;->CM:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/LauncherModel$b;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public lg()V
    .locals 1

    const/4 v0, 0x0

    .line 795
    iput-boolean v0, p0, Lcom/android/launcher3/LauncherModel;->CL:Z

    return-void
.end method

.method public onPackageAdded(Ljava/lang/String;Landroid/os/UserHandle;)V
    .locals 4

    .line 353
    new-instance v0, Lcom/android/launcher3/model/m;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-direct {v0, v1, p2, v2}, Lcom/android/launcher3/model/m;-><init>(ILandroid/os/UserHandle;[Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/LauncherModel$d;)V

    return-void
.end method

.method public onPackageChanged(Ljava/lang/String;Landroid/os/UserHandle;)V
    .locals 3

    .line 337
    new-instance v0, Lcom/android/launcher3/model/m;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x2

    invoke-direct {v0, p1, p2, v1}, Lcom/android/launcher3/model/m;-><init>(ILandroid/os/UserHandle;[Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/LauncherModel$d;)V

    return-void
.end method

.method public onPackageRemoved(Ljava/lang/String;Landroid/os/UserHandle;)V
    .locals 2

    const/4 v0, 0x1

    .line 342
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-virtual {p0, p2, v0}, Lcom/android/launcher3/LauncherModel;->a(Landroid/os/UserHandle;[Ljava/lang/String;)V

    return-void
.end method

.method public onPackagesAvailable([Ljava/lang/String;Landroid/os/UserHandle;Z)V
    .locals 1

    .line 359
    new-instance p3, Lcom/android/launcher3/model/m;

    const/4 v0, 0x2

    invoke-direct {p3, v0, p2, p1}, Lcom/android/launcher3/model/m;-><init>(ILandroid/os/UserHandle;[Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/LauncherModel$d;)V

    return-void
.end method

.method public onPackagesSuspended([Ljava/lang/String;Landroid/os/UserHandle;)V
    .locals 2

    .line 374
    new-instance v0, Lcom/android/launcher3/model/m;

    const/4 v1, 0x5

    invoke-direct {v0, v1, p2, p1}, Lcom/android/launcher3/model/m;-><init>(ILandroid/os/UserHandle;[Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/LauncherModel$d;)V

    return-void
.end method

.method public onPackagesUnavailable([Ljava/lang/String;Landroid/os/UserHandle;Z)V
    .locals 1

    if-nez p3, :cond_0

    .line 367
    new-instance p3, Lcom/android/launcher3/model/m;

    const/4 v0, 0x4

    invoke-direct {p3, v0, p2, p1}, Lcom/android/launcher3/model/m;-><init>(ILandroid/os/UserHandle;[Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/LauncherModel$d;)V

    :cond_0
    return-void
.end method

.method public onPackagesUnsuspended([Ljava/lang/String;Landroid/os/UserHandle;)V
    .locals 2

    .line 380
    new-instance v0, Lcom/android/launcher3/model/m;

    const/4 v1, 0x6

    invoke-direct {v0, v1, p2, p1}, Lcom/android/launcher3/model/m;-><init>(ILandroid/os/UserHandle;[Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/LauncherModel$d;)V

    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    .line 403
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.LOCALE_CHANGED"

    .line 404
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 406
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherModel;->la()V

    goto/16 :goto_3

    :cond_0
    const-string v1, "android.intent.action.MANAGED_PROFILE_ADDED"

    .line 407
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    const-string v1, "android.intent.action.MANAGED_PROFILE_REMOVED"

    .line 408
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_2

    :cond_1
    const-string v1, "android.intent.action.MANAGED_PROFILE_AVAILABLE"

    .line 411
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_7

    const-string v1, "android.intent.action.MANAGED_PROFILE_UNAVAILABLE"

    .line 412
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "android.intent.action.MANAGED_PROFILE_UNLOCKED"

    .line 413
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto/16 :goto_1

    :cond_2
    const-string v1, "android.intent.action.WALLPAPER_CHANGED"

    .line 429
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 430
    invoke-static {p1}, Lcom/android/launcher3/dynamicui/c;->av(Landroid/content/Context;)V

    .line 431
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherModel;->le()Lcom/android/launcher3/LauncherModel$b;

    move-result-object p2

    const-string v0, "Launcher.Model"

    const-string v1, "Launcher3 ACTION_WALLPAPER_CHANGED"

    .line 432
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_3

    .line 434
    invoke-interface {p2}, Lcom/android/launcher3/LauncherModel$b;->kl()V

    .line 437
    :cond_3
    invoke-virtual {p0, p1}, Lcom/android/launcher3/LauncherModel;->X(Landroid/content/Context;)Z

    goto/16 :goto_3

    :cond_4
    const-string v1, "android.intent.action.TIME_SET"

    .line 439
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "android.intent.action.TIME_TICK"

    .line 440
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "android.intent.action.TIMEZONE_CHANGED"

    .line 441
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_0

    :cond_5
    const-string v1, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    .line 443
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const-string v0, "reason"

    .line 444
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "Launcher.Model"

    .line 445
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "receive close system dialogs reason="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "homekey"

    .line 446
    invoke-static {v0, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_c

    const-string p2, "settings_key_enable_lock_home_key"

    .line 448
    invoke-static {p1, p2, v2}, Lcom/mimikko/common/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_c

    .line 449
    invoke-static {}, Lcom/mimikko/mimikkoui/desktopresolver/b;->aal()Lcom/mimikko/mimikkoui/desktopresolver/b;

    move-result-object p2

    iget-object v0, p0, Lcom/android/launcher3/LauncherModel;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {v0}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/desktopresolver/b;->cD(Landroid/content/Context;)Z

    move-result p2

    if-nez p2, :cond_c

    .line 451
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherModel;->le()Lcom/android/launcher3/LauncherModel$b;

    move-result-object p2

    if-eqz p2, :cond_c

    .line 453
    invoke-interface {p2}, Lcom/android/launcher3/LauncherModel$b;->hasFocus()Z

    move-result p2

    .line 454
    new-instance v0, Lcom/android/launcher3/-$$Lambda$LauncherModel$utO0jGZaogfxboAxSqBspMgNR7c;

    invoke-direct {v0, p1, p2}, Lcom/android/launcher3/-$$Lambda$LauncherModel$utO0jGZaogfxboAxSqBspMgNR7c;-><init>(Landroid/content/Context;Z)V

    const-wide/16 p1, 0xa

    invoke-static {v0, p1, p2}, Ldef/bhp;->d(Ljava/lang/Runnable;J)V

    goto :goto_3

    .line 442
    :cond_6
    :goto_0
    new-instance p1, Lcom/android/launcher3/-$$Lambda$LauncherModel$cYBxaxG5sv-I-ZCs0doKivdgkHc;

    invoke-direct {p1, p0}, Lcom/android/launcher3/-$$Lambda$LauncherModel$cYBxaxG5sv-I-ZCs0doKivdgkHc;-><init>(Lcom/android/launcher3/LauncherModel;)V

    invoke-static {p1}, Lcom/android/launcher3/LauncherModel;->h(Ljava/lang/Runnable;)V

    goto :goto_3

    :cond_7
    :goto_1
    const-string p1, "android.intent.extra.USER"

    .line 414
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/os/UserHandle;

    if-eqz p1, :cond_c

    const-string p2, "android.intent.action.MANAGED_PROFILE_AVAILABLE"

    .line 416
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_8

    const-string p2, "android.intent.action.MANAGED_PROFILE_UNAVAILABLE"

    .line 417
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_9

    .line 418
    :cond_8
    new-instance p2, Lcom/android/launcher3/model/m;

    const/4 v1, 0x7

    new-array v2, v2, [Ljava/lang/String;

    invoke-direct {p2, v1, p1, v2}, Lcom/android/launcher3/model/m;-><init>(ILandroid/os/UserHandle;[Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/LauncherModel$d;)V

    :cond_9
    const-string p2, "android.intent.action.MANAGED_PROFILE_UNAVAILABLE"

    .line 424
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_a

    const-string p2, "android.intent.action.MANAGED_PROFILE_UNLOCKED"

    .line 425
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_c

    .line 426
    :cond_a
    new-instance p2, Lcom/android/launcher3/model/o;

    invoke-direct {p2, p1}, Lcom/android/launcher3/model/o;-><init>(Landroid/os/UserHandle;)V

    invoke-virtual {p0, p2}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/LauncherModel$d;)V

    goto :goto_3

    .line 409
    :cond_b
    :goto_2
    invoke-static {p1}, Lcom/android/launcher3/compat/s;->ap(Landroid/content/Context;)Lcom/android/launcher3/compat/s;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/compat/s;->oZ()V

    .line 410
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherModel;->la()V

    :cond_c
    :goto_3
    return-void
.end method

.method public onShortcutsChanged(Ljava/lang/String;Ljava/util/List;Landroid/os/UserHandle;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/android/launcher3/shortcuts/e;",
            ">;",
            "Landroid/os/UserHandle;",
            ")V"
        }
    .end annotation

    .line 387
    new-instance v0, Lcom/android/launcher3/model/n;

    const/4 v1, 0x1

    invoke-direct {v0, p1, p2, p3, v1}, Lcom/android/launcher3/model/n;-><init>(Ljava/lang/String;Ljava/util/List;Landroid/os/UserHandle;Z)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/LauncherModel$d;)V

    return-void
.end method

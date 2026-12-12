.class public Lcom/android/launcher3/notification/NotificationListener;
.super Landroid/service/notification/NotificationListenerService;
.source "NotificationListener.java"


# annotations
.annotation build Landroid/annotation/TargetApi;
    value = 0x15
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/notification/NotificationListener$b;,
        Lcom/android/launcher3/notification/NotificationListener$a;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "NotificationListener"

.field private static final agf:I = 0x1

.field private static final agg:I = 0x2

.field private static final agh:I = 0x3

.field private static agi:Lcom/android/launcher3/notification/NotificationListener;

.field private static agj:Lcom/android/launcher3/notification/NotificationListener$b;

.field private static agk:Z

.field private static agl:Z


# instance fields
.field private BI:Lcom/android/launcher3/util/z;

.field private final agm:Landroid/os/Handler;

.field private final agn:Landroid/service/notification/NotificationListenerService$Ranking;

.field private final ago:Landroid/os/Handler$Callback;

.field private final agp:Landroid/os/Handler$Callback;

.field private final xu:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 136
    invoke-direct {p0}, Landroid/service/notification/NotificationListenerService;-><init>()V

    .line 69
    new-instance v0, Landroid/service/notification/NotificationListenerService$Ranking;

    invoke-direct {v0}, Landroid/service/notification/NotificationListenerService$Ranking;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/notification/NotificationListener;->agn:Landroid/service/notification/NotificationListenerService$Ranking;

    .line 73
    new-instance v0, Lcom/android/launcher3/notification/NotificationListener$1;

    invoke-direct {v0, p0}, Lcom/android/launcher3/notification/NotificationListener$1;-><init>(Lcom/android/launcher3/notification/NotificationListener;)V

    iput-object v0, p0, Lcom/android/launcher3/notification/NotificationListener;->ago:Landroid/os/Handler$Callback;

    .line 105
    new-instance v0, Lcom/android/launcher3/notification/NotificationListener$2;

    invoke-direct {v0, p0}, Lcom/android/launcher3/notification/NotificationListener$2;-><init>(Lcom/android/launcher3/notification/NotificationListener;)V

    iput-object v0, p0, Lcom/android/launcher3/notification/NotificationListener;->agp:Landroid/os/Handler$Callback;

    .line 137
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Lcom/android/launcher3/LauncherModel;->lf()Landroid/os/Looper;

    move-result-object v1

    iget-object v2, p0, Lcom/android/launcher3/notification/NotificationListener;->ago:Landroid/os/Handler$Callback;

    invoke-direct {v0, v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/android/launcher3/notification/NotificationListener;->xu:Landroid/os/Handler;

    .line 138
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    iget-object v2, p0, Lcom/android/launcher3/notification/NotificationListener;->agp:Landroid/os/Handler$Callback;

    invoke-direct {v0, v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/android/launcher3/notification/NotificationListener;->agm:Landroid/os/Handler;

    .line 139
    sput-object p0, Lcom/android/launcher3/notification/NotificationListener;->agi:Lcom/android/launcher3/notification/NotificationListener;

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/notification/NotificationListener;)Landroid/os/Handler;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/android/launcher3/notification/NotificationListener;->agm:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic a(Lcom/android/launcher3/notification/NotificationListener;[Landroid/service/notification/StatusBarNotification;)Ljava/util/List;
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Lcom/android/launcher3/notification/NotificationListener;->a([Landroid/service/notification/StatusBarNotification;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private a([Landroid/service/notification/StatusBarNotification;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Landroid/service/notification/StatusBarNotification;",
            ")",
            "Ljava/util/List<",
            "Landroid/service/notification/StatusBarNotification;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 283
    :cond_0
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 284
    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_2

    .line 285
    aget-object v3, p1, v2

    invoke-direct {p0, v3}, Lcom/android/launcher3/notification/NotificationListener;->c(Landroid/service/notification/StatusBarNotification;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 286
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 289
    :cond_2
    new-instance v2, Ljava/util/ArrayList;

    array-length v3, p1

    .line 290
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 291
    :goto_1
    array-length v3, p1

    if-ge v1, v3, :cond_4

    .line 292
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 293
    aget-object v3, p1, v1

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_4
    return-object v2
.end method

.method public static a(Lcom/android/launcher3/notification/NotificationListener$b;)V
    .locals 1

    .line 169
    sput-object p0, Lcom/android/launcher3/notification/NotificationListener;->agj:Lcom/android/launcher3/notification/NotificationListener$b;

    .line 171
    invoke-static {}, Lcom/android/launcher3/notification/NotificationListener;->rQ()Lcom/android/launcher3/notification/NotificationListener;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 173
    invoke-direct {p0}, Lcom/android/launcher3/notification/NotificationListener;->rS()V

    goto :goto_0

    .line 174
    :cond_0
    sget-boolean p0, Lcom/android/launcher3/notification/NotificationListener;->agl:Z

    if-nez p0, :cond_1

    sget-object p0, Lcom/android/launcher3/notification/NotificationListener;->agj:Lcom/android/launcher3/notification/NotificationListener$b;

    if-eqz p0, :cond_1

    .line 177
    sget-object p0, Lcom/android/launcher3/notification/NotificationListener;->agj:Lcom/android/launcher3/notification/NotificationListener$b;

    .line 178
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    .line 177
    invoke-interface {p0, v0}, Lcom/android/launcher3/notification/NotificationListener$b;->s(Ljava/util/List;)V

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/notification/NotificationListener;Landroid/service/notification/StatusBarNotification;)Z
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Lcom/android/launcher3/notification/NotificationListener;->c(Landroid/service/notification/StatusBarNotification;)Z

    move-result p0

    return p0
.end method

.method private b(Landroid/service/notification/StatusBarNotification;)Z
    .locals 1

    if-eqz p1, :cond_1

    .line 256
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 257
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method private c(Landroid/service/notification/StatusBarNotification;)Z
    .locals 5

    .line 300
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v0

    .line 301
    sget-boolean v1, Lcom/android/launcher3/bf;->Jq:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 302
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationListener;->getCurrentRanking()Landroid/service/notification/NotificationListenerService$RankingMap;

    move-result-object v1

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object p1

    iget-object v3, p0, Lcom/android/launcher3/notification/NotificationListener;->agn:Landroid/service/notification/NotificationListenerService$Ranking;

    invoke-virtual {v1, p1, v3}, Landroid/service/notification/NotificationListenerService$RankingMap;->getRanking(Ljava/lang/String;Landroid/service/notification/NotificationListenerService$Ranking;)Z

    .line 303
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationListener;->agn:Landroid/service/notification/NotificationListenerService$Ranking;

    invoke-virtual {p1}, Landroid/service/notification/NotificationListenerService$Ranking;->canShowBadge()Z

    move-result p1

    if-nez p1, :cond_0

    return v2

    .line 306
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationListener;->agn:Landroid/service/notification/NotificationListenerService$Ranking;

    invoke-virtual {p1}, Landroid/service/notification/NotificationListenerService$Ranking;->getChannel()Landroid/app/NotificationChannel;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/NotificationChannel;->getId()Ljava/lang/String;

    move-result-object p1

    const-string v1, "miscellaneous"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 308
    iget p1, v0, Landroid/app/Notification;->flags:I

    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_1

    return v2

    .line 313
    :cond_1
    iget p1, v0, Landroid/app/Notification;->flags:I

    and-int/lit16 p1, p1, 0x200

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    .line 314
    :goto_0
    iget-object v3, v0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v4, "android.title"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v3

    .line 315
    iget-object v0, v0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v4, "android.text"

    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 316
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    :goto_1
    if-nez p1, :cond_4

    if-eqz v0, :cond_5

    :cond_4
    const/4 v1, 0x1

    :cond_5
    return v1
.end method

.method public static rQ()Lcom/android/launcher3/notification/NotificationListener;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 165
    sget-boolean v0, Lcom/android/launcher3/notification/NotificationListener;->agk:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/android/launcher3/notification/NotificationListener;->agi:Lcom/android/launcher3/notification/NotificationListener;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public static rR()V
    .locals 1

    const/4 v0, 0x0

    .line 183
    sput-object v0, Lcom/android/launcher3/notification/NotificationListener;->agj:Lcom/android/launcher3/notification/NotificationListener$b;

    return-void
.end method

.method private rS()V
    .locals 2

    .line 194
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationListener;->xu:Landroid/os/Handler;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method static synthetic rT()Z
    .locals 1

    .line 54
    sget-boolean v0, Lcom/android/launcher3/notification/NotificationListener;->agk:Z

    return v0
.end method

.method static synthetic rU()Lcom/android/launcher3/notification/NotificationListener$b;
    .locals 1

    .line 54
    sget-object v0, Lcom/android/launcher3/notification/NotificationListener;->agj:Lcom/android/launcher3/notification/NotificationListener$b;

    return-object v0
.end method


# virtual methods
.method public getActiveNotifications([Ljava/lang/String;)[Landroid/service/notification/StatusBarNotification;
    .locals 0

    .line 214
    :try_start_0
    invoke-super {p0, p1}, Landroid/service/notification/NotificationListenerService;->getActiveNotifications([Ljava/lang/String;)[Landroid/service/notification/StatusBarNotification;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 3

    .line 144
    invoke-super {p0}, Landroid/service/notification/NotificationListenerService;->onCreate()V

    const/4 v0, 0x1

    .line 145
    sput-boolean v0, Lcom/android/launcher3/notification/NotificationListener;->agl:Z

    .line 146
    new-instance v0, Lcom/android/launcher3/notification/NotificationListener$3;

    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationListener;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/launcher3/notification/NotificationListener$3;-><init>(Lcom/android/launcher3/notification/NotificationListener;Landroid/content/ContentResolver;)V

    iput-object v0, p0, Lcom/android/launcher3/notification/NotificationListener;->BI:Lcom/android/launcher3/util/z;

    .line 154
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationListener;->BI:Lcom/android/launcher3/util/z;

    const-string v1, "notification_badging"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/android/launcher3/util/z;->b(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 159
    invoke-super {p0}, Landroid/service/notification/NotificationListenerService;->onDestroy()V

    const/4 v0, 0x0

    .line 160
    sput-boolean v0, Lcom/android/launcher3/notification/NotificationListener;->agl:Z

    .line 161
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationListener;->BI:Lcom/android/launcher3/util/z;

    invoke-interface {v0}, Lcom/android/launcher3/util/z;->unregister()V

    return-void
.end method

.method public onListenerConnected()V
    .locals 1

    .line 188
    invoke-super {p0}, Landroid/service/notification/NotificationListenerService;->onListenerConnected()V

    const/4 v0, 0x1

    .line 189
    sput-boolean v0, Lcom/android/launcher3/notification/NotificationListener;->agk:Z

    .line 190
    invoke-direct {p0}, Lcom/android/launcher3/notification/NotificationListener;->rS()V

    return-void
.end method

.method public onListenerDisconnected()V
    .locals 1

    .line 199
    invoke-super {p0}, Landroid/service/notification/NotificationListenerService;->onListenerDisconnected()V

    const/4 v0, 0x0

    .line 200
    sput-boolean v0, Lcom/android/launcher3/notification/NotificationListener;->agk:Z

    return-void
.end method

.method public onNotificationPosted(Landroid/service/notification/StatusBarNotification;)V
    .locals 2

    .line 205
    invoke-super {p0, p1}, Landroid/service/notification/NotificationListenerService;->onNotificationPosted(Landroid/service/notification/StatusBarNotification;)V

    .line 206
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationListener;->xu:Landroid/os/Handler;

    new-instance v1, Lcom/android/launcher3/notification/NotificationListener$a;

    invoke-direct {v1, p0, p1}, Lcom/android/launcher3/notification/NotificationListener$a;-><init>(Lcom/android/launcher3/notification/NotificationListener;Landroid/service/notification/StatusBarNotification;)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 207
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public onNotificationRemoved(Landroid/service/notification/StatusBarNotification;)V
    .locals 2

    .line 238
    invoke-super {p0, p1}, Landroid/service/notification/NotificationListenerService;->onNotificationRemoved(Landroid/service/notification/StatusBarNotification;)V

    .line 242
    invoke-direct {p0, p1}, Lcom/android/launcher3/notification/NotificationListener;->b(Landroid/service/notification/StatusBarNotification;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 247
    :cond_0
    new-instance v0, Landroid/util/Pair;

    .line 248
    invoke-static {p1}, Lcom/android/launcher3/util/u;->d(Landroid/service/notification/StatusBarNotification;)Lcom/android/launcher3/util/u;

    move-result-object v1

    .line 249
    invoke-static {p1}, Lcom/android/launcher3/notification/c;->a(Landroid/service/notification/StatusBarNotification;)Lcom/android/launcher3/notification/c;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 250
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationListener;->xu:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {p1, v1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 251
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public r(Ljava/util/List;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/notification/c;",
            ">;)",
            "Ljava/util/List<",
            "Landroid/service/notification/StatusBarNotification;",
            ">;"
        }
    .end annotation

    .line 268
    invoke-static {p1}, Lcom/android/launcher3/notification/c;->q(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 269
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    .line 268
    invoke-virtual {p0, p1}, Lcom/android/launcher3/notification/NotificationListener;->getActiveNotifications([Ljava/lang/String;)[Landroid/service/notification/StatusBarNotification;

    move-result-object p1

    if-nez p1, :cond_0

    .line 271
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    :goto_0
    return-object p1
.end method

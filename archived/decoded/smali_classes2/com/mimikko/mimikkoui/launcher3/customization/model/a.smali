.class public Lcom/mimikko/mimikkoui/launcher3/customization/model/a;
.super Ljava/lang/Object;
.source "AppHiderModel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher3/customization/model/a$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "AppHiderModel"

.field static final cqN:Ljava/lang/Object;


# instance fields
.field private context:Landroid/content/Context;

.field private final cqO:Lcom/mimikko/mimikkoui/launcher3/customization/model/a$a;

.field final xn:Lcom/android/launcher3/compat/s;

.field final xu:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 35
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;->cqN:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;->context:Landroid/content/Context;

    .line 45
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/model/a$a;

    invoke-direct {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/a$a;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;->cqO:Lcom/mimikko/mimikkoui/launcher3/customization/model/a$a;

    .line 46
    invoke-static {p1}, Lcom/android/launcher3/compat/s;->ap(Landroid/content/Context;)Lcom/android/launcher3/compat/s;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;->xn:Lcom/android/launcher3/compat/s;

    .line 47
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Lcom/android/launcher3/LauncherModel;->lf()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;->xu:Landroid/os/Handler;

    return-void
.end method

.method private a(Landroid/content/ComponentName;Landroid/os/UserHandle;Z)V
    .locals 0

    .line 60
    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;->b(Landroid/content/ComponentName;Landroid/os/UserHandle;Z)Landroid/content/ContentValues;

    move-result-object p1

    .line 61
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;->cqO:Lcom/mimikko/mimikkoui/launcher3/customization/model/a$a;

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/a$a;->e(Landroid/content/ContentValues;)V

    return-void
.end method

.method private synthetic aJ(Ljava/util/List;)V
    .locals 2

    .line 132
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;->cqO:Lcom/mimikko/mimikkoui/launcher3/customization/model/a$a;

    const-string v1, "app_hide"

    invoke-virtual {v0, p1, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/a$a;->d(Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method private b(Landroid/content/ComponentName;Landroid/os/UserHandle;Z)Landroid/content/ContentValues;
    .locals 3

    .line 86
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "componentName"

    .line 87
    invoke-virtual {p1}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "profileId"

    .line 88
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;->xn:Lcom/android/launcher3/compat/s;

    invoke-virtual {v1, p2}, Lcom/android/launcher3/compat/s;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string p1, "is_hide"

    .line 89
    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    return-object v0
.end method

.method private synthetic d(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)V
    .locals 1

    .line 109
    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;->f(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    return-void
.end method

.method private synthetic e(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)V
    .locals 2

    .line 99
    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    const/4 v1, 0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;->a(Landroid/content/ComponentName;Landroid/os/UserHandle;Z)V

    return-void
.end method

.method private f(Landroid/content/ComponentName;Landroid/os/UserHandle;)V
    .locals 5

    .line 71
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;->xn:Lcom/android/launcher3/compat/s;

    invoke-virtual {v0, p2}, Lcom/android/launcher3/compat/s;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v0

    .line 72
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;->cqO:Lcom/mimikko/mimikkoui/launcher3/customization/model/a$a;

    const-string v2, "componentName LIKE ? AND profileId = ?"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    .line 75
    invoke-virtual {p1}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object p1

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    aput-object p1, v3, v0

    .line 72
    invoke-virtual {p2, v2, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/model/a$a;->a(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$26D2E35eFhHV8NDiS8A8UC8XnY4(Lcom/mimikko/mimikkoui/launcher3/customization/model/a;Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;->e(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)V

    return-void
.end method

.method public static synthetic lambda$N77CWrPCer02oZl6UmVTS3HWI0g(Lcom/mimikko/mimikkoui/launcher3/customization/model/a;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;->aJ(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic lambda$j6CSrrnbkmSd0i9Y-KHs3DFfWGs(Lcom/mimikko/mimikkoui/launcher3/customization/model/a;Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;->d(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)V
    .locals 2

    .line 108
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;->xu:Landroid/os/Handler;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/-$$Lambda$a$j6CSrrnbkmSd0i9Y-KHs3DFfWGs;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/-$$Lambda$a$j6CSrrnbkmSd0i9Y-KHs3DFfWGs;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/model/a;Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public aI(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 118
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_1

    .line 122
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 123
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;

    .line 125
    invoke-interface {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    .line 126
    invoke-interface {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;->getUser()Landroid/os/UserHandle;

    move-result-object v3

    .line 127
    invoke-interface {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;->gL()Z

    move-result v1

    .line 124
    invoke-direct {p0, v2, v3, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;->b(Landroid/content/ComponentName;Landroid/os/UserHandle;Z)Landroid/content/ContentValues;

    move-result-object v1

    .line 128
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 131
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;->xu:Landroid/os/Handler;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/-$$Lambda$a$N77CWrPCer02oZl6UmVTS3HWI0g;

    invoke-direct {v1, p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/model/-$$Lambda$a$N77CWrPCer02oZl6UmVTS3HWI0g;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/model/a;Ljava/util/List;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method public alu()Ljava/util/HashSet;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashSet<",
            "Lcom/android/launcher3/util/b;",
            ">;"
        }
    .end annotation

    .line 170
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const/4 v1, 0x0

    .line 172
    :try_start_0
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;->cqO:Lcom/mimikko/mimikkoui/launcher3/customization/model/a$a;

    const-string v3, "componentName"

    const-string v4, "is_hide"

    const-string v5, "profileId"

    filled-new-array {v3, v4, v5}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v1, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/a$a;->a([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 176
    :cond_0
    :goto_0
    :try_start_1
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v1, 0x0

    .line 177
    invoke-interface {v2, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 178
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    .line 181
    :cond_1
    invoke-static {v3}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v3

    const/4 v4, 0x1

    .line 182
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    if-nez v5, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x1

    :goto_1
    const/4 v4, 0x2

    .line 183
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    int-to-long v4, v4

    .line 184
    iget-object v6, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;->xn:Lcom/android/launcher3/compat/s;

    invoke-virtual {v6, v4, v5}, Lcom/android/launcher3/compat/s;->getUserForSerialNumber(J)Landroid/os/UserHandle;

    move-result-object v4

    if-eqz v1, :cond_0

    .line 186
    new-instance v1, Lcom/android/launcher3/util/b;

    invoke-direct {v1, v3, v4}, Lcom/android/launcher3/util/b;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :cond_3
    if-eqz v2, :cond_4

    .line 194
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    :cond_4
    return-object v0

    :catch_0
    move-exception v1

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v2, v1

    goto :goto_3

    :catch_1
    move-exception v2

    move-object v7, v2

    move-object v2, v1

    move-object v1, v7

    :goto_2
    :try_start_2
    const-string v3, "AppHiderModel"

    const-string v4, "Error reading icon cache"

    .line 191
    invoke-static {v3, v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v2, :cond_5

    .line 194
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    :cond_5
    return-object v0

    :catchall_1
    move-exception v0

    :goto_3
    if-eqz v2, :cond_6

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 196
    :cond_6
    throw v0
.end method

.method public c(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)V
    .locals 2

    .line 98
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;->xu:Landroid/os/Handler;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/-$$Lambda$a$26D2E35eFhHV8NDiS8A8UC8XnY4;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/-$$Lambda$a$26D2E35eFhHV8NDiS8A8UC8XnY4;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/model/a;Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

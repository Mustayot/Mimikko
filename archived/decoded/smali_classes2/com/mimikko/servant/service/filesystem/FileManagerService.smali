.class public final Lcom/mimikko/servant/service/filesystem/FileManagerService;
.super Lcom/mimikko/servant/service/a;
.source "FileManagerService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/servant/service/filesystem/FileManagerService$FileTaskReceiver;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "FileManagerService"

.field public static final djb:Ljava/lang/String; = "file_system"

.field public static final djc:Ljava/lang/String;

.field public static final djd:Ljava/lang/String;

.field public static final dje:Ljava/lang/String; = "play_and_pause"

.field public static final djf:Ljava/lang/String; = "clear"

.field public static final djg:Ljava/lang/String; = "command_cancel_notification"

.field public static final djh:Ljava/lang/String; = "com.mimikko.common.permissions.FILE_TASK"

.field public static dji:Ljava/lang/String; = null

.field public static final djj:Ljava/lang/String; = "info"

.field public static final djk:Ljava/lang/String; = "extra_file_notification_id"

.field public static final djl:Ljava/lang/String; = "delete_file"

.field private static djm:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static djn:I


# instance fields
.field private djo:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/mimikko/servant/service/filesystem/task/a;",
            ">;"
        }
    .end annotation
.end field

.field private djp:Lcom/mimikko/servant/service/filesystem/FileManagerService$FileTaskReceiver;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 39
    sget-object v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->DOWNLOAD:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    invoke-virtual {v0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->name()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/service/filesystem/FileManagerService;->djc:Ljava/lang/String;

    .line 40
    sget-object v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->UNZIP:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    invoke-virtual {v0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->name()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/service/filesystem/FileManagerService;->djd:Ljava/lang/String;

    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ldef/bgp;->APPLICATION_ID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".action_file_task_status"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/service/filesystem/FileManagerService;->dji:Ljava/lang/String;

    .line 50
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/mimikko/servant/service/filesystem/FileManagerService;->djm:Ljava/util/concurrent/ConcurrentHashMap;

    const/4 v0, 0x0

    .line 52
    sput v0, Lcom/mimikko/servant/service/filesystem/FileManagerService;->djn:I

    return-void
.end method

.method public constructor <init>(Lcom/mimikko/servant/service/BootstrapService;)V
    .locals 0
    .param p1    # Lcom/mimikko/servant/service/BootstrapService;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 59
    invoke-direct {p0, p1}, Lcom/mimikko/servant/service/a;-><init>(Landroid/app/Service;)V

    .line 54
    new-instance p1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/service/filesystem/FileManagerService;->djo:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 56
    new-instance p1, Lcom/mimikko/servant/service/filesystem/FileManagerService$FileTaskReceiver;

    invoke-direct {p1, p0}, Lcom/mimikko/servant/service/filesystem/FileManagerService$FileTaskReceiver;-><init>(Lcom/mimikko/servant/service/filesystem/FileManagerService;)V

    iput-object p1, p0, Lcom/mimikko/servant/service/filesystem/FileManagerService;->djp:Lcom/mimikko/servant/service/filesystem/FileManagerService$FileTaskReceiver;

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/os/Parcelable;)V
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
    .param p3    # Landroid/os/Parcelable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 132
    invoke-static {p0, p1, p2, p3, v0}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/os/Parcelable;Ljava/lang/String;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/os/Parcelable;Ljava/lang/String;)V
    .locals 3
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
    .param p3    # Landroid/os/Parcelable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 137
    new-instance v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    sget-object v1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->DOWNLOAD:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    const/4 v2, 0x0

    invoke-direct {v0, p1, p2, v2, v1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;)V

    .line 138
    invoke-virtual {v0, p3}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->d(Landroid/os/Parcelable;)V

    .line 139
    invoke-virtual {v0, p4}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->setMd5(Ljava/lang/String;)V

    .line 140
    invoke-static {p0, v0}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->b(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Parcelable;)V
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Landroid/os/Parcelable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 158
    new-instance v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    sget-object v1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->UNZIP:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    invoke-direct {v0, p1, p3, p2, v1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;)V

    .line 159
    invoke-virtual {v0, p4}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->d(Landroid/os/Parcelable;)V

    .line 160
    invoke-static {p0, v0}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->c(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V

    return-void
.end method

.method private synthetic a(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/service/filesystem/task/a;)V
    .locals 2

    .line 227
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/FileManagerService;->djo:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p2}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    const-string p2, "FileManagerService"

    .line 228
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "removeTask: info = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private declared-synchronized a(Lcom/mimikko/servant/service/filesystem/task/a;)Z
    .locals 5

    monitor-enter p0

    .line 204
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/FileManagerService;->djo:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v0}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/service/filesystem/-$$Lambda$cQi9RiOadDk9ljzUsFMICiFkloc;->INSTANCE:Lcom/mimikko/servant/service/filesystem/-$$Lambda$cQi9RiOadDk9ljzUsFMICiFkloc;

    .line 205
    invoke-virtual {v0, v1}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$vU-y0Z7j1mGLp28BmLrsTE2Tbq4;

    invoke-direct {v1, p1}, Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$vU-y0Z7j1mGLp28BmLrsTE2Tbq4;-><init>(Lcom/mimikko/servant/service/filesystem/task/a;)V

    .line 206
    invoke-virtual {v0, v1}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object v0

    .line 209
    invoke-virtual {v0}, Ldef/ib;->count()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    const/4 p1, 0x0

    .line 211
    monitor-exit p0

    return p1

    .line 213
    :cond_0
    :try_start_1
    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/a;->ayz()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    move-result-object v0

    sget v1, Lcom/mimikko/servant/service/filesystem/FileManagerService;->djn:I

    add-int/lit8 v2, v1, 0x1

    sput v2, Lcom/mimikko/servant/service/filesystem/FileManagerService;->djn:I

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->setId(I)V

    .line 214
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/FileManagerService;->djo:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 215
    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/a;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 216
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    .line 203
    monitor-exit p0

    throw p1
.end method

.method private static synthetic a(Lcom/mimikko/servant/service/filesystem/task/a;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)Z
    .locals 2

    .line 206
    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->ayz()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 207
    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getTag()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->ayz()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 208
    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayB()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->ayz()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayB()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static b(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V
    .locals 3
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 145
    :try_start_0
    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->jI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->jN(Ljava/lang/String;)V

    .line 146
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimikko/servant/service/BootstrapService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "file_system"

    .line 147
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "command"

    .line 148
    sget-object v2, Lcom/mimikko/servant/service/filesystem/FileManagerService;->djc:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "info"

    .line 149
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 150
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 152
    invoke-virtual {p0}, Ljava/lang/SecurityException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private static synthetic b(Lcom/mimikko/servant/service/filesystem/task/a;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 82
    sget-object v0, Lcom/mimikko/servant/service/filesystem/FileManagerService$1;->dfZ:[I

    invoke-virtual {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->ayz()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayF()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 87
    invoke-virtual {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->pause()V

    goto :goto_0

    .line 84
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->restart()V

    :goto_0
    return-void
.end method

.method private static synthetic b(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/service/filesystem/task/a;)Z
    .locals 0

    .line 224
    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/a;->ayz()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getId()I

    move-result p1

    invoke-virtual {p0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getId()I

    move-result p0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static c(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V
    .locals 3
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 169
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimikko/servant/service/BootstrapService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "file_system"

    .line 170
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "command"

    .line 171
    sget-object v2, Lcom/mimikko/servant/service/filesystem/FileManagerService;->djd:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "info"

    .line 172
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 173
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 175
    invoke-virtual {p0}, Ljava/lang/SecurityException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private static synthetic c(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/service/filesystem/task/a;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 93
    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/a;->ayz()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getId()I

    move-result p1

    invoke-virtual {p0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getId()I

    move-result p0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static d(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V
    .locals 3
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 181
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimikko/servant/service/BootstrapService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "file_system"

    .line 182
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "command"

    const-string v2, "play_and_pause"

    .line 183
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "info"

    .line 184
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 185
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 187
    invoke-virtual {p0}, Ljava/lang/SecurityException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private static synthetic d(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/service/filesystem/task/a;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 79
    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/a;->ayz()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getId()I

    move-result p1

    invoke-virtual {p0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getId()I

    move-result p0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static e(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V
    .locals 3
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 193
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimikko/servant/service/BootstrapService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "file_system"

    .line 194
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "command"

    const-string v2, "clear"

    .line 195
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "info"

    .line 196
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 197
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 199
    invoke-virtual {p0}, Ljava/lang/SecurityException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static e(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 164
    invoke-static {p0, p1, p2, p3, v0}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Parcelable;)V

    return-void
.end method

.method public static jI(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 233
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 236
    :cond_0
    sget-object v0, Lcom/mimikko/servant/service/filesystem/FileManagerService;->djm:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 237
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 238
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/mimikko/servant/utils/c;->ayJ()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 239
    sget-object v1, Lcom/mimikko/servant/service/filesystem/FileManagerService;->djm:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    :cond_1
    return-object v0
.end method

.method public static synthetic lambda$-3Dk9yuStSyhzm9yUqjD9mBLrH8(Lcom/mimikko/servant/service/filesystem/FileManagerService;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/service/filesystem/task/a;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->a(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/service/filesystem/task/a;)V

    return-void
.end method

.method public static synthetic lambda$0QmLtOB6gW0FVZWdzrFUwJiLRuE(Lcom/mimikko/servant/service/filesystem/task/a;)V
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->b(Lcom/mimikko/servant/service/filesystem/task/a;)V

    return-void
.end method

.method public static synthetic lambda$OOCVBWjFdZs2b2Q7Pi5boXU2Myc(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/service/filesystem/task/a;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->d(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/service/filesystem/task/a;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$Wdpn0jjB60uIy_TONCHQR3z6Axw(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/service/filesystem/task/a;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->c(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/service/filesystem/task/a;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$fTIykLJov-CWexMjvFsEidUydBg(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/service/filesystem/task/a;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->b(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/service/filesystem/task/a;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$vU-y0Z7j1mGLp28BmLrsTE2Tbq4(Lcom/mimikko/servant/service/filesystem/task/a;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->a(Lcom/mimikko/servant/service/filesystem/task/a;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public ayt()Ljava/lang/String;
    .locals 1

    const-string v0, "file_system"

    return-object v0
.end method

.method public b(Ljava/lang/String;Landroid/content/Intent;)V
    .locals 4
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/content/Intent;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    const-string v0, "info"

    .line 76
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    const-string v1, "play_and_pause"

    .line 77
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 78
    iget-object p1, p0, Lcom/mimikko/servant/service/filesystem/FileManagerService;->djo:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {p1}, Lio/reactivex/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$OOCVBWjFdZs2b2Q7Pi5boXU2Myc;

    invoke-direct {p2, v0}, Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$OOCVBWjFdZs2b2Q7Pi5boXU2Myc;-><init>(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V

    .line 79
    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object p1

    .line 80
    invoke-virtual {p1}, Lio/reactivex/Observable;->firstElement()Lio/reactivex/Maybe;

    move-result-object p1

    sget-object p2, Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$0QmLtOB6gW0FVZWdzrFUwJiLRuE;->INSTANCE:Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$0QmLtOB6gW0FVZWdzrFUwJiLRuE;

    .line 81
    invoke-virtual {p1, p2}, Lio/reactivex/Maybe;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    goto/16 :goto_0

    :cond_0
    const-string v1, "clear"

    .line 91
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 92
    iget-object p1, p0, Lcom/mimikko/servant/service/filesystem/FileManagerService;->djo:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {p1}, Lio/reactivex/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$Wdpn0jjB60uIy_TONCHQR3z6Axw;

    invoke-direct {p2, v0}, Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$Wdpn0jjB60uIy_TONCHQR3z6Axw;-><init>(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V

    .line 93
    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object p1

    sget-object p2, Lcom/mimikko/servant/service/filesystem/-$$Lambda$LrdWFJhvpMfKWIvlifO5Bn3r-p4;->INSTANCE:Lcom/mimikko/servant/service/filesystem/-$$Lambda$LrdWFJhvpMfKWIvlifO5Bn3r-p4;

    .line 94
    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->doOnNext(Lio/reactivex/functions/Consumer;)Lio/reactivex/Observable;

    move-result-object p1

    .line 95
    invoke-virtual {p1}, Lio/reactivex/Observable;->count()Lio/reactivex/Single;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-gtz v3, :cond_4

    .line 97
    iget-object p1, p0, Lcom/mimikko/servant/service/filesystem/FileManagerService;->djp:Lcom/mimikko/servant/service/filesystem/FileManagerService$FileTaskReceiver;

    invoke-virtual {p1, v0}, Lcom/mimikko/servant/service/filesystem/FileManagerService$FileTaskReceiver;->f(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V

    goto :goto_0

    :cond_1
    const-string v1, "command_cancel_notification"

    .line 99
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "extra_file_notification_id"

    const/4 v1, -0x1

    .line 100
    invoke-virtual {p2, p1, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const-string v1, "delete_file"

    const/4 v2, 0x1

    .line 101
    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 103
    invoke-virtual {v0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getUrl()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_2

    invoke-virtual {v0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getUrl()Ljava/lang/String;

    move-result-object p2

    const-string v1, "mimikko/download"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 104
    invoke-virtual {v0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getUrl()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ldef/bgw;->deleteFile(Ljava/lang/String;)Z

    .line 107
    :cond_2
    invoke-virtual {p0}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->getService()Landroid/app/Service;

    move-result-object p2

    invoke-virtual {p2}, Landroid/app/Service;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    const-string v0, "notification"

    invoke-virtual {p2, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/NotificationManager;

    if-eqz p2, :cond_4

    .line 109
    invoke-virtual {p2, p1}, Landroid/app/NotificationManager;->cancel(I)V

    goto :goto_0

    .line 113
    :cond_3
    :try_start_0
    new-instance p1, Lcom/mimikko/servant/service/filesystem/task/a$a;

    invoke-virtual {p0}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->getService()Landroid/app/Service;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/mimikko/servant/service/filesystem/task/a$a;-><init>(Landroid/content/Context;)V

    .line 114
    invoke-virtual {p1, v0}, Lcom/mimikko/servant/service/filesystem/task/a$a;->j(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)Lcom/mimikko/servant/service/filesystem/task/a$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/a$a;->ayA()Lcom/mimikko/servant/service/filesystem/task/a;

    move-result-object p1

    .line 115
    invoke-direct {p0, p1}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->a(Lcom/mimikko/servant/service/filesystem/task/a;)Z
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 117
    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :cond_4
    :goto_0
    return-void
.end method

.method public declared-synchronized e(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V
    .locals 2

    monitor-enter p0

    if-nez p1, :cond_0

    .line 221
    monitor-exit p0

    return-void

    .line 223
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/FileManagerService;->djo:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v0}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$fTIykLJov-CWexMjvFsEidUydBg;

    invoke-direct {v1, p1}, Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$fTIykLJov-CWexMjvFsEidUydBg;-><init>(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V

    .line 224
    invoke-virtual {v0, v1}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object v0

    .line 225
    invoke-virtual {v0}, Ldef/ib;->vi()Ldef/hv;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$-3Dk9yuStSyhzm9yUqjD9mBLrH8;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$-3Dk9yuStSyhzm9yUqjD9mBLrH8;-><init>(Lcom/mimikko/servant/service/filesystem/FileManagerService;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V

    .line 226
    invoke-virtual {v0, v1}, Ldef/hv;->d(Ldef/ij;)Ldef/hv;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 230
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 219
    monitor-exit p0

    throw p1
.end method

.method public onCreate()V
    .locals 2

    .line 69
    invoke-super {p0}, Lcom/mimikko/servant/service/a;->onCreate()V

    .line 70
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/FileManagerService;->djp:Lcom/mimikko/servant/service/filesystem/FileManagerService$FileTaskReceiver;

    iget-object v1, p0, Lcom/mimikko/servant/service/filesystem/FileManagerService;->diF:Landroid/app/Service;

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/service/filesystem/FileManagerService$FileTaskReceiver;->register(Landroid/content/Context;)V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 124
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/FileManagerService;->djo:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v0}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/service/filesystem/-$$Lambda$grOSHpvnij6w6_9s1HlPm5Wc440;->INSTANCE:Lcom/mimikko/servant/service/filesystem/-$$Lambda$grOSHpvnij6w6_9s1HlPm5Wc440;

    invoke-virtual {v0, v1}, Ldef/ib;->f(Ldef/ij;)V

    .line 125
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/FileManagerService;->djo:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 126
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/FileManagerService;->djp:Lcom/mimikko/servant/service/filesystem/FileManagerService$FileTaskReceiver;

    iget-object v1, p0, Lcom/mimikko/servant/service/filesystem/FileManagerService;->diF:Landroid/app/Service;

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/service/filesystem/FileManagerService$FileTaskReceiver;->unregister(Landroid/content/Context;)V

    .line 127
    invoke-super {p0}, Lcom/mimikko/servant/service/a;->onDestroy()V

    return-void
.end method

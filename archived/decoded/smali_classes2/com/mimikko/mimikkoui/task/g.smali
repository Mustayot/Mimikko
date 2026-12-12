.class public Lcom/mimikko/mimikkoui/task/g;
.super Ljava/lang/Object;
.source "TaskResolver.java"


# static fields
.field public static CONTENT_URI:Landroid/net/Uri; = null

.field public static final EXTRA_INDEX:Ljava/lang/String; = "index"

.field public static final EZ:Ljava/lang/String; = "value"

.field public static final cPA:Ljava/lang/String; = "method_update_task_event"

.field public static final cPB:Ljava/lang/String; = "method_remove_task_event"

.field public static final cPy:Ljava/lang/String; = "method_find_task_event"

.field public static final cPz:Ljava/lang/String; = "method_update_task_event_step"

.field public static mAppContext:Landroid/content/Context;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static a(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    const/4 v0, 0x0

    .line 36
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v1, Lcom/mimikko/mimikkoui/task/g;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p0, v1, p1, v0, p2}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object v0
.end method

.method static b(Lcom/mimikko/mimikkoui/task/TaskEvent;)Z
    .locals 2
    .param p0    # Lcom/mimikko/mimikkoui/task/TaskEvent;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 71
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 72
    const-class v1, Lcom/mimikko/mimikkoui/task/TaskEvent;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const-string v1, "value"

    .line 73
    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 74
    sget-object p0, Lcom/mimikko/mimikkoui/task/g;->mAppContext:Landroid/content/Context;

    const-string v1, "method_update_task_event"

    invoke-static {p0, v1, v0}, Lcom/mimikko/mimikkoui/task/g;->a(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string v0, "value"

    .line 76
    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static b(Lcom/mimikko/mimikkoui/task/TaskEvent;I)Z
    .locals 3
    .param p0    # Lcom/mimikko/mimikkoui/task/TaskEvent;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 56
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "value"

    .line 57
    iget v2, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->taskId:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "index"

    .line 58
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 59
    sget-object v1, Lcom/mimikko/mimikkoui/task/g;->mAppContext:Landroid/content/Context;

    const-string v2, "method_update_task_event_step"

    invoke-static {v1, v2, v0}, Lcom/mimikko/mimikkoui/task/g;->a(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v1, "value"

    .line 61
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 63
    iput p1, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->progress:I

    :cond_0
    return v0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method static c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;
    .locals 2
    .param p0    # Lcom/mimikko/mimikkoui/task/TaskType;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 44
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "value"

    .line 45
    iget p0, p0, Lcom/mimikko/mimikkoui/task/TaskType;->taskId:I

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 46
    sget-object p0, Lcom/mimikko/mimikkoui/task/g;->mAppContext:Landroid/content/Context;

    const-string v1, "method_find_task_event"

    invoke-static {p0, v1, v0}, Lcom/mimikko/mimikkoui/task/g;->a(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 48
    const-class v0, Lcom/mimikko/mimikkoui/task/TaskEvent;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const-string v0, "value"

    .line 49
    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p0

    check-cast p0, Lcom/mimikko/mimikkoui/task/TaskEvent;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static e(Lcom/mimikko/mimikkoui/task/TaskEvent;)Z
    .locals 2
    .param p0    # Lcom/mimikko/mimikkoui/task/TaskEvent;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 82
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 83
    const-class v1, Lcom/mimikko/mimikkoui/task/TaskEvent;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const-string v1, "value"

    .line 84
    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 85
    sget-object p0, Lcom/mimikko/mimikkoui/task/g;->mAppContext:Landroid/content/Context;

    const-string v1, "method_remove_task_event"

    invoke-static {p0, v1, v0}, Lcom/mimikko/mimikkoui/task/g;->a(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string v0, "value"

    .line 87
    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static init(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 29
    sput-object p0, Lcom/mimikko/mimikkoui/task/g;->mAppContext:Landroid/content/Context;

    .line 30
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "content://"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    sput-object p0, Lcom/mimikko/mimikkoui/task/g;->CONTENT_URI:Landroid/net/Uri;

    return-void
.end method

.class synthetic Lcom/mimikko/servant/receivers/ServantFileReceiver$2;
.super Ljava/lang/Object;
.source "ServantFileReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/receivers/ServantFileReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic dfZ:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 73
    invoke-static {}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->values()[Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/mimikko/servant/receivers/ServantFileReceiver$2;->dfZ:[I

    :try_start_0
    sget-object v0, Lcom/mimikko/servant/receivers/ServantFileReceiver$2;->dfZ:[I

    sget-object v1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->COMPLETE:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    invoke-virtual {v1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/mimikko/servant/receivers/ServantFileReceiver$2;->dfZ:[I

    sget-object v1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ERROR:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    invoke-virtual {v1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method

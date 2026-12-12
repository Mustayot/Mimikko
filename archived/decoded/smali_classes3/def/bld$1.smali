.class synthetic Ldef/bld$1;
.super Ljava/lang/Object;
.source "NotificationHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bld;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic dfZ:[I

.field static final synthetic djy:[I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 79
    invoke-static {}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->values()[Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Ldef/bld$1;->dfZ:[I

    const/4 v0, 0x1

    :try_start_0
    sget-object v1, Ldef/bld$1;->dfZ:[I

    sget-object v2, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->PREPARE_BEGIN:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    invoke-virtual {v2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ordinal()I

    move-result v2

    aput v0, v1, v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v1, 0x2

    :try_start_1
    sget-object v2, Ldef/bld$1;->dfZ:[I

    sget-object v3, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->PROGRESS:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    invoke-virtual {v3}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ordinal()I

    move-result v3

    aput v1, v2, v3
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v2, Ldef/bld$1;->dfZ:[I

    sget-object v3, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->PAUSE:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    invoke-virtual {v3}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ordinal()I

    move-result v3

    const/4 v4, 0x3

    aput v4, v2, v3
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v2, Ldef/bld$1;->dfZ:[I

    sget-object v3, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->PREPARE_COMPLETE:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    invoke-virtual {v3}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ordinal()I

    move-result v3

    const/4 v4, 0x4

    aput v4, v2, v3
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :try_start_4
    sget-object v2, Ldef/bld$1;->dfZ:[I

    sget-object v3, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->COMPLETE:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    invoke-virtual {v3}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ordinal()I

    move-result v3

    const/4 v4, 0x5

    aput v4, v2, v3
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :try_start_5
    sget-object v2, Ldef/bld$1;->dfZ:[I

    sget-object v3, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->CANCEL:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    invoke-virtual {v3}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ordinal()I

    move-result v3

    const/4 v4, 0x6

    aput v4, v2, v3
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    :try_start_6
    sget-object v2, Ldef/bld$1;->dfZ:[I

    sget-object v3, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ERROR:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    invoke-virtual {v3}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ordinal()I

    move-result v3

    const/4 v4, 0x7

    aput v4, v2, v3
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    .line 65
    :catch_6
    invoke-static {}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->values()[Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    move-result-object v2

    array-length v2, v2

    new-array v2, v2, [I

    sput-object v2, Ldef/bld$1;->djy:[I

    :try_start_7
    sget-object v2, Ldef/bld$1;->djy:[I

    sget-object v3, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->DOWNLOAD:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    invoke-virtual {v3}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_7

    :catch_7
    :try_start_8
    sget-object v0, Ldef/bld$1;->djy:[I

    sget-object v2, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->UNZIP:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    invoke-virtual {v2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_8

    :catch_8
    return-void
.end method

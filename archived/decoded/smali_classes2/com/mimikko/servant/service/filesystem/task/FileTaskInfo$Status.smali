.class public final enum Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;
.super Ljava/lang/Enum;
.source "FileTaskInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Status"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CANCEL:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

.field public static final enum COMPLETE:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

.field public static final enum ERROR:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

.field public static final enum PAUSE:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

.field public static final enum PREPARE_BEGIN:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

.field public static final enum PREPARE_COMPLETE:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

.field public static final enum PROGRESS:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

.field private static final synthetic djJ:[Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 17
    new-instance v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    const-string v1, "PREPARE_BEGIN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->PREPARE_BEGIN:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    .line 18
    new-instance v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    const-string v1, "PREPARE_COMPLETE"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->PREPARE_COMPLETE:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    .line 19
    new-instance v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    const-string v1, "PROGRESS"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->PROGRESS:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    .line 20
    new-instance v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    const-string v1, "PAUSE"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->PAUSE:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    .line 21
    new-instance v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    const-string v1, "COMPLETE"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->COMPLETE:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    .line 22
    new-instance v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    const-string v1, "CANCEL"

    const/4 v7, 0x5

    invoke-direct {v0, v1, v7}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->CANCEL:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    .line 23
    new-instance v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    const-string v1, "ERROR"

    const/4 v8, 0x6

    invoke-direct {v0, v1, v8}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ERROR:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    const/4 v0, 0x7

    .line 16
    new-array v0, v0, [Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    sget-object v1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->PREPARE_BEGIN:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->PREPARE_COMPLETE:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    aput-object v1, v0, v3

    sget-object v1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->PROGRESS:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    aput-object v1, v0, v4

    sget-object v1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->PAUSE:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    aput-object v1, v0, v5

    sget-object v1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->COMPLETE:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    aput-object v1, v0, v6

    sget-object v1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->CANCEL:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    aput-object v1, v0, v7

    sget-object v1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ERROR:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    aput-object v1, v0, v8

    sput-object v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->djJ:[Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 16
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;
    .locals 1

    .line 16
    const-class v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    return-object p0
.end method

.method public static values()[Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;
    .locals 1

    .line 16
    sget-object v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->djJ:[Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    invoke-virtual {v0}, [Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    return-object v0
.end method

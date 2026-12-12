.class public final enum Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;
.super Ljava/lang/Enum;
.source "FileTaskInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Type"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum DOWNLOAD:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

.field public static final enum UNZIP:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

.field private static final synthetic djK:[Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 13
    new-instance v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    const-string v1, "DOWNLOAD"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->DOWNLOAD:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    new-instance v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    const-string v1, "UNZIP"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->UNZIP:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    const/4 v0, 0x2

    .line 12
    new-array v0, v0, [Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    sget-object v1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->DOWNLOAD:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->UNZIP:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    aput-object v1, v0, v3

    sput-object v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->djK:[Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 12
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;
    .locals 1

    .line 12
    const-class v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    return-object p0
.end method

.method public static values()[Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;
    .locals 1

    .line 12
    sget-object v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->djK:[Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    invoke-virtual {v0}, [Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    return-object v0
.end method

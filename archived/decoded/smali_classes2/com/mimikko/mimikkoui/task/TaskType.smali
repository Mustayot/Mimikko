.class public final enum Lcom/mimikko/mimikkoui/task/TaskType;
.super Ljava/lang/Enum;
.source "TaskType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mimikko/mimikkoui/task/TaskType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum AMWAY_DAILY:Lcom/mimikko/mimikkoui/task/TaskType;

.field public static final enum APP_DRAWER:Lcom/mimikko/mimikkoui/task/TaskType;

.field public static final enum BANGUMI:Lcom/mimikko/mimikkoui/task/TaskType;

.field public static final enum CHECK_IN:Lcom/mimikko/mimikkoui/task/TaskType;

.field public static final enum CUSTOM_SKIN:Lcom/mimikko/mimikkoui/task/TaskType;

.field public static final enum GUIDE_SCHEDULE_BIRTHDAY:Lcom/mimikko/mimikkoui/task/TaskType;

.field public static final enum LAUNCHER_APP_INFO:Lcom/mimikko/mimikkoui/task/TaskType;

.field public static final enum MY_REWARD:Lcom/mimikko/mimikkoui/task/TaskType;

.field public static final enum MY_SERVANT:Lcom/mimikko/mimikkoui/task/TaskType;

.field public static final enum NEWS:Lcom/mimikko/mimikkoui/task/TaskType;

.field public static final enum OVERVIEW:Lcom/mimikko/mimikkoui/task/TaskType;

.field public static final enum OVERVIEW_QUICK_ENTRY:Lcom/mimikko/mimikkoui/task/TaskType;

.field public static final enum QUICK_MENU:Lcom/mimikko/mimikkoui/task/TaskType;

.field public static final enum SCHEDULE:Lcom/mimikko/mimikkoui/task/TaskType;

.field public static final enum STATION_WEATHER_PLUGIN:Lcom/mimikko/mimikkoui/task/TaskType;

.field public static final enum STORE:Lcom/mimikko/mimikkoui/task/TaskType;

.field public static final enum TASK_NOTE:Lcom/mimikko/mimikkoui/task/TaskType;

.field public static final enum USER_CENTER:Lcom/mimikko/mimikkoui/task/TaskType;

.field public static final enum WALLPAPER:Lcom/mimikko/mimikkoui/task/TaskType;

.field private static final cPC:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/mimikko/mimikkoui/task/TaskType;",
            ">;"
        }
    .end annotation
.end field

.field private static final cPD:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/mimikko/mimikkoui/task/TaskType;",
            ">;"
        }
    .end annotation
.end field

.field private static final synthetic cPE:[Lcom/mimikko/mimikkoui/task/TaskType;


# instance fields
.field public maxStep:I

.field public path:Ljava/lang/String;

.field public showFirst:Z

.field public taskId:I


# direct methods
.method static constructor <clinit>()V
    .locals 18

    .line 18
    new-instance v7, Lcom/mimikko/mimikkoui/task/TaskType;

    const-string v1, "QUICK_MENU"

    const-string v5, "@Launcher#home"

    const/4 v2, 0x0

    const/16 v3, 0x3e9

    const/4 v4, 0x6

    const/4 v6, 0x0

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/mimikko/mimikkoui/task/TaskType;-><init>(Ljava/lang/String;IIILjava/lang/String;Z)V

    sput-object v7, Lcom/mimikko/mimikkoui/task/TaskType;->QUICK_MENU:Lcom/mimikko/mimikkoui/task/TaskType;

    .line 19
    new-instance v0, Lcom/mimikko/mimikkoui/task/TaskType;

    const-string v9, "SCHEDULE"

    const-string v13, "@Launcher#Service"

    const/4 v10, 0x1

    const/16 v11, 0x7d1

    const/4 v12, 0x7

    const/4 v14, 0x0

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/mimikko/mimikkoui/task/TaskType;-><init>(Ljava/lang/String;IIILjava/lang/String;Z)V

    sput-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->SCHEDULE:Lcom/mimikko/mimikkoui/task/TaskType;

    .line 20
    new-instance v0, Lcom/mimikko/mimikkoui/task/TaskType;

    const-string v2, "LAUNCHER_APP_INFO"

    const-string v6, "@Launcher#home"

    const/4 v3, 0x2

    const/16 v4, 0x3ec

    const/4 v5, 0x2

    const/4 v7, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/mimikko/mimikkoui/task/TaskType;-><init>(Ljava/lang/String;IIILjava/lang/String;Z)V

    sput-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->LAUNCHER_APP_INFO:Lcom/mimikko/mimikkoui/task/TaskType;

    .line 21
    new-instance v0, Lcom/mimikko/mimikkoui/task/TaskType;

    const-string v9, "OVERVIEW"

    const-string v13, "@Launcher#home"

    const/4 v10, 0x3

    const/16 v11, 0x3eb

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/mimikko/mimikkoui/task/TaskType;-><init>(Ljava/lang/String;IIILjava/lang/String;Z)V

    sput-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->OVERVIEW:Lcom/mimikko/mimikkoui/task/TaskType;

    .line 22
    new-instance v0, Lcom/mimikko/mimikkoui/task/TaskType;

    const-string v2, "OVERVIEW_QUICK_ENTRY"

    const-string v6, "@Launcher#home"

    const/4 v3, 0x4

    const/16 v4, 0x7d7

    const/16 v5, 0x8

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/mimikko/mimikkoui/task/TaskType;-><init>(Ljava/lang/String;IIILjava/lang/String;Z)V

    sput-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->OVERVIEW_QUICK_ENTRY:Lcom/mimikko/mimikkoui/task/TaskType;

    .line 23
    new-instance v0, Lcom/mimikko/mimikkoui/task/TaskType;

    const-string v9, "CHECK_IN"

    const-string v13, "@Launcher#Service"

    const/4 v10, 0x5

    const/16 v11, 0x3ee

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/mimikko/mimikkoui/task/TaskType;-><init>(Ljava/lang/String;IIILjava/lang/String;Z)V

    sput-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->CHECK_IN:Lcom/mimikko/mimikkoui/task/TaskType;

    .line 24
    new-instance v0, Lcom/mimikko/mimikkoui/task/TaskType;

    const-string v2, "TASK_NOTE"

    const-string v6, "@Launcher#home"

    const/4 v3, 0x6

    const/16 v4, 0x3ed

    const/4 v5, 0x6

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/mimikko/mimikkoui/task/TaskType;-><init>(Ljava/lang/String;IIILjava/lang/String;Z)V

    sput-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->TASK_NOTE:Lcom/mimikko/mimikkoui/task/TaskType;

    .line 25
    new-instance v0, Lcom/mimikko/mimikkoui/task/TaskType;

    const-string v9, "APP_DRAWER"

    const-string v13, "@Launcher#home"

    const/4 v10, 0x7

    const/16 v11, 0x3ef

    const/4 v12, 0x6

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/mimikko/mimikkoui/task/TaskType;-><init>(Ljava/lang/String;IIILjava/lang/String;Z)V

    sput-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->APP_DRAWER:Lcom/mimikko/mimikkoui/task/TaskType;

    .line 26
    new-instance v0, Lcom/mimikko/mimikkoui/task/TaskType;

    const-string v2, "MY_SERVANT"

    const-string v6, "@Launcher#Service"

    const/16 v3, 0x8

    const/16 v4, 0x7d5

    const/4 v5, 0x7

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/mimikko/mimikkoui/task/TaskType;-><init>(Ljava/lang/String;IIILjava/lang/String;Z)V

    sput-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->MY_SERVANT:Lcom/mimikko/mimikkoui/task/TaskType;

    .line 27
    new-instance v0, Lcom/mimikko/mimikkoui/task/TaskType;

    const-string v9, "USER_CENTER"

    const-string v13, "@Launcher#Service"

    const/16 v10, 0x9

    const/16 v11, 0x7d3

    const/16 v12, 0xa

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/mimikko/mimikkoui/task/TaskType;-><init>(Ljava/lang/String;IIILjava/lang/String;Z)V

    sput-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->USER_CENTER:Lcom/mimikko/mimikkoui/task/TaskType;

    .line 28
    new-instance v0, Lcom/mimikko/mimikkoui/task/TaskType;

    const-string v2, "WALLPAPER"

    const-string v6, "@Launcher#Service"

    const/16 v3, 0xa

    const/16 v4, 0x7d4

    const/16 v5, 0x8

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/mimikko/mimikkoui/task/TaskType;-><init>(Ljava/lang/String;IIILjava/lang/String;Z)V

    sput-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->WALLPAPER:Lcom/mimikko/mimikkoui/task/TaskType;

    .line 29
    new-instance v0, Lcom/mimikko/mimikkoui/task/TaskType;

    const-string v9, "BANGUMI"

    const-string v13, "@Launcher#Service"

    const/16 v10, 0xb

    const/16 v11, 0x7d6

    const/4 v12, 0x7

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/mimikko/mimikkoui/task/TaskType;-><init>(Ljava/lang/String;IIILjava/lang/String;Z)V

    sput-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->BANGUMI:Lcom/mimikko/mimikkoui/task/TaskType;

    .line 30
    new-instance v0, Lcom/mimikko/mimikkoui/task/TaskType;

    const-string v2, "STORE"

    const-string v6, "@Launcher#Service"

    const/16 v3, 0xc

    const/16 v4, 0x7d9

    const/4 v5, 0x5

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/mimikko/mimikkoui/task/TaskType;-><init>(Ljava/lang/String;IIILjava/lang/String;Z)V

    sput-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->STORE:Lcom/mimikko/mimikkoui/task/TaskType;

    .line 31
    new-instance v0, Lcom/mimikko/mimikkoui/task/TaskType;

    const-string v9, "CUSTOM_SKIN"

    const-string v13, "@Launcher#Service"

    const/16 v10, 0xd

    const/16 v11, 0x7d8

    const/4 v12, 0x4

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/mimikko/mimikkoui/task/TaskType;-><init>(Ljava/lang/String;IIILjava/lang/String;Z)V

    sput-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->CUSTOM_SKIN:Lcom/mimikko/mimikkoui/task/TaskType;

    .line 32
    new-instance v0, Lcom/mimikko/mimikkoui/task/TaskType;

    const-string v2, "AMWAY_DAILY"

    const-string v6, "@Launcher#Service"

    const/16 v3, 0xe

    const/16 v4, 0x7db

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/mimikko/mimikkoui/task/TaskType;-><init>(Ljava/lang/String;IIILjava/lang/String;Z)V

    sput-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->AMWAY_DAILY:Lcom/mimikko/mimikkoui/task/TaskType;

    .line 33
    new-instance v0, Lcom/mimikko/mimikkoui/task/TaskType;

    const-string v9, "NEWS"

    const-string v13, "@Launcher#Service"

    const/16 v10, 0xf

    const/16 v11, 0x7da

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/mimikko/mimikkoui/task/TaskType;-><init>(Ljava/lang/String;IIILjava/lang/String;Z)V

    sput-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->NEWS:Lcom/mimikko/mimikkoui/task/TaskType;

    .line 38
    new-instance v0, Lcom/mimikko/mimikkoui/task/TaskType;

    const-string v2, "MY_REWARD"

    const-string v6, "/user/my_award"

    const/16 v3, 0x10

    const/16 v4, 0x7dc

    const/4 v5, 0x3

    const/4 v7, 0x1

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/mimikko/mimikkoui/task/TaskType;-><init>(Ljava/lang/String;IIILjava/lang/String;Z)V

    sput-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->MY_REWARD:Lcom/mimikko/mimikkoui/task/TaskType;

    .line 39
    new-instance v0, Lcom/mimikko/mimikkoui/task/TaskType;

    const-string v9, "GUIDE_SCHEDULE_BIRTHDAY"

    const-string v13, ""

    const/16 v10, 0x11

    const/16 v11, 0x2711

    const/4 v12, 0x1

    const/4 v14, 0x1

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/mimikko/mimikkoui/task/TaskType;-><init>(Ljava/lang/String;IIILjava/lang/String;Z)V

    sput-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->GUIDE_SCHEDULE_BIRTHDAY:Lcom/mimikko/mimikkoui/task/TaskType;

    .line 40
    new-instance v0, Lcom/mimikko/mimikkoui/task/TaskType;

    const-string v2, "STATION_WEATHER_PLUGIN"

    const-string v6, ""

    const/16 v3, 0x12

    const/16 v4, 0x2712

    const/4 v5, 0x1

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/mimikko/mimikkoui/task/TaskType;-><init>(Ljava/lang/String;IIILjava/lang/String;Z)V

    sput-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->STATION_WEATHER_PLUGIN:Lcom/mimikko/mimikkoui/task/TaskType;

    const/16 v0, 0x13

    .line 16
    new-array v0, v0, [Lcom/mimikko/mimikkoui/task/TaskType;

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->QUICK_MENU:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->SCHEDULE:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v3, 0x1

    aput-object v1, v0, v3

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->LAUNCHER_APP_INFO:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v4, 0x2

    aput-object v1, v0, v4

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->OVERVIEW:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v5, 0x3

    aput-object v1, v0, v5

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->OVERVIEW_QUICK_ENTRY:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v6, 0x4

    aput-object v1, v0, v6

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->CHECK_IN:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v7, 0x5

    aput-object v1, v0, v7

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->TASK_NOTE:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v8, 0x6

    aput-object v1, v0, v8

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->APP_DRAWER:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v9, 0x7

    aput-object v1, v0, v9

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->MY_SERVANT:Lcom/mimikko/mimikkoui/task/TaskType;

    const/16 v10, 0x8

    aput-object v1, v0, v10

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->USER_CENTER:Lcom/mimikko/mimikkoui/task/TaskType;

    const/16 v11, 0x9

    aput-object v1, v0, v11

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->WALLPAPER:Lcom/mimikko/mimikkoui/task/TaskType;

    const/16 v12, 0xa

    aput-object v1, v0, v12

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->BANGUMI:Lcom/mimikko/mimikkoui/task/TaskType;

    const/16 v13, 0xb

    aput-object v1, v0, v13

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->STORE:Lcom/mimikko/mimikkoui/task/TaskType;

    const/16 v14, 0xc

    aput-object v1, v0, v14

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->CUSTOM_SKIN:Lcom/mimikko/mimikkoui/task/TaskType;

    const/16 v15, 0xd

    aput-object v1, v0, v15

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->AMWAY_DAILY:Lcom/mimikko/mimikkoui/task/TaskType;

    const/16 v16, 0xe

    aput-object v1, v0, v16

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->NEWS:Lcom/mimikko/mimikkoui/task/TaskType;

    const/16 v17, 0xf

    aput-object v1, v0, v17

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->MY_REWARD:Lcom/mimikko/mimikkoui/task/TaskType;

    const/16 v17, 0x10

    aput-object v1, v0, v17

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->GUIDE_SCHEDULE_BIRTHDAY:Lcom/mimikko/mimikkoui/task/TaskType;

    const/16 v17, 0x11

    aput-object v1, v0, v17

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->STATION_WEATHER_PLUGIN:Lcom/mimikko/mimikkoui/task/TaskType;

    const/16 v17, 0x12

    aput-object v1, v0, v17

    sput-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->cPE:[Lcom/mimikko/mimikkoui/task/TaskType;

    .line 60
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->cPD:Landroid/util/SparseArray;

    .line 62
    new-instance v0, Ljava/util/HashSet;

    const/16 v1, 0x10

    new-array v1, v1, [Lcom/mimikko/mimikkoui/task/TaskType;

    sget-object v17, Lcom/mimikko/mimikkoui/task/TaskType;->QUICK_MENU:Lcom/mimikko/mimikkoui/task/TaskType;

    aput-object v17, v1, v2

    sget-object v2, Lcom/mimikko/mimikkoui/task/TaskType;->SCHEDULE:Lcom/mimikko/mimikkoui/task/TaskType;

    aput-object v2, v1, v3

    sget-object v2, Lcom/mimikko/mimikkoui/task/TaskType;->LAUNCHER_APP_INFO:Lcom/mimikko/mimikkoui/task/TaskType;

    aput-object v2, v1, v4

    sget-object v2, Lcom/mimikko/mimikkoui/task/TaskType;->OVERVIEW:Lcom/mimikko/mimikkoui/task/TaskType;

    aput-object v2, v1, v5

    sget-object v2, Lcom/mimikko/mimikkoui/task/TaskType;->OVERVIEW_QUICK_ENTRY:Lcom/mimikko/mimikkoui/task/TaskType;

    aput-object v2, v1, v6

    sget-object v2, Lcom/mimikko/mimikkoui/task/TaskType;->CHECK_IN:Lcom/mimikko/mimikkoui/task/TaskType;

    aput-object v2, v1, v7

    sget-object v2, Lcom/mimikko/mimikkoui/task/TaskType;->TASK_NOTE:Lcom/mimikko/mimikkoui/task/TaskType;

    aput-object v2, v1, v8

    sget-object v2, Lcom/mimikko/mimikkoui/task/TaskType;->APP_DRAWER:Lcom/mimikko/mimikkoui/task/TaskType;

    aput-object v2, v1, v9

    sget-object v2, Lcom/mimikko/mimikkoui/task/TaskType;->MY_SERVANT:Lcom/mimikko/mimikkoui/task/TaskType;

    aput-object v2, v1, v10

    sget-object v2, Lcom/mimikko/mimikkoui/task/TaskType;->USER_CENTER:Lcom/mimikko/mimikkoui/task/TaskType;

    aput-object v2, v1, v11

    sget-object v2, Lcom/mimikko/mimikkoui/task/TaskType;->BANGUMI:Lcom/mimikko/mimikkoui/task/TaskType;

    aput-object v2, v1, v12

    sget-object v2, Lcom/mimikko/mimikkoui/task/TaskType;->WALLPAPER:Lcom/mimikko/mimikkoui/task/TaskType;

    aput-object v2, v1, v13

    sget-object v2, Lcom/mimikko/mimikkoui/task/TaskType;->STORE:Lcom/mimikko/mimikkoui/task/TaskType;

    aput-object v2, v1, v14

    sget-object v2, Lcom/mimikko/mimikkoui/task/TaskType;->CUSTOM_SKIN:Lcom/mimikko/mimikkoui/task/TaskType;

    aput-object v2, v1, v15

    sget-object v2, Lcom/mimikko/mimikkoui/task/TaskType;->NEWS:Lcom/mimikko/mimikkoui/task/TaskType;

    aput-object v2, v1, v16

    sget-object v2, Lcom/mimikko/mimikkoui/task/TaskType;->MY_REWARD:Lcom/mimikko/mimikkoui/task/TaskType;

    const/16 v3, 0xf

    aput-object v2, v1, v3

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->cPC:Ljava/util/Set;

    .line 66
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-ge v0, v1, :cond_0

    .line 67
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->cPC:Ljava/util/Set;

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->TASK_NOTE:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIILjava/lang/String;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    .line 51
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 52
    iput p3, p0, Lcom/mimikko/mimikkoui/task/TaskType;->taskId:I

    .line 53
    iput p4, p0, Lcom/mimikko/mimikkoui/task/TaskType;->maxStep:I

    .line 54
    iput-object p5, p0, Lcom/mimikko/mimikkoui/task/TaskType;->path:Ljava/lang/String;

    .line 55
    iput-boolean p6, p0, Lcom/mimikko/mimikkoui/task/TaskType;->showFirst:Z

    return-void
.end method

.method public static fromId(I)Lcom/mimikko/mimikkoui/task/TaskType;
    .locals 6
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 73
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->cPD:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 74
    invoke-static {}, Lcom/mimikko/mimikkoui/task/TaskType;->values()[Lcom/mimikko/mimikkoui/task/TaskType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 75
    sget-object v4, Lcom/mimikko/mimikkoui/task/TaskType;->cPD:Landroid/util/SparseArray;

    iget v5, v3, Lcom/mimikko/mimikkoui/task/TaskType;->taskId:I

    invoke-virtual {v4, v5, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 78
    :cond_0
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->cPD:Landroid/util/SparseArray;

    invoke-virtual {v0, p0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/mimikko/mimikkoui/task/TaskType;

    return-object p0
.end method

.method public static hasSupportedTask(I)Z
    .locals 1

    .line 82
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->cPC:Ljava/util/Set;

    invoke-static {p0}, Lcom/mimikko/mimikkoui/task/TaskType;->fromId(I)Lcom/mimikko/mimikkoui/task/TaskType;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mimikko/mimikkoui/task/TaskType;
    .locals 1

    .line 16
    const-class v0, Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mimikko/mimikkoui/task/TaskType;

    return-object p0
.end method

.method public static values()[Lcom/mimikko/mimikkoui/task/TaskType;
    .locals 1

    .line 16
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->cPE:[Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0}, [Lcom/mimikko/mimikkoui/task/TaskType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mimikko/mimikkoui/task/TaskType;

    return-object v0
.end method

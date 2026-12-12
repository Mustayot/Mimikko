.class public final enum Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;
.super Ljava/lang/Enum;
.source "ScheduleType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

.field public static final enum BAN:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

.field public static final enum BIRTHDAY:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

.field public static final enum BREAKFAST:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

.field public static final enum CUSTOM:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

.field public static final enum DATE:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

.field public static final enum DINNER:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

.field public static final enum GOODNIGHT:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

.field public static final enum GOOD_EVENING:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

.field public static final enum GOOD_MORNING:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

.field public static final enum HOMEWORK:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

.field public static final enum JOB:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

.field public static final enum LUNCH:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

.field public static final enum SCHOOL:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

.field public static final enum WORK:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;


# instance fields
.field private action:Ljava/lang/String;

.field private category:Ljava/lang/String;

.field private colorResId:I

.field private defaultHour:I

.field private defaultMinute:I

.field private docResId:I

.field private iconResId:I

.field private labelResId:I

.field private multiType:Z

.field private repeat:Z

.field private repeatTime:I

.field private visible:Z


# direct methods
.method static constructor <clinit>()V
    .locals 31

    .line 12
    new-instance v15, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const-string v1, "GOOD_MORNING"

    sget v3, Lcom/mimikko/mimikkoui/schedule_library/R$drawable;->ic_schedule_good_morning_60dp:I

    sget v4, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_doc_good_morning:I

    sget v5, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_label_good_morning:I

    sget v8, Lcom/mimikko/mimikkoui/schedule_library/R$color;->schedule_bg_morning:I

    const-string v9, "good_morning"

    const-string v10, "morning"

    sget v12, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->WEEKDAY_EVERY_DAY:I

    const/4 v2, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    const/4 v11, 0x1

    const/4 v13, 0x0

    const/4 v14, 0x1

    move-object v0, v15

    invoke-direct/range {v0 .. v14}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;-><init>(Ljava/lang/String;IIIIIIILjava/lang/String;Ljava/lang/String;ZIZZ)V

    sput-object v15, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->GOOD_MORNING:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    .line 16
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const-string v17, "GOOD_EVENING"

    sget v19, Lcom/mimikko/mimikkoui/schedule_library/R$drawable;->ic_schedule_good_evening_60dp:I

    sget v20, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_doc_good_evening:I

    sget v21, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_label_good_evening:I

    sget v24, Lcom/mimikko/mimikkoui/schedule_library/R$color;->schedule_bg_night:I

    const-string v25, "good_evening"

    const-string v26, "night"

    sget v28, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->WEEKDAY_EVERY_DAY:I

    const/16 v18, 0x1

    const/16 v22, 0x16

    const/16 v23, 0x0

    const/16 v27, 0x1

    const/16 v29, 0x0

    const/16 v30, 0x1

    move-object/from16 v16, v0

    invoke-direct/range {v16 .. v30}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;-><init>(Ljava/lang/String;IIIIIIILjava/lang/String;Ljava/lang/String;ZIZZ)V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->GOOD_EVENING:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    .line 20
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const-string v2, "BREAKFAST"

    sget v4, Lcom/mimikko/mimikkoui/schedule_library/R$drawable;->ic_schedule_breakfast_60dp:I

    sget v5, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_doc_breakfast:I

    sget v6, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_label_breakfast:I

    sget v9, Lcom/mimikko/mimikkoui/schedule_library/R$color;->schedule_bg_morning:I

    const-string v10, "breakfast"

    const-string v11, "breakfast"

    sget v13, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->WEEKDAY_EVERY_DAY:I

    const/4 v3, 0x2

    const/16 v7, 0x8

    const/16 v8, 0x1e

    const/4 v12, 0x1

    const/4 v14, 0x0

    const/4 v15, 0x1

    move-object v1, v0

    invoke-direct/range {v1 .. v15}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;-><init>(Ljava/lang/String;IIIIIIILjava/lang/String;Ljava/lang/String;ZIZZ)V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->BREAKFAST:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    .line 24
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const-string v17, "LUNCH"

    sget v19, Lcom/mimikko/mimikkoui/schedule_library/R$drawable;->ic_schedule_lunch_60dp:I

    sget v20, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_doc_lunch:I

    sget v21, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_label_lunch:I

    sget v24, Lcom/mimikko/mimikkoui/schedule_library/R$color;->schedule_bg_noon:I

    const-string v25, "lunch"

    const-string v26, "lunch"

    sget v28, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->WEEKDAY_EVERY_DAY:I

    const/16 v18, 0x3

    const/16 v22, 0xc

    move-object/from16 v16, v0

    invoke-direct/range {v16 .. v30}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;-><init>(Ljava/lang/String;IIIIIIILjava/lang/String;Ljava/lang/String;ZIZZ)V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->LUNCH:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    .line 28
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const-string v2, "DINNER"

    sget v4, Lcom/mimikko/mimikkoui/schedule_library/R$drawable;->ic_schedule_dinner_60dp:I

    sget v5, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_doc_dinner:I

    sget v6, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_label_dinner:I

    sget v9, Lcom/mimikko/mimikkoui/schedule_library/R$color;->schedule_bg_evening:I

    const-string v10, "dinner"

    const-string v11, "dinner"

    sget v13, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->WEEKDAY_EVERY_DAY:I

    const/4 v3, 0x4

    const/16 v7, 0x12

    move-object v1, v0

    invoke-direct/range {v1 .. v15}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;-><init>(Ljava/lang/String;IIIIIIILjava/lang/String;Ljava/lang/String;ZIZZ)V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->DINNER:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    .line 32
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const-string v17, "SCHOOL"

    sget v19, Lcom/mimikko/mimikkoui/schedule_library/R$drawable;->ic_schedule_school_60dp:I

    sget v20, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_doc_school:I

    sget v21, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_label_school:I

    sget v24, Lcom/mimikko/mimikkoui/schedule_library/R$color;->schedule_bg_afernoon:I

    const-string v25, "school"

    const-string v26, "school_go"

    sget v28, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->WEEKDAY_WORK_DAY:I

    const/16 v18, 0x5

    const/16 v22, 0x7

    const/16 v23, 0x1e

    move-object/from16 v16, v0

    invoke-direct/range {v16 .. v30}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;-><init>(Ljava/lang/String;IIIIIIILjava/lang/String;Ljava/lang/String;ZIZZ)V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->SCHOOL:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    .line 36
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const-string v2, "JOB"

    sget v4, Lcom/mimikko/mimikkoui/schedule_library/R$drawable;->ic_schedule_job_60dp:I

    sget v5, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_doc_job:I

    sget v6, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_label_job:I

    sget v9, Lcom/mimikko/mimikkoui/schedule_library/R$color;->schedule_bg_morning:I

    const-string v10, "job"

    const-string v11, "work_go"

    sget v13, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->WEEKDAY_WORK_DAY:I

    const/4 v3, 0x6

    const/16 v7, 0x8

    const/4 v8, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v15}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;-><init>(Ljava/lang/String;IIIIIIILjava/lang/String;Ljava/lang/String;ZIZZ)V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->JOB:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    .line 40
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const-string v17, "WORK"

    sget v19, Lcom/mimikko/mimikkoui/schedule_library/R$drawable;->ic_schedule_work_60dp:I

    sget v20, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_doc_work:I

    sget v21, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_label_work:I

    sget v24, Lcom/mimikko/mimikkoui/schedule_library/R$color;->schedule_bg_night:I

    const-string v25, "work"

    const-string v26, "work"

    sget v28, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->WEEKDAY_WORK_DAY:I

    const/16 v18, 0x7

    const/16 v22, 0x10

    const/16 v23, 0x0

    move-object/from16 v16, v0

    invoke-direct/range {v16 .. v30}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;-><init>(Ljava/lang/String;IIIIIIILjava/lang/String;Ljava/lang/String;ZIZZ)V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->WORK:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    .line 44
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const-string v2, "HOMEWORK"

    sget v4, Lcom/mimikko/mimikkoui/schedule_library/R$drawable;->ic_schedule_homework_60dp:I

    sget v5, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_doc_homework:I

    sget v6, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_label_homework:I

    sget v9, Lcom/mimikko/mimikkoui/schedule_library/R$color;->schedule_bg_afernoon:I

    const-string v10, "homework"

    const-string v11, "homework"

    sget v13, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->WEEKDAY_WORK_DAY:I

    const/16 v3, 0x8

    const/16 v7, 0x12

    move-object v1, v0

    invoke-direct/range {v1 .. v15}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;-><init>(Ljava/lang/String;IIIIIIILjava/lang/String;Ljava/lang/String;ZIZZ)V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->HOMEWORK:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    .line 48
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const-string v17, "DATE"

    sget v19, Lcom/mimikko/mimikkoui/schedule_library/R$drawable;->ic_schedule_date_60dp:I

    sget v20, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_doc_date:I

    sget v21, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_label_date:I

    sget v24, Lcom/mimikko/mimikkoui/schedule_library/R$color;->schedule_bg_morning:I

    const-string v25, "date"

    const-string v26, "invite"

    const/16 v18, 0x9

    const/16 v22, 0xb

    const/16 v27, 0x0

    const/16 v28, 0x0

    move-object/from16 v16, v0

    invoke-direct/range {v16 .. v30}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;-><init>(Ljava/lang/String;IIIIIIILjava/lang/String;Ljava/lang/String;ZIZZ)V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->DATE:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    .line 52
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const-string v2, "CUSTOM"

    sget v4, Lcom/mimikko/mimikkoui/schedule_library/R$drawable;->ic_schedule_custom_60dp:I

    sget v5, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_doc_custom:I

    sget v6, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_label_custom:I

    sget v9, Lcom/mimikko/mimikkoui/schedule_library/R$color;->schedule_bg_afernoon:I

    const-string v10, "custom"

    const-string v11, "schedule"

    sget v13, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->WEEKDAY_EVERY_DAY:I

    const/16 v3, 0xa

    const/16 v7, 0x8

    const/4 v14, 0x1

    move-object v1, v0

    invoke-direct/range {v1 .. v15}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;-><init>(Ljava/lang/String;IIIIIIILjava/lang/String;Ljava/lang/String;ZIZZ)V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->CUSTOM:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    .line 56
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const-string v17, "BIRTHDAY"

    sget v19, Lcom/mimikko/mimikkoui/schedule_library/R$drawable;->ic_schedule_birthday_60dp:I

    sget v20, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_doc_birthday:I

    sget v21, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_label_birthday:I

    sget v24, Lcom/mimikko/mimikkoui/schedule_library/R$color;->schedule_bg_evening:I

    const-string v25, "birthday"

    const-string v26, "birthday_friend"

    const/16 v18, 0xb

    const/16 v22, 0x9

    move-object/from16 v16, v0

    invoke-direct/range {v16 .. v30}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;-><init>(Ljava/lang/String;IIIIIIILjava/lang/String;Ljava/lang/String;ZIZZ)V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->BIRTHDAY:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    .line 60
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const-string v2, "BAN"

    sget v4, Lcom/mimikko/mimikkoui/schedule_library/R$drawable;->ic_schedule_custom_60dp:I

    sget v5, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_doc_custom:I

    sget v6, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_label_ban:I

    sget v9, Lcom/mimikko/mimikkoui/schedule_library/R$color;->schedule_bg_evening:I

    const-string v10, "ban"

    const-string v11, "ban_update"

    sget v13, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->WEEKDAY_EVERY_DAY:I

    const/16 v3, 0xc

    const/16 v7, 0x12

    const/4 v14, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v15}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;-><init>(Ljava/lang/String;IIIIIIILjava/lang/String;Ljava/lang/String;ZIZZ)V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->BAN:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    .line 64
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const-string v17, "GOODNIGHT"

    sget v19, Lcom/mimikko/mimikkoui/schedule_library/R$drawable;->ic_schedule_custom_60dp:I

    sget v20, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_doc_custom:I

    sget v21, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_label_custom:I

    sget v24, Lcom/mimikko/mimikkoui/schedule_library/R$color;->schedule_bg_evening:I

    const-string v25, "goodnight"

    const-string v26, "sleepy"

    sget v28, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->WEEKDAY_EVERY_DAY:I

    const/16 v18, 0xd

    const/16 v22, 0x16

    const/16 v23, 0x37

    const/16 v27, 0x1

    const/16 v30, 0x0

    move-object/from16 v16, v0

    invoke-direct/range {v16 .. v30}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;-><init>(Ljava/lang/String;IIIIIIILjava/lang/String;Ljava/lang/String;ZIZZ)V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->GOODNIGHT:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const/16 v0, 0xe

    .line 11
    new-array v0, v0, [Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->GOOD_MORNING:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->GOOD_EVENING:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->BREAKFAST:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->LUNCH:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->DINNER:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->SCHOOL:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->JOB:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const/4 v2, 0x6

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->WORK:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const/4 v2, 0x7

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->HOMEWORK:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const/16 v2, 0x8

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->DATE:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const/16 v2, 0x9

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->CUSTOM:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const/16 v2, 0xa

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->BIRTHDAY:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const/16 v2, 0xb

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->BAN:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const/16 v2, 0xc

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->GOODNIGHT:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    const/16 v2, 0xd

    aput-object v1, v0, v2

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->$VALUES:[Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIIIIIILjava/lang/String;Ljava/lang/String;ZIZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIIII",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "ZIZZ)V"
        }
    .end annotation

    .line 107
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 108
    iput p3, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->iconResId:I

    .line 109
    iput p4, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->docResId:I

    .line 110
    iput p5, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->labelResId:I

    .line 111
    iput p6, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->defaultHour:I

    .line 112
    iput p7, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->defaultMinute:I

    .line 113
    iput p8, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->colorResId:I

    .line 114
    iput-object p9, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->category:Ljava/lang/String;

    .line 115
    iput-object p10, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->action:Ljava/lang/String;

    .line 116
    iput-boolean p11, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->repeat:Z

    .line 117
    iput p12, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->repeatTime:I

    .line 118
    iput-boolean p13, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->multiType:Z

    .line 119
    iput-boolean p14, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->visible:Z

    return-void
.end method

.method public static getTypeByCategory(Ljava/lang/String;)Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;
    .locals 3

    .line 95
    invoke-static {}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->values()[Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v0

    const/4 v1, 0x0

    .line 96
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    .line 97
    aget-object v2, v0, v1

    iget-object v2, v2, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->category:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 98
    aget-object p0, v0, v1

    return-object p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;
    .locals 1

    .line 11
    const-class v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    return-object p0
.end method

.method public static values()[Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;
    .locals 1

    .line 11
    sget-object v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->$VALUES:[Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    invoke-virtual {v0}, [Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    return-object v0
.end method


# virtual methods
.method public getAction()Ljava/lang/String;
    .locals 1

    .line 187
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->action:Ljava/lang/String;

    return-object v0
.end method

.method public getCategory()Ljava/lang/String;
    .locals 1

    .line 179
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->category:Ljava/lang/String;

    return-object v0
.end method

.method public getColorResId()I
    .locals 1

    .line 171
    iget v0, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->colorResId:I

    return v0
.end method

.method public getDefaultHour()I
    .locals 1

    .line 155
    iget v0, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->defaultHour:I

    return v0
.end method

.method public getDefaultMinute()I
    .locals 1

    .line 163
    iget v0, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->defaultMinute:I

    return v0
.end method

.method public getDocResId()I
    .locals 1

    .line 139
    iget v0, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->docResId:I

    return v0
.end method

.method public getIconResId()I
    .locals 1

    .line 131
    iget v0, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->iconResId:I

    return v0
.end method

.method public getLabelResId()I
    .locals 1

    .line 147
    iget v0, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->labelResId:I

    return v0
.end method

.method public getRepeatTime()I
    .locals 1

    .line 123
    iget v0, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->repeatTime:I

    return v0
.end method

.method public isMultiType()Z
    .locals 1

    .line 203
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->multiType:Z

    return v0
.end method

.method public isRepeat()Z
    .locals 1

    .line 195
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->repeat:Z

    return v0
.end method

.method public isVisible()Z
    .locals 1

    .line 211
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->visible:Z

    return v0
.end method

.method public setAction(Ljava/lang/String;)V
    .locals 0

    .line 191
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->action:Ljava/lang/String;

    return-void
.end method

.method public setCategory(Ljava/lang/String;)V
    .locals 0

    .line 183
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->category:Ljava/lang/String;

    return-void
.end method

.method public setColorResId(I)V
    .locals 0

    .line 175
    iput p1, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->colorResId:I

    return-void
.end method

.method public setDefaultHour(I)V
    .locals 0

    .line 159
    iput p1, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->defaultHour:I

    return-void
.end method

.method public setDefaultMinute(I)V
    .locals 0

    .line 167
    iput p1, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->defaultMinute:I

    return-void
.end method

.method public setDocResId(I)V
    .locals 0

    .line 143
    iput p1, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->docResId:I

    return-void
.end method

.method public setIconResId(I)V
    .locals 0

    .line 135
    iput p1, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->iconResId:I

    return-void
.end method

.method public setLabelResId(I)V
    .locals 0

    .line 151
    iput p1, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->labelResId:I

    return-void
.end method

.method public setMultiType(Z)V
    .locals 0

    .line 207
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->multiType:Z

    return-void
.end method

.method public setRepeat(Z)V
    .locals 0

    .line 199
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->repeat:Z

    return-void
.end method

.method public setRepeatTime(I)V
    .locals 0

    .line 127
    iput p1, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->repeatTime:I

    return-void
.end method

.method public setVisible(Z)V
    .locals 0

    .line 215
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->visible:Z

    return-void
.end method

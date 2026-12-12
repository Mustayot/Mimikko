.class public final enum Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;
.super Ljava/lang/Enum;
.source "ScheduleUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "WeekDay"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

.field public static final enum FRI:Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

.field public static final enum MON:Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

.field public static final enum SAT:Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

.field public static final enum SUN:Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

.field public static final enum THU:Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

.field public static final enum TUE:Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

.field public static final enum WED:Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;


# instance fields
.field private mask:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 55
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    const-string v1, "SUN"

    const/4 v2, 0x0

    const/high16 v3, 0x1000000

    invoke-direct {v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->SUN:Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    .line 56
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    const-string v1, "MON"

    const/4 v3, 0x1

    const/high16 v4, 0x100000

    invoke-direct {v0, v1, v3, v4}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->MON:Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    .line 57
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    const-string v1, "TUE"

    const/4 v4, 0x2

    const/high16 v5, 0x10000

    invoke-direct {v0, v1, v4, v5}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->TUE:Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    .line 58
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    const-string v1, "WED"

    const/4 v5, 0x3

    const/16 v6, 0x1000

    invoke-direct {v0, v1, v5, v6}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->WED:Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    .line 59
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    const-string v1, "THU"

    const/4 v6, 0x4

    const/16 v7, 0x100

    invoke-direct {v0, v1, v6, v7}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->THU:Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    .line 60
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    const-string v1, "FRI"

    const/4 v7, 0x5

    const/16 v8, 0x10

    invoke-direct {v0, v1, v7, v8}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->FRI:Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    .line 61
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    const-string v1, "SAT"

    const/4 v8, 0x6

    invoke-direct {v0, v1, v8, v3}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->SAT:Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    const/4 v0, 0x7

    .line 54
    new-array v0, v0, [Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->SUN:Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->MON:Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    aput-object v1, v0, v3

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->TUE:Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    aput-object v1, v0, v4

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->WED:Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    aput-object v1, v0, v5

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->THU:Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    aput-object v1, v0, v6

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->FRI:Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    aput-object v1, v0, v7

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->SAT:Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    aput-object v1, v0, v8

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->$VALUES:[Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 65
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 66
    iput p3, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->mask:I

    return-void
.end method

.method static synthetic access$000(Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;)I
    .locals 0

    .line 54
    iget p0, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->mask:I

    return p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;
    .locals 1

    .line 54
    const-class v0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    return-object p0
.end method

.method public static values()[Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;
    .locals 1

    .line 54
    sget-object v0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->$VALUES:[Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    invoke-virtual {v0}, [Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    return-object v0
.end method


# virtual methods
.method public getMask()I
    .locals 1

    .line 71
    iget v0, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->mask:I

    return v0
.end method

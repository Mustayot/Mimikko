.class public Ldef/bkr;
.super Ljava/lang/Object;
.source "Utils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bkr$b;,
        Ldef/bkr$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "Schedule#Utils"

.field private static final dcd:I = 0x7

.field public static final ddF:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final ddG:[Ljava/lang/String;

.field private static final ddH:I = 0x18

.field private static final ddI:I = 0x3c

.field private static ddJ:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

.field private static ddK:Landroid/graphics/Point;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const-string v0, "\u52a9\u624b\u8bed\u97f3"

    const-string v1, "\u9ed8\u8ba4\u94c3\u58f0"

    const-string v2, "\u672c\u5730\u97f3\u4e50"

    const-string v3, "\u4ec5\u9707\u52a8"

    .line 56
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Ldef/bkr;->ddF:Ljava/util/List;

    const-string v1, "\u65e5"

    const-string v2, "\u4e00"

    const-string v3, "\u4e8c"

    const-string v4, "\u4e09"

    const-string v5, "\u56db"

    const-string v6, "\u4e94"

    const-string v7, "\u516d"

    .line 57
    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/bkr;->ddG:[Ljava/lang/String;

    .line 63
    sget-object v0, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->SERVANT:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    sput-object v0, Ldef/bkr;->ddJ:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    .line 64
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    sput-object v0, Ldef/bkr;->ddK:Landroid/graphics/Point;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static synthetic a(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)I
    .locals 5

    .line 382
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 383
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 384
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getTimeLong()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 385
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getTimeLong()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/16 v2, 0xb

    .line 386
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v3

    mul-int/lit8 v3, v3, 0x64

    const/16 v4, 0xc

    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v0

    add-int/2addr v3, v0

    .line 387
    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x64

    invoke-virtual {v1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v1

    add-int/2addr v0, v1

    .line 388
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->isEnabled()Z

    move-result p0

    .line 389
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->isEnabled()Z

    move-result p1

    const/4 v1, 0x1

    const/4 v2, -0x1

    if-eqz p0, :cond_0

    if-nez p1, :cond_0

    const/4 p0, -0x1

    goto :goto_0

    :cond_0
    if-nez p0, :cond_1

    if-eqz p1, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_3

    if-le v3, v0, :cond_2

    const/4 p0, 0x1

    goto :goto_1

    :cond_2
    const/4 p0, -0x1

    :cond_3
    :goto_1
    return p0
.end method

.method public static a(Landroid/content/Context;IILdef/bkr$b;)Landroid/view/View;
    .locals 5

    .line 104
    sget-object v0, Ldef/bkr;->ddK:Landroid/graphics/Point;

    iput p1, v0, Landroid/graphics/Point;->x:I

    .line 105
    sget-object v0, Ldef/bkr;->ddK:Landroid/graphics/Point;

    iput p2, v0, Landroid/graphics/Point;->y:I

    .line 107
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    sget v0, Lcom/mimikko/schedule/c$l;->view_double_wheel_pickers:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p0

    .line 108
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 109
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const/16 v4, 0x18

    if-ge v3, v4, :cond_0

    .line 112
    invoke-static {v3}, Ldef/bkr;->oB(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    const/16 v3, 0x3c

    if-ge v2, v3, :cond_1

    .line 115
    invoke-static {v2}, Ldef/bkr;->oB(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 117
    :cond_1
    sget v2, Lcom/mimikko/schedule/c$i;->schedule_left_picker:I

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/aigestudio/wheelpicker/WheelPicker;

    .line 118
    sget v3, Lcom/mimikko/schedule/c$i;->schedule_right_picker:I

    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/aigestudio/wheelpicker/WheelPicker;

    .line 119
    invoke-virtual {v2, v0}, Lcom/aigestudio/wheelpicker/WheelPicker;->setData(Ljava/util/List;)V

    .line 120
    invoke-virtual {v2, p1}, Lcom/aigestudio/wheelpicker/WheelPicker;->setSelectedItemPosition(I)V

    .line 121
    invoke-virtual {v3, v1}, Lcom/aigestudio/wheelpicker/WheelPicker;->setData(Ljava/util/List;)V

    .line 122
    invoke-virtual {v3, p2}, Lcom/aigestudio/wheelpicker/WheelPicker;->setSelectedItemPosition(I)V

    .line 123
    new-instance p1, Ldef/-$$Lambda$bkr$bm5pTzHZT1sJcEIJ8mBUQMUaBxM;

    invoke-direct {p1, p3, v2, v3}, Ldef/-$$Lambda$bkr$bm5pTzHZT1sJcEIJ8mBUQMUaBxM;-><init>(Ldef/bkr$b;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/aigestudio/wheelpicker/WheelPicker;)V

    invoke-virtual {v2, p1}, Lcom/aigestudio/wheelpicker/WheelPicker;->setOnItemSelectedListener(Lcom/aigestudio/wheelpicker/WheelPicker$a;)V

    .line 127
    new-instance p1, Ldef/-$$Lambda$bkr$flzNQA1u6ptHNoh81Sw8xCHlxHg;

    invoke-direct {p1, p3, v2, v3}, Ldef/-$$Lambda$bkr$flzNQA1u6ptHNoh81Sw8xCHlxHg;-><init>(Ldef/bkr$b;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/aigestudio/wheelpicker/WheelPicker;)V

    invoke-virtual {v3, p1}, Lcom/aigestudio/wheelpicker/WheelPicker;->setOnItemSelectedListener(Lcom/aigestudio/wheelpicker/WheelPicker$a;)V

    return-object p0
.end method

.method public static a(Landroid/content/Context;Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;Ldef/bkr$a;)Landroid/view/View;
    .locals 2

    .line 85
    sput-object p1, Ldef/bkr;->ddJ:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    .line 87
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    sget v0, Lcom/mimikko/schedule/c$l;->view_single_wheel_picker:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p0

    .line 88
    sget v0, Lcom/mimikko/schedule/c$i;->schedule_single_picker:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/aigestudio/wheelpicker/WheelPicker;

    .line 89
    sget-object v1, Ldef/bkr;->ddF:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/aigestudio/wheelpicker/WheelPicker;->setData(Ljava/util/List;)V

    .line 90
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->getType()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/aigestudio/wheelpicker/WheelPicker;->setSelectedItemPosition(I)V

    .line 91
    new-instance p1, Ldef/-$$Lambda$bkr$Ajdh4IZN8vdZ3429SIZMXjbNn0c;

    invoke-direct {p1, p2}, Ldef/-$$Lambda$bkr$Ajdh4IZN8vdZ3429SIZMXjbNn0c;-><init>(Ldef/bkr$a;)V

    invoke-virtual {v0, p1}, Lcom/aigestudio/wheelpicker/WheelPicker;->setOnItemSelectedListener(Lcom/aigestudio/wheelpicker/WheelPicker$a;)V

    return-object p0
.end method

.method public static a(Landroid/content/Context;JII)Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;
    .locals 3

    .line 139
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 140
    invoke-virtual {v0, p1, p2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 141
    sget p1, Lcom/mimikko/schedule/c$l;->view_date_wheel:I

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;

    const/4 p2, 0x1

    .line 142
    invoke-virtual {p1, p2}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setCurved(Z)V

    .line 143
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41800000    # 16.0f

    mul-float v1, v1, v2

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    float-to-int v1, v1

    .line 144
    invoke-virtual {p1, v1}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setItemTextSize(I)V

    if-lez p3, :cond_0

    goto :goto_0

    :cond_0
    const/16 p3, 0x76c

    :goto_0
    if-lez p4, :cond_1

    goto :goto_1

    .line 145
    :cond_1
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p4

    invoke-static {p4}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object p4

    invoke-virtual {p4, p2}, Ljava/util/Calendar;->get(I)I

    move-result p4

    add-int/lit8 p4, p4, 0x14

    :goto_1
    invoke-virtual {p1, p3, p4}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setYearFrame(II)V

    .line 146
    sget p3, Lcom/mimikko/schedule/c$f;->colorDisable:I

    invoke-static {p0, p3}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setItemTextColor(I)V

    .line 147
    invoke-virtual {v0, p2}, Ljava/util/Calendar;->get(I)I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setSelectedYear(I)V

    const/4 p3, 0x2

    .line 148
    invoke-virtual {v0, p3}, Ljava/util/Calendar;->get(I)I

    move-result p3

    add-int/2addr p3, p2

    invoke-virtual {p1, p3}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setSelectedMonth(I)V

    const/4 p2, 0x5

    .line 149
    invoke-virtual {v0, p2}, Ljava/util/Calendar;->get(I)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setSelectedDay(I)V

    .line 150
    sget p2, Lcom/mimikko/schedule/c$f;->colorPrimary:I

    invoke-static {p0, p2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setSelectedItemTextColor(I)V

    return-object p1
.end method

.method public static a(Ljava/util/Calendar;I)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Calendar;",
            "I)",
            "Ljava/util/List<",
            "Ljava/util/Calendar;",
            ">;"
        }
    .end annotation

    .line 226
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 227
    invoke-static {p0}, Ldef/bkr;->j(Ljava/util/Calendar;)Landroid/util/SparseArray;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Calendar;

    .line 229
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p0, 0x1

    const/4 v1, 0x1

    :goto_0
    if-ge v1, p1, :cond_0

    .line 231
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    add-int/lit8 v3, v1, -0x1

    .line 232
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Calendar;

    invoke-virtual {v3}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    const/4 v3, 0x6

    .line 233
    invoke-virtual {v2, v3, p0}, Ljava/util/Calendar;->add(II)V

    .line 234
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static a(Ljava/util/Calendar;Ljava/util/List;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Calendar;",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            ">;"
        }
    .end annotation

    .line 243
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 244
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    .line 245
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->isVisible()Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 248
    :cond_1
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getTimeLong()J

    move-result-wide v2

    invoke-virtual {p0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v4

    invoke-static {v2, v3, v4}, Ldef/bkr;->a(JLjava/util/Date;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 250
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 251
    :cond_2
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->isRepeat()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x7

    .line 252
    invoke-virtual {p0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .line 253
    invoke-static {}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->values()[Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    move-result-object v3

    .line 255
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v4

    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->isVisible()Z

    move-result v4

    if-eqz v4, :cond_0

    aget-object v2, v3, v2

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->getMask()I

    move-result v2

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getRepeatWeek()I

    move-result v3

    and-int/2addr v2, v3

    if-lez v2, :cond_0

    .line 256
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method private static synthetic a(Landroid/app/Activity;ILandroid/widget/FrameLayout;Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 434
    invoke-static {p0, p1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    sget p4, Lcom/mimikko/schedule/c$f;->colorPrimary:I

    invoke-static {p0, p4}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p4

    invoke-static {p0, p1, p4}, Ldef/bkr;->b(Landroid/app/Activity;II)V

    .line 435
    invoke-virtual {p2, p3}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public static a(Landroid/app/Activity;Ljava/lang/String;III)V
    .locals 6
    .param p2    # I
        .annotation build Landroid/support/annotation/IdRes;
        .end annotation
    .end param
    .param p3    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 423
    invoke-static {p0}, Ldef/bjo;->gI(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    .line 424
    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    .line 426
    sget v1, Lcom/mimikko/schedule/c$f;->hot_area_main_color_theme:I

    invoke-static {p0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    sget v2, Lcom/mimikko/schedule/c$f;->hot_area_main_color:I

    invoke-static {p0, v2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-static {p0, v1, v2}, Ldef/bkr;->b(Landroid/app/Activity;II)V

    .line 427
    invoke-virtual {p0, p2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/FrameLayout;

    .line 428
    sget v1, Lcom/mimikko/schedule/c$l;->view_schedule_hot_area:I

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 429
    invoke-static {p0, p3}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {v1, p3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 430
    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {p3, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 432
    iget v2, p3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    invoke-static {p0}, Ldef/bhm;->fn(Landroid/content/Context;)I

    move-result v3

    iget v4, p3, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    iget v5, p3, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p3, v2, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 433
    new-instance v2, Ldef/-$$Lambda$bkr$T11rJmcszUSucEiXnV03oRLwazI;

    invoke-direct {v2, p0, p4, p2, v1}, Ldef/-$$Lambda$bkr$T11rJmcszUSucEiXnV03oRLwazI;-><init>(Landroid/app/Activity;ILandroid/widget/FrameLayout;Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 437
    invoke-virtual {p2, v1, p3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 438
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 p2, 0x1

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method

.method public static a(Landroid/content/Context;ZLcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;)V
    .locals 4

    .line 331
    :try_start_0
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->getRingType()Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->VIBRATE:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    if-ne v0, v1, :cond_0

    return-void

    .line 334
    :cond_0
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->getRingType()Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->CUSTOM:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    if-eq v0, v1, :cond_3

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->getRingType()Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->DEFAULT:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    if-eq v0, v1, :cond_3

    if-eqz p1, :cond_1

    goto :goto_0

    .line 365
    :cond_1
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "sleepy"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 368
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->getAction()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_MUSIC:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->getType()I

    move-result p2

    .line 369
    invoke-static {}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->asB()Z

    move-result v0

    .line 367
    invoke-static {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->doOrder(Landroid/content/Context;Ljava/lang/String;IZ)V

    goto/16 :goto_2

    .line 371
    :cond_2
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->getAction()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_ALARM:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    .line 372
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->getType()I

    move-result p2

    .line 373
    invoke-static {}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->asB()Z

    move-result v0

    .line 371
    invoke-static {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->doOrder(Landroid/content/Context;Ljava/lang/String;IZ)V

    goto/16 :goto_2

    :cond_3
    :goto_0
    if-eqz p1, :cond_4

    .line 337
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->isVisible()Z

    move-result p1

    if-nez p1, :cond_4

    return-void

    .line 342
    :cond_4
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->getRingType()Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    move-result-object p1

    sget-object v0, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->CUSTOM:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    const/4 v1, 0x0

    if-ne p1, v0, :cond_6

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->getCustomAudio()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldef/bgw;->ih(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 343
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->getCustomAudio()Ljava/lang/String;

    move-result-object p1

    .line 344
    invoke-static {p1}, Ldef/bgw;->ih(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "Schedule"

    .line 345
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handlerSchedule audioSource is not exist audioSource="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    move-object v1, p1

    .line 350
    :cond_6
    :goto_1
    invoke-static {v1}, Ldef/bgw;->ih(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_7

    const/4 p1, 0x4

    .line 351
    invoke-static {p1}, Landroid/media/RingtoneManager;->getDefaultUri(I)Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 353
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    .line 356
    :cond_7
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_8

    .line 357
    new-instance p1, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;

    sget-object p2, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_ALARM:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    .line 358
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->getType()I

    move-result p2

    const/4 v0, 0x1

    const/4 v2, 0x0

    invoke-direct {p1, v1, p2, v0, v2}, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;-><init>(Ljava/lang/String;IZZ)V

    .line 359
    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->playSound(Landroid/content/Context;Lcom/mimikko/mimikkoui/servant_service/MediaInfo;)V

    goto :goto_2

    :cond_8
    const-string p0, "Schedule#Utils"

    .line 361
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "handlerSchedule audioSource is not exist AlarmBundle="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    const-string p1, "Schedule#Utils"

    const-string p2, "handlerSchedule"

    .line 376
    invoke-static {p1, p2, p0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_2
    return-void
.end method

.method private static synthetic a(Ldef/bkr$a;Lcom/aigestudio/wheelpicker/WheelPicker;Ljava/lang/Object;I)V
    .locals 0

    .line 92
    invoke-interface {p0, p3}, Ldef/bkr$a;->mediaChanged(I)V

    .line 93
    invoke-static {}, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->values()[Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    move-result-object p0

    aget-object p0, p0, p3

    sput-object p0, Ldef/bkr;->ddJ:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    return-void
.end method

.method private static synthetic a(Ldef/bkr$b;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/aigestudio/wheelpicker/WheelPicker;Ljava/lang/Object;I)V
    .locals 0

    .line 128
    invoke-virtual {p1}, Lcom/aigestudio/wheelpicker/WheelPicker;->getCurrentItemPosition()I

    move-result p1

    invoke-virtual {p2}, Lcom/aigestudio/wheelpicker/WheelPicker;->getCurrentItemPosition()I

    move-result p3

    invoke-interface {p0, p1, p3}, Ldef/bkr$b;->timeChanged(II)V

    .line 129
    sget-object p0, Ldef/bkr;->ddK:Landroid/graphics/Point;

    invoke-virtual {p2}, Lcom/aigestudio/wheelpicker/WheelPicker;->getCurrentItemPosition()I

    move-result p1

    iput p1, p0, Landroid/graphics/Point;->y:I

    return-void
.end method

.method public static a(JLjava/util/Date;)Z
    .locals 1

    .line 295
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 296
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 297
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p0

    .line 298
    invoke-virtual {p0, p2}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 299
    invoke-static {v0, p0}, Ldef/bkr;->f(Ljava/util/Calendar;Ljava/util/Calendar;)Z

    move-result p0

    return p0
.end method

.method public static axf()Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;
    .locals 1

    .line 99
    sget-object v0, Ldef/bkr;->ddJ:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    return-object v0
.end method

.method public static axg()Landroid/graphics/Point;
    .locals 1

    .line 135
    sget-object v0, Ldef/bkr;->ddK:Landroid/graphics/Point;

    return-object v0
.end method

.method public static axh()Ljava/util/Comparator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Comparator<",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            ">;"
        }
    .end annotation

    .line 381
    sget-object v0, Ldef/-$$Lambda$bkr$R0-Lsa8KMWmmp9uBJAXG2TBMVxo;->INSTANCE:Ldef/-$$Lambda$bkr$R0-Lsa8KMWmmp9uBJAXG2TBMVxo;

    return-object v0
.end method

.method public static b(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Ljava/lang/String;
    .locals 4

    .line 158
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getRepeatWeek()I

    move-result p0

    if-nez p0, :cond_0

    const-string p0, "\u5355\u6b21"

    return-object p0

    .line 161
    :cond_0
    sget v0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->WEEKDAY_EVERY_DAY:I

    if-ne p0, v0, :cond_1

    const-string p0, "\u6bcf\u5929"

    return-object p0

    .line 163
    :cond_1
    sget v0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->WEEKDAY_WORK_DAY:I

    if-ne p0, v0, :cond_2

    const-string p0, "\u5de5\u4f5c\u65e5"

    return-object p0

    .line 166
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 167
    invoke-static {}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->values()[Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    move-result-object v1

    const/4 v2, 0x0

    .line 168
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_4

    .line 169
    aget-object v3, v1, v2

    .line 170
    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->getMask()I

    move-result v3

    and-int/2addr v3, p0

    if-eqz v3, :cond_3

    .line 171
    sget-object v3, Ldef/bkr;->ddG:[Ljava/lang/String;

    aget-object v3, v3, v2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 174
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static b(Landroid/app/Activity;II)V
    .locals 3
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 409
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    .line 410
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x15

    if-lt v1, v2, :cond_1

    .line 411
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/high16 v1, 0x4000000

    .line 413
    invoke-virtual {p0, v1}, Landroid/view/Window;->clearFlags(I)V

    const/high16 v1, -0x80000000

    .line 415
    invoke-virtual {p0, v1}, Landroid/view/Window;->addFlags(I)V

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move p1, p2

    .line 418
    :goto_0
    invoke-virtual {p0, p1}, Landroid/view/Window;->setStatusBarColor(I)V

    :cond_1
    return-void
.end method

.method private static synthetic b(Ldef/bkr$b;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/aigestudio/wheelpicker/WheelPicker;Ljava/lang/Object;I)V
    .locals 0

    .line 124
    invoke-virtual {p1}, Lcom/aigestudio/wheelpicker/WheelPicker;->getCurrentItemPosition()I

    move-result p3

    invoke-virtual {p2}, Lcom/aigestudio/wheelpicker/WheelPicker;->getCurrentItemPosition()I

    move-result p2

    invoke-interface {p0, p3, p2}, Ldef/bkr$b;->timeChanged(II)V

    .line 125
    sget-object p0, Ldef/bkr;->ddK:Landroid/graphics/Point;

    invoke-virtual {p1}, Lcom/aigestudio/wheelpicker/WheelPicker;->getCurrentItemPosition()I

    move-result p1

    iput p1, p0, Landroid/graphics/Point;->x:I

    return-void
.end method

.method private static synthetic d(Landroid/content/Context;Landroid/content/DialogInterface;I)V
    .locals 2

    .line 72
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 73
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "package:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 74
    invoke-static {p0, p2}, Lcom/mimikko/common/utils/b;->g(Landroid/content/Context;Landroid/content/Intent;)V

    .line 75
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method public static f(Ljava/util/Calendar;Ljava/util/Calendar;)Z
    .locals 4

    const/4 v0, 0x0

    .line 306
    invoke-virtual {p0, v0}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const/4 v3, 0x1

    if-ne v1, v2, :cond_0

    .line 307
    invoke-virtual {p0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {p1, v3}, Ljava/util/Calendar;->get(I)I

    move-result v2

    if-ne v1, v2, :cond_0

    const/4 v1, 0x6

    .line 308
    invoke-virtual {p0, v1}, Ljava/util/Calendar;->get(I)I

    move-result p0

    invoke-virtual {p1, v1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    if-ne p0, p1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public static gS(Landroid/content/Context;)V
    .locals 3
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/RequiresApi;
        api = 0x17
    .end annotation

    .line 68
    new-instance v0, Ldef/bfz$a;

    invoke-direct {v0, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 69
    sget v1, Lcom/mimikko/schedule/c$m;->schedule_hint:I

    invoke-virtual {v0, v1}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/schedule/c$m;->tip_battery_optimizations:I

    .line 70
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nO(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/schedule/c$m;->ok:I

    new-instance v2, Ldef/-$$Lambda$bkr$rMAhOg0f8Hpq1TvOA_rWrZpGOUg;

    invoke-direct {v2, p0}, Ldef/-$$Lambda$bkr$rMAhOg0f8Hpq1TvOA_rWrZpGOUg;-><init>(Landroid/content/Context;)V

    .line 71
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p0

    sget v0, Lcom/mimikko/schedule/c$m;->cancel:I

    const/4 v1, 0x0

    .line 77
    invoke-virtual {p0, v0, v1}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p0

    .line 78
    invoke-virtual {p0}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object p0

    .line 79
    invoke-virtual {p0}, Ldef/bfz;->show()V

    return-void
.end method

.method public static j(Ljava/util/Calendar;)Landroid/util/SparseArray;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Calendar;",
            ")",
            "Landroid/util/SparseArray<",
            "Ljava/util/Calendar;",
            ">;"
        }
    .end annotation

    .line 195
    new-instance v0, Landroid/util/SparseArray;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    .line 196
    invoke-virtual {p0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x6

    if-ge v4, v1, :cond_2

    if-ne v2, v4, :cond_0

    .line 200
    invoke-virtual {v0, v4, p0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_1

    :cond_0
    if-le v2, v4, :cond_1

    sub-int v6, v2, v4

    .line 203
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-static {v7}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v7

    .line 204
    invoke-virtual {p0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 205
    invoke-virtual {p0, v5}, Ljava/util/Calendar;->get(I)I

    move-result v8

    sub-int/2addr v8, v6

    invoke-virtual {v7, v5, v8}, Ljava/util/Calendar;->set(II)V

    .line 206
    invoke-virtual {v0, v4, v7}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_1

    :cond_1
    sub-int v6, v4, v2

    .line 209
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-static {v7}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v7

    .line 210
    invoke-virtual {p0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 211
    invoke-virtual {p0, v5}, Ljava/util/Calendar;->get(I)I

    move-result v8

    add-int/2addr v8, v6

    invoke-virtual {v7, v5, v8}, Ljava/util/Calendar;->set(II)V

    .line 212
    invoke-virtual {v0, v4, v7}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 216
    :cond_2
    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Calendar;

    invoke-static {p0}, Ldef/bkr;->k(Ljava/util/Calendar;)Ljava/util/Calendar;

    move-result-object p0

    invoke-virtual {v0, v3, p0}, Landroid/util/SparseArray;->setValueAt(ILjava/lang/Object;)V

    .line 218
    invoke-virtual {v0, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Calendar;

    invoke-static {p0}, Ldef/bkr;->l(Ljava/util/Calendar;)Ljava/util/Calendar;

    move-result-object p0

    invoke-virtual {v0, v5, p0}, Landroid/util/SparseArray;->setValueAt(ILjava/lang/Object;)V

    return-object v0
.end method

.method public static k(Ljava/util/Calendar;)Ljava/util/Calendar;
    .locals 2

    .line 268
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v0

    .line 269
    invoke-virtual {p0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    const/4 p0, 0x0

    const/16 v1, 0xb

    .line 270
    invoke-virtual {v0, v1, p0}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xc

    .line 271
    invoke-virtual {v0, v1, p0}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xd

    .line 272
    invoke-virtual {v0, v1, p0}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xe

    .line 273
    invoke-virtual {v0, v1, p0}, Ljava/util/Calendar;->set(II)V

    return-object v0
.end method

.method public static l(Ljava/util/Calendar;)Ljava/util/Calendar;
    .locals 2

    .line 282
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v0

    .line 283
    invoke-virtual {p0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    const/16 p0, 0xb

    const/16 v1, 0x17

    .line 284
    invoke-virtual {v0, p0, v1}, Ljava/util/Calendar;->set(II)V

    const/16 p0, 0x3b

    const/16 v1, 0xc

    .line 285
    invoke-virtual {v0, v1, p0}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xd

    .line 286
    invoke-virtual {v0, v1, p0}, Ljava/util/Calendar;->set(II)V

    const/16 p0, 0xe

    const/16 v1, 0x3e7

    .line 287
    invoke-virtual {v0, p0, v1}, Ljava/util/Calendar;->set(II)V

    return-object v0
.end method

.method public static synthetic lambda$Ajdh4IZN8vdZ3429SIZMXjbNn0c(Ldef/bkr$a;Lcom/aigestudio/wheelpicker/WheelPicker;Ljava/lang/Object;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Ldef/bkr;->a(Ldef/bkr$a;Lcom/aigestudio/wheelpicker/WheelPicker;Ljava/lang/Object;I)V

    return-void
.end method

.method public static synthetic lambda$R0-Lsa8KMWmmp9uBJAXG2TBMVxo(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)I
    .locals 0

    invoke-static {p0, p1}, Ldef/bkr;->a(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)I

    move-result p0

    return p0
.end method

.method public static synthetic lambda$T11rJmcszUSucEiXnV03oRLwazI(Landroid/app/Activity;ILandroid/widget/FrameLayout;Landroid/view/View;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Ldef/bkr;->a(Landroid/app/Activity;ILandroid/widget/FrameLayout;Landroid/view/View;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$bm5pTzHZT1sJcEIJ8mBUQMUaBxM(Ldef/bkr$b;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/aigestudio/wheelpicker/WheelPicker;Ljava/lang/Object;I)V
    .locals 0

    invoke-static/range {p0 .. p5}, Ldef/bkr;->b(Ldef/bkr$b;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/aigestudio/wheelpicker/WheelPicker;Ljava/lang/Object;I)V

    return-void
.end method

.method public static synthetic lambda$flzNQA1u6ptHNoh81Sw8xCHlxHg(Ldef/bkr$b;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/aigestudio/wheelpicker/WheelPicker;Ljava/lang/Object;I)V
    .locals 0

    invoke-static/range {p0 .. p5}, Ldef/bkr;->a(Ldef/bkr$b;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/aigestudio/wheelpicker/WheelPicker;Ljava/lang/Object;I)V

    return-void
.end method

.method public static synthetic lambda$rMAhOg0f8Hpq1TvOA_rWrZpGOUg(Landroid/content/Context;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/bkr;->d(Landroid/content/Context;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static m(Ljava/util/Calendar;)Ljava/lang/String;
    .locals 7

    const-string v0, "\u5468\u65e5"

    const-string v1, "\u5468\u4e00"

    const-string v2, "\u5468\u4e8c"

    const-string v3, "\u5468\u4e09"

    const-string v4, "\u5468\u56db"

    const-string v5, "\u5468\u4e94"

    const-string v6, "\u5468\u516d"

    .line 315
    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x7

    .line 316
    invoke-virtual {p0, v1}, Ljava/util/Calendar;->get(I)I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public static oB(I)Ljava/lang/String;
    .locals 3

    if-ltz p0, :cond_1

    const/16 v0, 0x9

    if-le p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "0%d"

    const/4 v1, 0x1

    .line 185
    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 183
    :cond_1
    :goto_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

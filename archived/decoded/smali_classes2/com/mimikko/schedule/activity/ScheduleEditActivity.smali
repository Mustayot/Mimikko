.class public Lcom/mimikko/schedule/activity/ScheduleEditActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "ScheduleEditActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/schedule/activity/ScheduleEditActivity$a;
    }
.end annotation

.annotation build Ldef/ff;
    path = "/schedule/edit"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ScheduleEditActivity"

.field private static final dcA:I = 0x2c3

.field private static final dcX:I = 0x1

.field private static final dcY:I = 0x2

.field public static final dcz:Ljava/lang/String; = "has_showed_birthday_hot_area"


# instance fields
.field private cvG:I
    .annotation build Landroid/support/annotation/ColorInt;
    .end annotation
.end field

.field public dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;
    .annotation build Ldef/fc;
    .end annotation
.end field

.field public dcC:Z
    .annotation build Ldef/fc;
    .end annotation
.end field

.field private dcD:I

.field private dcE:Z

.field private dcF:Lcom/mimikko/common/ui/settinglist/ListItem;

.field private dcG:Lcom/mimikko/common/ui/settinglist/ListItem;

.field private dcH:Lcom/mimikko/common/ui/settinglist/ListItem;

.field private dcI:Lcom/mimikko/schedule/view/WeekRepeatPicker;

.field private dcJ:Landroid/widget/RelativeLayout;

.field private dcK:Landroid/widget/RelativeLayout;

.field private dcL:Landroid/widget/RadioButton;

.field private dcM:Landroid/widget/RadioButton;

.field private dcN:Landroid/widget/TextView;

.field private dcO:Landroid/widget/TextView;

.field private dcP:Landroid/widget/EditText;

.field private dcQ:Landroid/widget/ImageView;

.field private dcR:Landroid/widget/ImageView;

.field private dcS:Landroid/widget/TextView;

.field private dcT:Landroid/widget/ScrollView;

.field private dcU:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

.field private dcV:I

.field private dcW:I

.field private dcZ:I

.field private dda:Z

.field private ddb:Ljava/text/SimpleDateFormat;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 76
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    const/4 v0, 0x0

    .line 85
    iput v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcD:I

    const/4 v0, 0x1

    .line 86
    iput-boolean v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcE:Z

    .line 107
    iput v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcZ:I

    .line 111
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    sget-object v2, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->ddb:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/schedule/activity/ScheduleEditActivity;)I
    .locals 0

    .line 76
    iget p0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->cvG:I

    return p0
.end method

.method private synthetic a(Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;Lcom/mimikko/schedule/view/a;)V
    .locals 4

    .line 494
    invoke-virtual {p1}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->getCurrentDate()Ljava/util/Date;

    move-result-object p1

    .line 495
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 496
    invoke-virtual {v0, p1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 497
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 498
    iget-object v2, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getTimeLong()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 499
    iget-object v2, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcH:Lcom/mimikko/common/ui/settinglist/ListItem;

    iget-object v3, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->ddb:Ljava/text/SimpleDateFormat;

    invoke-virtual {v3, p1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v2, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->a(Lcom/mimikko/common/ui/settinglist/ListItem;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 501
    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v1, p1, v2}, Ljava/util/Calendar;->set(II)V

    const/4 p1, 0x2

    .line 502
    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v1, p1, v2}, Ljava/util/Calendar;->set(II)V

    const/4 p1, 0x6

    .line 503
    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {v1, p1, v0}, Ljava/util/Calendar;->set(II)V

    .line 504
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setTimeLong(J)V

    .line 505
    invoke-virtual {p2}, Lcom/mimikko/schedule/view/a;->dismiss()V

    return-void
.end method

.method private a(Lcom/mimikko/common/ui/settinglist/ListItem;)V
    .locals 3

    .line 664
    sget v0, Lcom/mimikko/schedule/c$i;->icon:I

    invoke-virtual {p1, v0}, Lcom/mimikko/common/ui/settinglist/ListItem;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iget v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->cvG:I

    invoke-static {v0, v1}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    .line 665
    sget v0, Lcom/mimikko/schedule/c$i;->label:I

    invoke-virtual {p1, v0}, Lcom/mimikko/common/ui/settinglist/ListItem;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->cvG:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 666
    sget v0, Lcom/mimikko/schedule/c$i;->content:I

    invoke-virtual {p1, v0}, Lcom/mimikko/common/ui/settinglist/ListItem;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 667
    sget v1, Lcom/mimikko/schedule/c$m;->schedule_choose:I

    invoke-virtual {p0, v1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->getContent()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    sget v1, Lcom/mimikko/schedule/c$m;->ok:I

    invoke-virtual {p0, v1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->getContent()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 670
    :cond_0
    sget p1, Lcom/mimikko/schedule/c$f;->textColorGrayDarkX:I

    invoke-static {p0, p1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 668
    :cond_1
    :goto_0
    iget p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->cvG:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_1
    return-void
.end method

.method private a(Lcom/mimikko/common/ui/settinglist/ListItem;Ljava/lang/String;)V
    .locals 1

    .line 660
    sget v0, Lcom/mimikko/schedule/c$i;->content:I

    invoke-virtual {p1, v0}, Lcom/mimikko/common/ui/settinglist/ListItem;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private synthetic a(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;Z)V
    .locals 0

    .line 356
    invoke-direct {p0, p2}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->fa(Z)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/schedule/activity/ScheduleEditActivity;Landroid/view/View;)V
    .locals 0

    .line 76
    invoke-direct {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->co(Landroid/view/View;)V

    return-void
.end method

.method private synthetic a(Lcom/mimikko/schedule/view/a;)V
    .locals 3

    .line 555
    invoke-static {}, Ldef/bkr;->axf()Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    move-result-object v0

    .line 556
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->getType()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->ou(I)Ljava/lang/String;

    move-result-object v1

    .line 557
    iget-object v2, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcF:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-direct {p0, v2, v1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->a(Lcom/mimikko/common/ui/settinglist/ListItem;Ljava/lang/String;)V

    .line 558
    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setRingType(Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;)V

    .line 559
    invoke-direct {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->c(Landroid/app/Dialog;)V

    return-void
.end method

.method private static synthetic a(Lcom/mimikko/schedule/view/a;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1

    .line 552
    sget-object v0, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->CUSTOM:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->getType()I

    move-result v0

    if-ne p3, v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, p2

    :goto_0
    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/view/a;->jg(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic aL(Landroid/view/View;)V
    .locals 0

    .line 336
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->axc()V

    return-void
.end method

.method private synthetic aO(Landroid/view/View;)V
    .locals 0

    .line 352
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->awY()V

    return-void
.end method

.method private synthetic aP(Landroid/view/View;)V
    .locals 0

    .line 350
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->awZ()V

    return-void
.end method

.method private synthetic aQ(Landroid/view/View;)V
    .locals 0

    .line 348
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->axa()V

    return-void
.end method

.method private synthetic aR(Landroid/view/View;)V
    .locals 0

    .line 346
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->axb()V

    return-void
.end method

.method private synthetic aS(Landroid/view/View;)V
    .locals 0

    .line 344
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->awX()V

    return-void
.end method

.method private synthetic aT(Landroid/view/View;)V
    .locals 0

    .line 342
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->awV()V

    return-void
.end method

.method private synthetic aU(Landroid/view/View;)V
    .locals 0

    .line 340
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->awW()V

    return-void
.end method

.method private awP()V
    .locals 4

    .line 174
    iget v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcV:I

    iget v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcW:I

    invoke-static {v0, v1}, Lcom/mimikko/mimikkoui/schedule_library/utils/DateUtils;->getHourMinuteFormat(II)Ljava/lang/String;

    move-result-object v0

    .line 175
    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcO:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 176
    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcG:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-direct {p0, v1, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->a(Lcom/mimikko/common/ui/settinglist/ListItem;Ljava/lang/String;)V

    .line 177
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcH:Lcom/mimikko/common/ui/settinglist/ListItem;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->ddb:Ljava/text/SimpleDateFormat;

    iget-object v2, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getTimeLong()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->a(Lcom/mimikko/common/ui/settinglist/ListItem;Ljava/lang/String;)V

    return-void
.end method

.method private awQ()V
    .locals 6

    .line 185
    iget-boolean v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcC:Z

    const/16 v1, 0xc

    const/16 v2, 0xb

    const/4 v3, 0x1

    if-nez v0, :cond_0

    .line 187
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v0

    .line 188
    iget-object v4, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getTimeLong()J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 189
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    iput v2, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcV:I

    .line 190
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcW:I

    .line 192
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcF:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-direct {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->a(Lcom/mimikko/common/ui/settinglist/ListItem;)V

    .line 193
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcG:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-direct {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->a(Lcom/mimikko/common/ui/settinglist/ListItem;)V

    .line 194
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcH:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-direct {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->a(Lcom/mimikko/common/ui/settinglist/ListItem;)V

    .line 197
    sget v0, Lcom/mimikko/schedule/c$i;->iv_schedule_title_text:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 198
    sget v1, Lcom/mimikko/schedule/c$i;->iv_schedule_title_icon:I

    invoke-virtual {p0, v1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iget v2, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->cvG:I

    invoke-static {v1, v2}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    .line 199
    iget v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->cvG:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 200
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcP:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getDoc()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 202
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcP:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getDoc()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, "ScheduleEditActivity"

    const-string v1, "ScheduleEditActivity mTitleEditView.setSelection out of bounds"

    .line 204
    invoke-static {v0, v1}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    :goto_0
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcN:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getDoc()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 207
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getRingType()Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->getType()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->ou(I)Ljava/lang/String;

    move-result-object v0

    .line 208
    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcF:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-direct {p0, v1, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->a(Lcom/mimikko/common/ui/settinglist/ListItem;Ljava/lang/String;)V

    .line 209
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm"

    sget-object v2, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 210
    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcG:Lcom/mimikko/common/ui/settinglist/ListItem;

    iget-object v2, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getTimeLong()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->a(Lcom/mimikko/common/ui/settinglist/ListItem;Ljava/lang/String;)V

    .line 211
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcH:Lcom/mimikko/common/ui/settinglist/ListItem;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->ddb:Ljava/text/SimpleDateFormat;

    iget-object v2, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getTimeLong()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->a(Lcom/mimikko/common/ui/settinglist/ListItem;Ljava/lang/String;)V

    .line 212
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getRingType()Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->VIBRATE:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    if-ne v0, v1, :cond_1

    const/16 v0, 0x8

    .line 213
    invoke-direct {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->ow(I)V

    goto :goto_1

    .line 217
    :cond_0
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->getDefaultHour()I

    move-result v0

    iput v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcV:I

    .line 218
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->getDefaultMinute()I

    move-result v0

    iput v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcW:I

    .line 219
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v0

    .line 220
    iget v4, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcV:I

    invoke-virtual {v0, v2, v4}, Ljava/util/Calendar;->set(II)V

    .line 221
    iget v2, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcW:I

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 222
    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setTimeLong(J)V

    .line 223
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->isVibrate()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setVibrate(Z)V

    .line 224
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcM:Landroid/widget/RadioButton;

    invoke-virtual {v0, v3}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 226
    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->isMultiType()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 227
    sget v0, Lcom/mimikko/schedule/c$i;->divider_schedule_set_repeat:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 230
    :cond_2
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->isRepeat(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    goto :goto_2

    :cond_3
    const/4 v0, 0x2

    :goto_2
    iput v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcZ:I

    .line 232
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->awR()V

    .line 233
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->isVibrate()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 234
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcU:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-virtual {v0, v3}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->setChecked(Z)V

    .line 235
    sget v0, Lcom/mimikko/schedule/c$i;->schedule_vibrate_label:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->cvG:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 236
    sget v0, Lcom/mimikko/schedule/c$i;->schedule_vibrate_icon:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iget v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->cvG:I

    invoke-static {v0, v1}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    .line 239
    :cond_4
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getRepeatWeek()I

    move-result v0

    if-lez v0, :cond_5

    .line 240
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcQ:Landroid/widget/ImageView;

    iget v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->cvG:I

    invoke-static {v0, v1}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    .line 241
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcS:Landroid/widget/TextView;

    iget v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->cvG:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 243
    :cond_5
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcI:Lcom/mimikko/schedule/view/WeekRepeatPicker;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getRepeatWeek()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/schedule/view/WeekRepeatPicker;->oE(I)V

    return-void
.end method

.method private awR()V
    .locals 4

    .line 247
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->isMultiType()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 250
    :cond_0
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getRepeatWeek()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    const/16 v3, 0x8

    if-eqz v0, :cond_2

    .line 252
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcM:Landroid/widget/RadioButton;

    invoke-virtual {v0, v2}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 253
    sget v0, Lcom/mimikko/schedule/c$i;->schedule_setting_repeat:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 254
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcH:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v0, v3}, Lcom/mimikko/common/ui/settinglist/ListItem;->setVisibility(I)V

    goto :goto_1

    .line 256
    :cond_2
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcL:Landroid/widget/RadioButton;

    invoke-virtual {v0, v2}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 257
    sget v0, Lcom/mimikko/schedule/c$i;->schedule_setting_repeat:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 258
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcH:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v0, v1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setVisibility(I)V

    :goto_1
    return-void
.end method

.method private awS()V
    .locals 2

    .line 263
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcR:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcP:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->length()I

    move-result v1

    if-lez v1, :cond_0

    sget v1, Lcom/mimikko/schedule/c$h;->ic_btn_close_gray_20dp:I

    goto :goto_0

    :cond_0
    sget v1, Lcom/mimikko/schedule/c$h;->ic_arrow_right:I

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method private awT()V
    .locals 3

    .line 271
    sget v0, Lcom/mimikko/schedule/c$i;->schedule_icon:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 272
    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->getIconResId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 273
    iget-boolean v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcE:Z

    if-eqz v1, :cond_0

    .line 274
    sget v1, Lcom/mimikko/schedule/c$a;->zoom_in:I

    invoke-static {p0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v1

    .line 276
    new-instance v2, Landroid/view/animation/BounceInterpolator;

    invoke-direct {v2}, Landroid/view/animation/BounceInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 277
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAnimation(Landroid/view/animation/Animation;)V

    .line 280
    :cond_0
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcN:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->getDocResId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 281
    sget v0, Lcom/mimikko/schedule/c$i;->schedule_label:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->getLabelResId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method

.method private awU()V
    .locals 6

    .line 301
    sget v0, Lcom/mimikko/schedule/c$i;->schedule_toolbar:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 302
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 303
    iget v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    invoke-static {p0}, Ldef/bhm;->fn(Landroid/content/Context;)I

    move-result v3

    iget v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iget v5, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 304
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private awV()V
    .locals 2

    .line 360
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcH:Lcom/mimikko/common/ui/settinglist/ListItem;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setVisibility(I)V

    const/4 v0, 0x1

    .line 361
    iput v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcZ:I

    .line 362
    invoke-direct {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->ov(I)V

    .line 363
    sget v0, Lcom/mimikko/schedule/c$i;->schedule_setting_repeat:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    .line 364
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 365
    sget v0, Lcom/mimikko/schedule/c$i;->iv_schedule_title_icon1:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->co(Landroid/view/View;)V

    .line 366
    sget v0, Lcom/mimikko/schedule/c$i;->last_divider:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private awW()V
    .locals 2

    const/4 v0, 0x2

    .line 370
    iput v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcZ:I

    .line 371
    invoke-direct {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->ov(I)V

    .line 372
    sget v0, Lcom/mimikko/schedule/c$i;->schedule_setting_repeat:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    .line 373
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 374
    sget v0, Lcom/mimikko/schedule/c$i;->iv_schedule_title_icon1:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->co(Landroid/view/View;)V

    .line 375
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcH:Lcom/mimikko/common/ui/settinglist/ListItem;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setVisibility(I)V

    return-void
.end method

.method private awX()V
    .locals 2

    .line 389
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcP:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 390
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcP:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method private awY()V
    .locals 5

    .line 487
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcH:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-direct {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->a(Lcom/mimikko/common/ui/settinglist/ListItem;)V

    .line 488
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcH:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v0}, Lcom/mimikko/common/ui/settinglist/ListItem;->getIconImageView()Landroid/widget/ImageView;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->co(Landroid/view/View;)V

    .line 489
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v0

    .line 491
    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getTimeLong()J

    move-result-wide v1

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x14

    invoke-static {p0, v1, v2, v4, v0}, Ldef/bkr;->a(Landroid/content/Context;JII)Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;

    move-result-object v0

    .line 492
    new-instance v1, Lcom/mimikko/schedule/view/a;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/view/a;-><init>(Landroid/content/Context;)V

    .line 493
    new-instance v2, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$fUhgZ0r5LO-Jvq8FfLW9TwG2GGw;

    invoke-direct {v2, p0, v0, v1}, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$fUhgZ0r5LO-Jvq8FfLW9TwG2GGw;-><init>(Lcom/mimikko/schedule/activity/ScheduleEditActivity;Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;Lcom/mimikko/schedule/view/a;)V

    invoke-virtual {v1, v2}, Lcom/mimikko/schedule/view/a;->a(Lcom/mimikko/schedule/view/a$a;)V

    .line 507
    invoke-virtual {v1, v0}, Lcom/mimikko/schedule/view/a;->cq(Landroid/view/View;)V

    .line 508
    sget v0, Lcom/mimikko/schedule/c$h;->ic_new_week_20:I

    sget v2, Lcom/mimikko/schedule/c$m;->schedule_date:I

    invoke-virtual {p0, v2}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/mimikko/schedule/c$m;->ok:I

    invoke-virtual {p0, v3}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v0, v2, v3}, Lcom/mimikko/schedule/view/a;->d(ILjava/lang/String;Ljava/lang/String;)V

    .line 509
    invoke-virtual {v1}, Lcom/mimikko/schedule/view/a;->show()V

    return-void
.end method

.method private awZ()V
    .locals 4

    .line 516
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcG:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-direct {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->a(Lcom/mimikko/common/ui/settinglist/ListItem;)V

    .line 517
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcG:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v0}, Lcom/mimikko/common/ui/settinglist/ListItem;->getIconImageView()Landroid/widget/ImageView;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->co(Landroid/view/View;)V

    .line 518
    iget v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcV:I

    iget v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcW:I

    sget-object v2, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$8ChwDCW2OW0nPOaDUGW4QKoPbC4;->INSTANCE:Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$8ChwDCW2OW0nPOaDUGW4QKoPbC4;

    invoke-static {p0, v0, v1, v2}, Ldef/bkr;->a(Landroid/content/Context;IILdef/bkr$b;)Landroid/view/View;

    move-result-object v0

    .line 521
    new-instance v1, Lcom/mimikko/schedule/view/a;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/view/a;-><init>(Landroid/content/Context;)V

    .line 522
    invoke-virtual {v1, v0}, Lcom/mimikko/schedule/view/a;->cq(Landroid/view/View;)V

    .line 523
    sget v0, Lcom/mimikko/schedule/c$h;->ic_new_clock_20:I

    sget v2, Lcom/mimikko/schedule/c$m;->schedule_time:I

    invoke-virtual {p0, v2}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/mimikko/schedule/c$m;->ok:I

    invoke-virtual {p0, v3}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v0, v2, v3}, Lcom/mimikko/schedule/view/a;->d(ILjava/lang/String;Ljava/lang/String;)V

    .line 524
    new-instance v0, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$yRDQv-isia7bCsjEDeJ-J5PeX58;

    invoke-direct {v0, p0, v1}, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$yRDQv-isia7bCsjEDeJ-J5PeX58;-><init>(Lcom/mimikko/schedule/activity/ScheduleEditActivity;Lcom/mimikko/schedule/view/a;)V

    invoke-virtual {v1, v0}, Lcom/mimikko/schedule/view/a;->a(Lcom/mimikko/schedule/view/a$a;)V

    .line 539
    invoke-virtual {v1}, Lcom/mimikko/schedule/view/a;->show()V

    return-void
.end method

.method private axa()V
    .locals 7

    .line 546
    sget v0, Lcom/mimikko/schedule/c$m;->schedule_choose:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 547
    sget v1, Lcom/mimikko/schedule/c$m;->ok:I

    invoke-virtual {p0, v1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 548
    iget-object v2, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcF:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v2}, Lcom/mimikko/common/ui/settinglist/ListItem;->getIconImageView()Landroid/widget/ImageView;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->co(Landroid/view/View;)V

    .line 549
    iget-object v2, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcF:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-direct {p0, v2}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->a(Lcom/mimikko/common/ui/settinglist/ListItem;)V

    .line 550
    new-instance v2, Lcom/mimikko/schedule/view/a;

    invoke-direct {v2, p0}, Lcom/mimikko/schedule/view/a;-><init>(Landroid/content/Context;)V

    .line 551
    iget-object v3, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getRingType()Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    move-result-object v3

    new-instance v4, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$-6wLgBvs7vB1Y4H4Ektck5RVfuE;

    invoke-direct {v4, v2, v0, v1}, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$-6wLgBvs7vB1Y4H4Ektck5RVfuE;-><init>(Lcom/mimikko/schedule/view/a;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, v3, v4}, Ldef/bkr;->a(Landroid/content/Context;Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;Ldef/bkr$a;)Landroid/view/View;

    move-result-object v3

    .line 554
    new-instance v4, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$gDXnfjU2pjV4Dl8T9UUa7nSd5s0;

    invoke-direct {v4, p0, v2}, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$gDXnfjU2pjV4Dl8T9UUa7nSd5s0;-><init>(Lcom/mimikko/schedule/activity/ScheduleEditActivity;Lcom/mimikko/schedule/view/a;)V

    invoke-virtual {v2, v4}, Lcom/mimikko/schedule/view/a;->a(Lcom/mimikko/schedule/view/a$a;)V

    .line 561
    invoke-virtual {v2, v3}, Lcom/mimikko/schedule/view/a;->cq(Landroid/view/View;)V

    .line 562
    sget v3, Lcom/mimikko/schedule/c$h;->ic_new_chick_20:I

    sget v4, Lcom/mimikko/schedule/c$m;->schedule_tip:I

    invoke-virtual {p0, v4}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v5}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getRingType()Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    move-result-object v5

    sget-object v6, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->CUSTOM:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    if-ne v5, v6, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    invoke-virtual {v2, v3, v4, v0}, Lcom/mimikko/schedule/view/a;->d(ILjava/lang/String;Ljava/lang/String;)V

    .line 563
    invoke-virtual {v2}, Lcom/mimikko/schedule/view/a;->show()V

    return-void
.end method

.method private axb()V
    .locals 2

    .line 570
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcP:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 571
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcP:Landroid/widget/EditText;

    invoke-static {v0}, Ldef/bgx;->bY(Landroid/view/View;)V

    .line 572
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcP:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcP:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    return-void
.end method

.method private axc()V
    .locals 7

    .line 579
    iget-boolean v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dda:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 580
    invoke-virtual {p0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/bks;->gV(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 581
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v0, v2, :cond_0

    .line 582
    invoke-virtual {p0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/bkr;->gS(Landroid/content/Context;)V

    .line 584
    :cond_0
    iput-boolean v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dda:Z

    return-void

    .line 587
    :cond_1
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->axd()Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    .line 591
    :cond_2
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->isMultiType()Z

    move-result v0

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcZ:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_3

    .line 592
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setRepeatWeek(I)V

    .line 594
    :cond_3
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getRepeatWeek()I

    move-result v0

    if-eqz v0, :cond_4

    .line 595
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v0

    .line 596
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const/4 v3, 0x6

    .line 597
    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v4

    .line 598
    iget-object v5, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v5}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getTimeLong()J

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 599
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 600
    invoke-virtual {v0, v3, v4}, Ljava/util/Calendar;->set(II)V

    .line 601
    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setTimeLong(J)V

    .line 603
    :cond_4
    invoke-virtual {p0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getScheduleDataStore(Landroid/content/Context;)Ldef/bra;

    move-result-object v0

    .line 604
    invoke-virtual {p0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-static {v1, v0, v2}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->setupAlarmBySchedule(Landroid/content/Context;Ldef/bra;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 605
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getId()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->intValue()I

    move-result v0

    invoke-static {v0}, Ldef/bkp;->oA(I)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "ScheduleEditActivity"

    const-string v1, "okAction clearDelayNotification "

    .line 606
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 607
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getId()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->intValue()I

    move-result v0

    invoke-static {p0, v0}, Ldef/bkp;->Q(Landroid/content/Context;I)V

    .line 609
    :cond_5
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getTypeExtra()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_6

    .line 611
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v2, "typeExtra"

    .line 612
    iget-object v3, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getTypeExtra()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 613
    invoke-virtual {p0, v1, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->setResult(ILandroid/content/Intent;)V

    goto :goto_0

    .line 615
    :cond_6
    invoke-virtual {p0, v1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->setResult(I)V

    .line 617
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->finish()V

    goto :goto_1

    :cond_7
    const-string v1, "ScheduleEditActivity"

    .line 619
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "okAction setupAlarmBySchedule error data="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "\u8bbe\u7f6e\u6267\u52e4\u8868\u5931\u8d25\uff0c\u8bf7\u9000\u51fa\u91cd\u65b0\u8bbe\u7f6e\uff01"

    .line 620
    invoke-static {p0, v0}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    :goto_1
    return-void
.end method

.method private axd()Z
    .locals 7

    .line 625
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 626
    iget v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcZ:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getRepeatWeek()I

    move-result v1

    if-nez v1, :cond_0

    .line 627
    sget v0, Lcom/mimikko/schedule/c$m;->schedule_repeat_illegal:I

    invoke-direct {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->oy(I)V

    return v2

    .line 629
    :cond_0
    iget v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcZ:I

    const/4 v4, 0x2

    if-ne v1, v4, :cond_1

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    iget-object v4, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getTimeLong()J

    move-result-wide v4

    cmp-long v6, v0, v4

    if-lez v6, :cond_1

    .line 630
    sget v0, Lcom/mimikko/schedule/c$m;->schedule_date_illegal:I

    invoke-direct {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->oy(I)V

    return v2

    :cond_1
    return v3
.end method

.method static synthetic b(Lcom/mimikko/schedule/activity/ScheduleEditActivity;)Landroid/widget/EditText;
    .locals 0

    .line 76
    iget-object p0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcP:Landroid/widget/EditText;

    return-object p0
.end method

.method private synthetic b(Lcom/mimikko/schedule/view/a;)V
    .locals 4

    .line 525
    invoke-static {}, Ldef/bkr;->axg()Landroid/graphics/Point;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Point;->x:I

    iput v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcV:I

    .line 526
    invoke-static {}, Ldef/bkr;->axg()Landroid/graphics/Point;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Point;->y:I

    iput v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcW:I

    .line 527
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 528
    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getTimeLong()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 529
    invoke-static {}, Ldef/bkr;->axg()Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->x:I

    const/16 v2, 0xb

    invoke-virtual {v0, v2, v1}, Ljava/util/Calendar;->set(II)V

    .line 530
    invoke-static {}, Ldef/bkr;->axg()Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->y:I

    const/16 v2, 0xc

    invoke-virtual {v0, v2, v1}, Ljava/util/Calendar;->set(II)V

    .line 531
    invoke-static {}, Ldef/bkr;->axg()Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->x:I

    invoke-static {}, Ldef/bkr;->axg()Landroid/graphics/Point;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Point;->y:I

    invoke-static {v1, v2}, Lcom/mimikko/mimikkoui/schedule_library/utils/DateUtils;->getHourMinuteFormat(II)Ljava/lang/String;

    move-result-object v1

    .line 533
    iget-object v2, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcO:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 534
    iget-object v2, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcG:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-direct {p0, v2, v1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->a(Lcom/mimikko/common/ui/settinglist/ListItem;Ljava/lang/String;)V

    .line 536
    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setTimeLong(J)V

    .line 537
    invoke-virtual {p1}, Lcom/mimikko/schedule/view/a;->dismiss()V

    return-void
.end method

.method private synthetic bI(Landroid/view/View;)V
    .locals 0

    .line 334
    invoke-virtual {p0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->finish()V

    return-void
.end method

.method private static synthetic bY(II)V
    .locals 0

    return-void
.end method

.method static synthetic c(Lcom/mimikko/schedule/activity/ScheduleEditActivity;)Landroid/widget/TextView;
    .locals 0

    .line 76
    iget-object p0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcN:Landroid/widget/TextView;

    return-object p0
.end method

.method private c(Landroid/app/Dialog;)V
    .locals 3

    .line 410
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getRingType()Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->CUSTOM:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1

    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    .line 411
    invoke-static {p0, v0}, Landroid/support/v4/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    .line 413
    new-instance p1, Ldef/bfz$a;

    invoke-virtual {p0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 414
    sget v0, Lcom/mimikko/schedule/c$m;->schedule_tip:I

    invoke-virtual {p1, v0}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object p1

    sget v0, Lcom/mimikko/schedule/c$m;->schedule_need_read_storage_permission:I

    .line 415
    invoke-virtual {p1, v0}, Ldef/bfz$a;->nO(I)Ldef/bfz$a;

    move-result-object p1

    sget v0, Lcom/mimikko/schedule/c$m;->schedule_open_read_permission:I

    new-instance v1, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$sW00ogUrD5xgZfSD5zM6rjCSZgk;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$sW00ogUrD5xgZfSD5zM6rjCSZgk;-><init>(Lcom/mimikko/schedule/activity/ScheduleEditActivity;)V

    .line 416
    invoke-virtual {p1, v0, v1}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 420
    invoke-virtual {p1}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object p1

    .line 421
    invoke-virtual {p1}, Ldef/bfz;->show()V

    goto/16 :goto_0

    .line 424
    :cond_0
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 426
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "MaxNumber"

    .line 427
    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v0, "defaute_selected_audio_file"

    .line 428
    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getCustomAudio()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/16 v0, 0x300

    .line 429
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 431
    :cond_1
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getRingType()Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->VIBRATE:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    if-ne v0, v1, :cond_2

    .line 433
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->VIBRATE:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setRingType(Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;)V

    .line 434
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setCustomAudio(Ljava/lang/String;)V

    .line 435
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0, v2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setVibrate(Z)V

    const/16 v0, 0x8

    .line 436
    invoke-direct {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->ow(I)V

    .line 437
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    goto :goto_0

    .line 438
    :cond_2
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getRingType()Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->DEFAULT:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_3

    .line 440
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->DEFAULT:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setRingType(Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;)V

    .line 441
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setCustomAudio(Ljava/lang/String;)V

    .line 442
    invoke-direct {p0, v2}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->ow(I)V

    .line 443
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    goto :goto_0

    .line 445
    :cond_3
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->SERVANT:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setRingType(Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;)V

    .line 446
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setCustomAudio(Ljava/lang/String;)V

    .line 447
    invoke-direct {p0, v2}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->ow(I)V

    .line 448
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    :goto_0
    return-void
.end method

.method private co(Landroid/view/View;)V
    .locals 2

    const-wide/16 v0, 0x2ee

    .line 645
    invoke-static {p1, v0, v1}, Ldef/bko;->a(Landroid/view/View;J)V

    return-void
.end method

.method static synthetic d(Lcom/mimikko/schedule/activity/ScheduleEditActivity;)V
    .locals 0

    .line 76
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->awS()V

    return-void
.end method

.method private fa(Z)V
    .locals 2

    .line 395
    sget v0, Lcom/mimikko/schedule/c$i;->schedule_vibrate_icon:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    if-eqz p1, :cond_0

    .line 397
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setVibrate(Z)V

    .line 398
    sget p1, Lcom/mimikko/schedule/c$i;->schedule_vibrate_label:I

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->cvG:I

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 399
    iget p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->cvG:I

    invoke-static {v0, p1}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    goto :goto_0

    .line 401
    :cond_0
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setVibrate(Z)V

    .line 402
    sget p1, Lcom/mimikko/schedule/c$i;->schedule_vibrate_label:I

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    sget v1, Lcom/mimikko/schedule/c$f;->textColorGray:I

    invoke-static {p0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 403
    sget p1, Lcom/mimikko/schedule/c$f;->textColorGray:I

    invoke-static {p0, p1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-static {v0, p1}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    .line 405
    :goto_0
    invoke-direct {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->co(Landroid/view/View;)V

    return-void
.end method

.method private static synthetic k(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 640
    invoke-interface {p0}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method private synthetic l(Landroid/content/DialogInterface;I)V
    .locals 0

    const-string p1, "android.permission.READ_EXTERNAL_STORAGE"

    .line 417
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x2c3

    .line 418
    invoke-static {p0, p1, p2}, Landroid/support/v4/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic lambda$-6wLgBvs7vB1Y4H4Ektck5RVfuE(Lcom/mimikko/schedule/view/a;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->a(Lcom/mimikko/schedule/view/a;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic lambda$8ChwDCW2OW0nPOaDUGW4QKoPbC4(II)V
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->bY(II)V

    return-void
.end method

.method public static synthetic lambda$Av-1Z9fbJAjhK-1cJDCAYFH8mKg(Lcom/mimikko/schedule/activity/ScheduleEditActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->aL(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$EyJQndsvt6TX7GCKVlmhgjA9ddw(Lcom/mimikko/schedule/activity/ScheduleEditActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->ox(I)V

    return-void
.end method

.method public static synthetic lambda$Kh-_UzQAKQwTx_eh7Qj43ULfSsk(Lcom/mimikko/schedule/activity/ScheduleEditActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->aR(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$M3FI1JEKxgW1C2B26GMKBO6yQbQ(Lcom/mimikko/schedule/activity/ScheduleEditActivity;Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->a(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;Z)V

    return-void
.end method

.method public static synthetic lambda$MHYRwWxUIgyf70H2gC1yWn7x-k0(Lcom/mimikko/schedule/activity/ScheduleEditActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->bI(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$SfRoR0ZjPTPO7OuyrDpz_FWFBV4(Lcom/mimikko/schedule/activity/ScheduleEditActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->aU(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$a28bEkzL7hrCL7z9xjoKl1mPeZU(Lcom/mimikko/schedule/activity/ScheduleEditActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->aO(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$co9R-3blUQNTcmf9en9sL9FsVx8(Lcom/mimikko/schedule/activity/ScheduleEditActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->aS(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$fUhgZ0r5LO-Jvq8FfLW9TwG2GGw(Lcom/mimikko/schedule/activity/ScheduleEditActivity;Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;Lcom/mimikko/schedule/view/a;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->a(Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;Lcom/mimikko/schedule/view/a;)V

    return-void
.end method

.method public static synthetic lambda$gDXnfjU2pjV4Dl8T9UUa7nSd5s0(Lcom/mimikko/schedule/activity/ScheduleEditActivity;Lcom/mimikko/schedule/view/a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->a(Lcom/mimikko/schedule/view/a;)V

    return-void
.end method

.method public static synthetic lambda$kQKZ7j_ZpT-u6L6Mwmz9DBH3lJ0(Lcom/mimikko/schedule/activity/ScheduleEditActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->aQ(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$sW00ogUrD5xgZfSD5zM6rjCSZgk(Lcom/mimikko/schedule/activity/ScheduleEditActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->l(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$wjW2Md969cyozriTXhLJmUl79Cc(Lcom/mimikko/schedule/activity/ScheduleEditActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->aP(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$xVhw19_YreEWnCZkFcx4fs91BcQ(Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->k(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$yRDQv-isia7bCsjEDeJ-J5PeX58(Lcom/mimikko/schedule/activity/ScheduleEditActivity;Lcom/mimikko/schedule/view/a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->b(Lcom/mimikko/schedule/view/a;)V

    return-void
.end method

.method public static synthetic lambda$zjA__HYc4vnUp0cr1B3a4pdnOeY(Lcom/mimikko/schedule/activity/ScheduleEditActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->aT(Landroid/view/View;)V

    return-void
.end method

.method private ou(I)Ljava/lang/String;
    .locals 1

    .line 308
    sget-object v0, Ldef/bkr;->ddF:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method private ov(I)V
    .locals 5

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 380
    :goto_0
    sget v0, Lcom/mimikko/schedule/c$i;->date_radio_button:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    .line 381
    sget v1, Lcom/mimikko/schedule/c$i;->period_radio_button:I

    invoke-virtual {p0, v1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RadioButton;

    .line 382
    sget v2, Lcom/mimikko/schedule/c$f;->normal:I

    invoke-static {p0, v2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    .line 383
    sget v3, Lcom/mimikko/schedule/c$f;->text_content:I

    invoke-static {p0, v3}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    if-eqz p1, :cond_1

    move v4, v3

    goto :goto_1

    :cond_1
    move v4, v2

    .line 384
    :goto_1
    invoke-virtual {v0, v4}, Landroid/widget/RadioButton;->setTextColor(I)V

    if-eqz p1, :cond_2

    goto :goto_2

    :cond_2
    move v2, v3

    .line 385
    :goto_2
    invoke-virtual {v1, v2}, Landroid/widget/RadioButton;->setTextColor(I)V

    return-void
.end method

.method private ow(I)V
    .locals 3

    .line 456
    sget v0, Lcom/mimikko/schedule/c$i;->schedule_vibrate_tip_item:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 457
    sget v1, Lcom/mimikko/schedule/c$i;->vibrate_item_divider:I

    invoke-virtual {p0, v1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-nez p1, :cond_0

    .line 459
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcU:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    iget-object v2, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->isVibrate()Z

    move-result v2

    invoke-virtual {p1, v2}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->setChecked(Z)V

    const/4 p1, 0x0

    .line 460
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 461
    invoke-virtual {v1, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 463
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 464
    invoke-virtual {v1, p1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private ox(I)V
    .locals 2

    .line 472
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcT:Landroid/widget/ScrollView;

    sget v1, Lcom/mimikko/schedule/c$i;->schedule_repeat_icon:I

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->co(Landroid/view/View;)V

    .line 473
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setRepeatWeek(I)V

    .line 474
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getRepeatWeek()I

    move-result p1

    if-lez p1, :cond_0

    .line 475
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcQ:Landroid/widget/ImageView;

    iget v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->cvG:I

    invoke-static {p1, v0}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    .line 476
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcS:Landroid/widget/TextView;

    iget v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->cvG:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 478
    :cond_0
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcQ:Landroid/widget/ImageView;

    sget v0, Lcom/mimikko/schedule/c$f;->textColorGray:I

    invoke-static {p0, v0}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-static {p1, v0}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    .line 479
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcS:Landroid/widget/TextView;

    sget v0, Lcom/mimikko/schedule/c$f;->textColorGray:I

    invoke-static {p0, v0}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_0
    return-void
.end method

.method private oy(I)V
    .locals 3

    .line 637
    new-instance v0, Ldef/bfz$a;

    invoke-direct {v0, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 638
    sget v1, Lcom/mimikko/schedule/c$m;->schedule_tip:I

    invoke-virtual {v0, v1}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v1

    .line 639
    invoke-virtual {v1, p1}, Ldef/bfz$a;->nO(I)Ldef/bfz$a;

    move-result-object p1

    sget v1, Lcom/mimikko/schedule/c$m;->know:I

    sget-object v2, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$xVhw19_YreEWnCZkFcx4fs91BcQ;->INSTANCE:Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$xVhw19_YreEWnCZkFcx4fs91BcQ;

    .line 640
    invoke-virtual {p1, v1, v2}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    .line 641
    invoke-virtual {v0}, Ldef/bfz$a;->atN()Ldef/bfz;

    return-void
.end method


# virtual methods
.method protected abX()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public aca()V
    .locals 2

    .line 314
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->aca()V

    .line 316
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->isRepeat()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->isMultiType()Z

    move-result v0

    if-nez v0, :cond_0

    .line 318
    sget v0, Lcom/mimikko/schedule/c$i;->schedule_setting_repeat:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 319
    :cond_0
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->isRepeat()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->isMultiType()Z

    move-result v0

    if-nez v0, :cond_1

    .line 321
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcH:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v0, v1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setVisibility(I)V

    goto :goto_0

    .line 324
    :cond_1
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcJ:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 325
    sget v0, Lcom/mimikko/schedule/c$i;->line_title:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 326
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcK:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public acf()V
    .locals 3

    .line 332
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->acf()V

    .line 334
    sget v0, Lcom/mimikko/schedule/c$i;->schedule_edit_back:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$MHYRwWxUIgyf70H2gC1yWn7x-k0;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$MHYRwWxUIgyf70H2gC1yWn7x-k0;-><init>(Lcom/mimikko/schedule/activity/ScheduleEditActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 336
    sget v0, Lcom/mimikko/schedule/c$i;->schedule_edit_ok:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$Av-1Z9fbJAjhK-1cJDCAYFH8mKg;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$Av-1Z9fbJAjhK-1cJDCAYFH8mKg;-><init>(Lcom/mimikko/schedule/activity/ScheduleEditActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 338
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcP:Landroid/widget/EditText;

    new-instance v1, Lcom/mimikko/schedule/activity/ScheduleEditActivity$a;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/mimikko/schedule/activity/ScheduleEditActivity$a;-><init>(Lcom/mimikko/schedule/activity/ScheduleEditActivity;Lcom/mimikko/schedule/activity/ScheduleEditActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 340
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcL:Landroid/widget/RadioButton;

    new-instance v1, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$SfRoR0ZjPTPO7OuyrDpz_FWFBV4;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$SfRoR0ZjPTPO7OuyrDpz_FWFBV4;-><init>(Lcom/mimikko/schedule/activity/ScheduleEditActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 342
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcM:Landroid/widget/RadioButton;

    new-instance v1, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$zjA__HYc4vnUp0cr1B3a4pdnOeY;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$zjA__HYc4vnUp0cr1B3a4pdnOeY;-><init>(Lcom/mimikko/schedule/activity/ScheduleEditActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 344
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcR:Landroid/widget/ImageView;

    new-instance v1, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$co9R-3blUQNTcmf9en9sL9FsVx8;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$co9R-3blUQNTcmf9en9sL9FsVx8;-><init>(Lcom/mimikko/schedule/activity/ScheduleEditActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 346
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcJ:Landroid/widget/RelativeLayout;

    new-instance v1, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$Kh-_UzQAKQwTx_eh7Qj43ULfSsk;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$Kh-_UzQAKQwTx_eh7Qj43ULfSsk;-><init>(Lcom/mimikko/schedule/activity/ScheduleEditActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 348
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcF:Lcom/mimikko/common/ui/settinglist/ListItem;

    new-instance v1, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$kQKZ7j_ZpT-u6L6Mwmz9DBH3lJ0;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$kQKZ7j_ZpT-u6L6Mwmz9DBH3lJ0;-><init>(Lcom/mimikko/schedule/activity/ScheduleEditActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 350
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcG:Lcom/mimikko/common/ui/settinglist/ListItem;

    new-instance v1, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$wjW2Md969cyozriTXhLJmUl79Cc;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$wjW2Md969cyozriTXhLJmUl79Cc;-><init>(Lcom/mimikko/schedule/activity/ScheduleEditActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 352
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcH:Lcom/mimikko/common/ui/settinglist/ListItem;

    new-instance v1, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$a28bEkzL7hrCL7z9xjoKl1mPeZU;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$a28bEkzL7hrCL7z9xjoKl1mPeZU;-><init>(Lcom/mimikko/schedule/activity/ScheduleEditActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 354
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcI:Lcom/mimikko/schedule/view/WeekRepeatPicker;

    new-instance v1, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$EyJQndsvt6TX7GCKVlmhgjA9ddw;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$EyJQndsvt6TX7GCKVlmhgjA9ddw;-><init>(Lcom/mimikko/schedule/activity/ScheduleEditActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/schedule/view/WeekRepeatPicker;->a(Lcom/mimikko/schedule/view/WeekRepeatPicker$a;)V

    .line 356
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcU:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    new-instance v1, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$M3FI1JEKxgW1C2B26GMKBO6yQbQ;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleEditActivity$M3FI1JEKxgW1C2B26GMKBO6yQbQ;-><init>(Lcom/mimikko/schedule/activity/ScheduleEditActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->setOnCheckedChangeListener(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$a;)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 676
    sget v0, Lcom/mimikko/schedule/c$l;->activity_schedule_edit:I

    return v0
.end method

.method protected o(Landroid/os/Bundle;)V
    .locals 2

    .line 121
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->o(Landroid/os/Bundle;)V

    .line 123
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/atr;->inject(Ljava/lang/Object;)V

    .line 125
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->awU()V

    .line 127
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->getSkinThemeColor()I

    move-result p1

    iput p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->cvG:I

    .line 128
    sget p1, Lcom/mimikko/schedule/c$i;->schedule_edit_main:I

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    iput-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcT:Landroid/widget/ScrollView;

    .line 129
    sget p1, Lcom/mimikko/schedule/c$i;->schedule_edit_tip_item:I

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/mimikko/common/ui/settinglist/ListItem;

    iput-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcF:Lcom/mimikko/common/ui/settinglist/ListItem;

    .line 130
    sget p1, Lcom/mimikko/schedule/c$i;->schedule_edit_time_item:I

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/mimikko/common/ui/settinglist/ListItem;

    iput-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcG:Lcom/mimikko/common/ui/settinglist/ListItem;

    .line 131
    sget p1, Lcom/mimikko/schedule/c$i;->schedule_edit_date_item:I

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/mimikko/common/ui/settinglist/ListItem;

    iput-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcH:Lcom/mimikko/common/ui/settinglist/ListItem;

    .line 132
    sget p1, Lcom/mimikko/schedule/c$i;->schedule_set_repeat:I

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcK:Landroid/widget/RelativeLayout;

    .line 133
    sget p1, Lcom/mimikko/schedule/c$i;->date_radio_button:I

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioButton;

    iput-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcL:Landroid/widget/RadioButton;

    .line 134
    sget p1, Lcom/mimikko/schedule/c$i;->period_radio_button:I

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioButton;

    iput-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcM:Landroid/widget/RadioButton;

    .line 135
    sget p1, Lcom/mimikko/schedule/c$i;->week_repeat_picker:I

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/mimikko/schedule/view/WeekRepeatPicker;

    iput-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcI:Lcom/mimikko/schedule/view/WeekRepeatPicker;

    .line 136
    sget p1, Lcom/mimikko/schedule/c$i;->schedule_repeat_icon:I

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcQ:Landroid/widget/ImageView;

    .line 137
    sget p1, Lcom/mimikko/schedule/c$i;->schedule_repeat_label:I

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcS:Landroid/widget/TextView;

    .line 138
    sget p1, Lcom/mimikko/schedule/c$i;->schedule_edit_title_item:I

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcJ:Landroid/widget/RelativeLayout;

    .line 139
    sget p1, Lcom/mimikko/schedule/c$i;->schedule_doc:I

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcN:Landroid/widget/TextView;

    .line 140
    sget p1, Lcom/mimikko/schedule/c$i;->schedule_time:I

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcO:Landroid/widget/TextView;

    .line 141
    sget p1, Lcom/mimikko/schedule/c$i;->schedule_vibrate_switch:I

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    iput-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcU:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    .line 142
    sget p1, Lcom/mimikko/schedule/c$i;->schedule_edit_title:I

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcP:Landroid/widget/EditText;

    .line 143
    sget p1, Lcom/mimikko/schedule/c$i;->schedule_edit_left_icon:I

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcR:Landroid/widget/ImageView;

    .line 145
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcU:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    iget v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->cvG:I

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Ldef/bhs;->a(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;IZ)V

    .line 146
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcL:Landroid/widget/RadioButton;

    iget v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->cvG:I

    invoke-static {p1, v0}, Ldef/bhs;->a(Landroid/widget/CompoundButton;I)V

    .line 147
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcM:Landroid/widget/RadioButton;

    iget v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->cvG:I

    invoke-static {p1, v0}, Ldef/bhs;->a(Landroid/widget/CompoundButton;I)V

    .line 148
    sget p1, Lcom/mimikko/schedule/c$i;->iv_schedule_title_icon1:I

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iget v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->cvG:I

    invoke-static {p1, v0}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    .line 149
    sget p1, Lcom/mimikko/schedule/c$i;->schedule_set_repeat_text_view:I

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->cvG:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 150
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->avd()Z

    move-result p1

    if-nez p1, :cond_0

    .line 151
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcT:Landroid/widget/ScrollView;

    sget v0, Lcom/mimikko/schedule/c$f;->colorPrimary:I

    invoke-static {p0, v0}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    goto :goto_0

    .line 153
    :cond_0
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcP:Landroid/widget/EditText;

    sget v0, Lcom/mimikko/schedule/c$f;->text_content:I

    invoke-static {p0, v0}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTextColor(I)V

    .line 156
    :goto_0
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object p1

    sget-object v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->BIRTHDAY:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    if-ne p1, v0, :cond_1

    .line 157
    invoke-static {p0}, Ldef/bkq;->al(Landroid/app/Activity;)Z

    move-result p1

    xor-int/2addr p1, v1

    iput-boolean p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcE:Z

    .line 160
    :cond_1
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->awT()V

    .line 162
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->awQ()V

    .line 164
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->awP()V

    .line 166
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->awS()V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    const/16 v0, 0x300

    if-eq p1, v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 p1, -0x1

    const/4 v0, 0x0

    if-ne p2, p1, :cond_1

    const-string p1, "ResultPickAudio"

    .line 684
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getParcelableArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    .line 685
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-eqz p2, :cond_2

    .line 686
    iget-object p2, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    sget-object p3, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->CUSTOM:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    invoke-virtual {p2, p3}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setRingType(Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;)V

    .line 687
    iget-object p2, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;

    invoke-virtual {p1}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setCustomAudio(Ljava/lang/String;)V

    goto :goto_0

    .line 690
    :cond_1
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getCustomAudio()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 691
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    sget-object p2, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->SERVANT:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setRingType(Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;)V

    .line 692
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcF:Lcom/mimikko/common/ui/settinglist/ListItem;

    sget-object p2, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->SERVANT:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->getType()I

    move-result p2

    invoke-direct {p0, p2}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->ou(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->a(Lcom/mimikko/common/ui/settinglist/ListItem;Ljava/lang/String;)V

    .line 695
    :cond_2
    :goto_0
    invoke-direct {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->ow(I)V

    :goto_1
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0
    .param p2    # [Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # [I
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 651
    invoke-super {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x2c3

    if-ne p1, p2, :cond_0

    const/4 p1, 0x0

    .line 653
    aget p1, p3, p1

    :cond_0
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 5

    .line 286
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 287
    iget-boolean p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcE:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 288
    iput-boolean p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcE:Z

    .line 290
    sget p1, Lcom/mimikko/schedule/c$i;->wrap_iv_schedule_title_icon:I

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    .line 291
    new-instance v0, Lcom/mimikko/schedule/view/shineview/ShineView$a;

    invoke-direct {v0}, Lcom/mimikko/schedule/view/shineview/ShineView$a;-><init>()V

    .line 292
    invoke-static {p0}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    iput v1, v0, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfz:I

    .line 293
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    iput v1, v0, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfA:I

    .line 294
    sget v1, Lcom/mimikko/schedule/c$i;->schedule_icon:I

    invoke-virtual {p0, v1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-double v1, v1

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v1, v1, v3

    double-to-int v1, v1

    iput v1, v0, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfB:I

    .line 295
    new-instance v1, Lcom/mimikko/schedule/view/shineview/ShineView;

    invoke-virtual {p0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lcom/mimikko/schedule/view/shineview/ShineView;-><init>(Landroid/content/Context;Lcom/mimikko/schedule/view/shineview/ShineView$a;)V

    .line 296
    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

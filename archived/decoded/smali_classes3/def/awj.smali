.class public Ldef/awj;
.super Ldef/awi;
.source "BirthdayFragment.java"


# instance fields
.field bYt:Ldef/awr;

.field private final bYw:I

.field private final bYx:I

.field bYy:Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Ldef/awi;-><init>()V

    const/4 v0, 0x3

    .line 26
    iput v0, p0, Ldef/awj;->bYw:I

    const/4 v0, 0x5

    .line 27
    iput v0, p0, Ldef/awj;->bYx:I

    return-void
.end method

.method private ZR()V
    .locals 2

    .line 55
    sget v0, Ldef/awf$i;->btn_birthday_next:I

    invoke-virtual {p0, v0}, Ldef/awj;->kg(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$awj$8V1ths-uEgM4ul7KgBFJAERH7rQ;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$awj$8V1ths-uEgM4ul7KgBFJAERH7rQ;-><init>(Ldef/awj;)V

    .line 56
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 58
    sget v0, Ldef/awf$i;->btn_birthday_back:I

    invoke-virtual {p0, v0}, Ldef/awj;->kg(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$awj$zcgJaEq7wVqPm-aazNUtkNvWw_U;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$awj$zcgJaEq7wVqPm-aazNUtkNvWw_U;-><init>(Ldef/awj;)V

    .line 59
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 61
    iget-object v0, p0, Ldef/awj;->bYy:Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;

    new-instance v1, Ldef/-$$Lambda$awj$BpZI2Ahkxy4ndQ4k44_Su_A0HSA;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$awj$BpZI2Ahkxy4ndQ4k44_Su_A0HSA;-><init>(Ldef/awj;)V

    invoke-virtual {v0, v1}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setOnDateSelectedListener(Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker$a;)V

    return-void
.end method

.method private synthetic a(Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;Ljava/util/Date;)V
    .locals 0

    .line 61
    iget-object p1, p0, Ldef/awj;->bYt:Ldef/awr;

    invoke-virtual {p1, p2}, Ldef/awr;->d(Ljava/util/Date;)V

    return-void
.end method

.method private adi()V
    .locals 3

    .line 78
    iget-object v0, p0, Ldef/awj;->bYy:Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setCurved(Z)V

    .line 79
    iget-object v0, p0, Ldef/awj;->bYy:Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;

    invoke-virtual {v0, v1}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setAtmospheric(Z)V

    .line 80
    iget-object v0, p0, Ldef/awj;->bYy:Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setCyclic(Z)V

    .line 81
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v0

    .line 83
    iget-object v2, p0, Ldef/awj;->bYy:Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    const/16 v1, 0x76c

    invoke-virtual {v2, v1, v0}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setYearFrame(II)V

    .line 84
    iget-object v0, p0, Ldef/awj;->bYy:Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;

    const-string v1, "#80ffffff"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setItemTextColor(I)V

    .line 85
    iget-object v0, p0, Ldef/awj;->bYy:Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setVisibleItemCount(I)V

    .line 86
    iget-object v0, p0, Ldef/awj;->bYy:Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;

    invoke-virtual {p0}, Ldef/awj;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Ldef/awf$g;->seleted_date_text_size:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setItemTextSize(I)V

    .line 87
    iget-object v0, p0, Ldef/awj;->bYy:Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;

    invoke-virtual {p0}, Ldef/awj;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Ldef/awf$f;->textColorWhite:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setSelectedItemTextColor(I)V

    .line 89
    iget-object v0, p0, Ldef/awj;->bYy:Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;

    invoke-virtual {v0}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->getTextViewYear()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p0}, Ldef/awj;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Ldef/awf$f;->textColorWhite:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 90
    iget-object v0, p0, Ldef/awj;->bYy:Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;

    invoke-virtual {v0}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->getTextViewMonth()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p0}, Ldef/awj;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Ldef/awf$f;->textColorWhite:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 91
    iget-object v0, p0, Ldef/awj;->bYy:Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;

    invoke-virtual {v0}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->getTextViewDay()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p0}, Ldef/awj;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Ldef/awf$f;->textColorWhite:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 93
    iget-object v0, p0, Ldef/awj;->bYy:Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;

    invoke-virtual {v0}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->getWheelYearPicker()Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/awj;->a(Lcom/aigestudio/wheelpicker/WheelPicker;)V

    .line 94
    iget-object v0, p0, Ldef/awj;->bYy:Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;

    invoke-virtual {v0}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->getWheelMonthPicker()Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/awj;->a(Lcom/aigestudio/wheelpicker/WheelPicker;)V

    .line 95
    iget-object v0, p0, Ldef/awj;->bYy:Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;

    invoke-virtual {v0}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->getWheelDayPicker()Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/awj;->a(Lcom/aigestudio/wheelpicker/WheelPicker;)V

    return-void
.end method

.method private synthetic as(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 59
    iget-object p1, p0, Ldef/awj;->bYt:Ldef/awr;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Ldef/awr;->setCurrentItem(I)V

    return-void
.end method

.method private synthetic at(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 56
    iget-object p1, p0, Ldef/awj;->bYt:Ldef/awr;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Ldef/awr;->setCurrentItem(I)V

    return-void
.end method

.method public static synthetic lambda$8V1ths-uEgM4ul7KgBFJAERH7rQ(Ldef/awj;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/awj;->at(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$BpZI2Ahkxy4ndQ4k44_Su_A0HSA(Ldef/awj;Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;Ljava/util/Date;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ldef/awj;->a(Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;Ljava/util/Date;)V

    return-void
.end method

.method public static synthetic lambda$zcgJaEq7wVqPm-aazNUtkNvWw_U(Ldef/awj;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/awj;->as(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/aigestudio/wheelpicker/WheelPicker;)V
    .locals 4

    .line 100
    invoke-virtual {p0}, Ldef/awj;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Ldef/awf$g;->common_padding:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 101
    invoke-virtual {p1}, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingLeft()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p1}, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingTop()I

    move-result v2

    .line 102
    invoke-virtual {p1}, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingRight()I

    move-result v3

    add-int/2addr v3, v0

    invoke-virtual {p1}, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingBottom()I

    move-result v0

    .line 101
    invoke-virtual {p1, v1, v2, v3, v0}, Lcom/aigestudio/wheelpicker/WheelPicker;->setPadding(IIII)V

    return-void
.end method

.method protected aV(Landroid/view/View;)V
    .locals 1

    .line 40
    invoke-super {p0, p1}, Ldef/awi;->aV(Landroid/view/View;)V

    .line 41
    invoke-virtual {p0}, Ldef/awj;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->adc()Ldef/awr;

    move-result-object v0

    iput-object v0, p0, Ldef/awj;->bYt:Ldef/awr;

    .line 42
    sget v0, Ldef/awf$i;->picker_birthday:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;

    iput-object p1, p0, Ldef/awj;->bYy:Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;

    return-void
.end method

.method protected aW(Landroid/view/View;)V
    .locals 0

    .line 47
    invoke-super {p0, p1}, Ldef/awi;->aW(Landroid/view/View;)V

    .line 49
    invoke-direct {p0}, Ldef/awj;->adi()V

    .line 51
    invoke-direct {p0}, Ldef/awj;->ZR()V

    return-void
.end method

.method protected adg()I
    .locals 1

    .line 35
    sget v0, Ldef/awf$l;->fragment_new_birthday:I

    return v0
.end method

.method public setUserVisibleHint(Z)V
    .locals 3

    .line 66
    invoke-super {p0, p1}, Ldef/awi;->setUserVisibleHint(Z)V

    if-eqz p1, :cond_0

    .line 68
    iget-object p1, p0, Ldef/awj;->bYt:Ldef/awr;

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Ldef/awr;->ki(I)V

    .line 69
    invoke-virtual {p0}, Ldef/awj;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Ldef/awj;->bYt:Ldef/awr;

    .line 70
    invoke-virtual {v0}, Ldef/awr;->adv()Ljava/lang/String;

    move-result-object v0

    sget v1, Ldef/awf$m;->dateformat_date_with_year_zh:I

    .line 69
    invoke-static {p1, v0, v1}, Ldef/bgs;->g(Landroid/content/Context;Ljava/lang/String;I)Ljava/util/Calendar;

    move-result-object p1

    .line 71
    iget-object v0, p0, Ldef/awj;->bYy:Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setSelectedYear(I)V

    .line 72
    iget-object v0, p0, Ldef/awj;->bYy:Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;

    const/4 v2, 0x2

    invoke-virtual {p1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    add-int/2addr v2, v1

    invoke-virtual {v0, v2}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setSelectedMonth(I)V

    .line 73
    iget-object v0, p0, Ldef/awj;->bYy:Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;

    const/4 v1, 0x5

    invoke-virtual {p1, v1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setSelectedDay(I)V

    :cond_0
    return-void
.end method

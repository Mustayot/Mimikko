.class public Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;
.super Landroid/widget/LinearLayout;
.source "ReSignCalendarView.java"

# interfaces
.implements Landroid/support/v4/view/ViewPager$OnPageChangeListener;
.implements Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$a;,
        Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$b;,
        Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ReSignCalendarView"

.field public static final bWW:I = 0x7

.field public static final bWX:I = 0x5

.field public static final bWY:I = 0x5

.field public static final bWZ:I = 0x6

.field private static final bXa:I = 0x1

.field private static final bXb:I = 0x7


# instance fields
.field private bXc:Landroid/view/ViewGroup;

.field private bXd:Landroid/widget/LinearLayout;

.field private bXe:Landroid/support/v4/view/ViewPager;

.field private bXf:Landroid/widget/ProgressBar;

.field private bXg:Landroid/widget/TextView;

.field private bXh:I

.field private bXi:I

.field private bXj:Landroid/widget/ImageView;

.field private bXk:Landroid/widget/ImageView;

.field private bXl:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;

.field private bXm:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 73
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 77
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 5
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 81
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 82
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget p3, Ldef/auu$l;->layout_resign_calendar:I

    invoke-virtual {p2, p3, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    const/4 p2, 0x1

    .line 83
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->setOrientation(I)V

    const/16 p3, 0x11

    .line 84
    invoke-virtual {p0, p3}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->setGravity(I)V

    .line 85
    sget p3, Ldef/auu$i;->title_content:I

    invoke-virtual {p0, p3}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/view/ViewGroup;

    iput-object p3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXc:Landroid/view/ViewGroup;

    .line 86
    sget p3, Ldef/auu$i;->week_container:I

    invoke-virtual {p0, p3}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXd:Landroid/widget/LinearLayout;

    .line 87
    sget p3, Ldef/auu$i;->calendar_content:I

    invoke-virtual {p0, p3}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/support/v4/view/ViewPager;

    iput-object p3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXe:Landroid/support/v4/view/ViewPager;

    .line 88
    sget p3, Ldef/auu$i;->progressBar:I

    invoke-virtual {p0, p3}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ProgressBar;

    iput-object p3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXf:Landroid/widget/ProgressBar;

    .line 89
    sget p3, Ldef/auu$i;->tv_date_title:I

    invoke-virtual {p0, p3}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXg:Landroid/widget/TextView;

    .line 90
    sget p3, Ldef/auu$i;->btn_left:I

    invoke-virtual {p0, p3}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    iput-object p3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXj:Landroid/widget/ImageView;

    .line 91
    sget p3, Ldef/auu$i;->btn_right:I

    invoke-virtual {p0, p3}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    iput-object p3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXk:Landroid/widget/ImageView;

    .line 92
    new-instance p3, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;

    invoke-direct {p3, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;)V

    iput-object p3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXl:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;

    .line 93
    iget-object p3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXe:Landroid/support/v4/view/ViewPager;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXl:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;

    invoke-virtual {p3, v0}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 94
    iget-object p3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXe:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p3, p0}, Landroid/support/v4/view/ViewPager;->addOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    .line 95
    sget p3, Ldef/auu$f;->textColorGray:I

    .line 96
    invoke-direct {p0, p3}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->getColor(I)I

    move-result p3

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->getSkinThemeColor()I

    move-result v0

    const v1, 0x101009e

    .line 95
    invoke-static {v1, p3, v0}, Ldef/bgr;->s(III)Landroid/content/res/ColorStateList;

    move-result-object p3

    .line 97
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXj:Landroid/widget/ImageView;

    invoke-static {v0, p3}, Ldef/bhs;->a(Landroid/widget/ImageView;Landroid/content/res/ColorStateList;)V

    .line 98
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXk:Landroid/widget/ImageView;

    invoke-static {v0, p3}, Ldef/bhs;->a(Landroid/widget/ImageView;Landroid/content/res/ColorStateList;)V

    .line 99
    iget-object p3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXj:Landroid/widget/ImageView;

    new-instance v0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/-$$Lambda$ReSignCalendarView$Lc4myZuh7BWnJAFMzX27rGkufBI;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/-$$Lambda$ReSignCalendarView$Lc4myZuh7BWnJAFMzX27rGkufBI;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;)V

    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    iget-object p3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXk:Landroid/widget/ImageView;

    new-instance v0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/-$$Lambda$ReSignCalendarView$90cI3TzW5h9m94KB6SdgvU9Z0fg;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/-$$Lambda$ReSignCalendarView$90cI3TzW5h9m94KB6SdgvU9Z0fg;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;)V

    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 102
    iget-object p3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXd:Landroid/widget/LinearLayout;

    .line 103
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Ldef/auu$c;->week_day_simple_array:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 104
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v0, v3

    .line 105
    invoke-direct {p0, v4}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->fs(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {p3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 107
    :cond_0
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget p3, Ldef/auu$l;->item_resign_date:I

    invoke-virtual {p1, p3, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 108
    invoke-virtual {p1, v2, v2}, Landroid/view/View;->measure(II)V

    .line 109
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXh:I

    .line 110
    iget p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXh:I

    mul-int/lit8 p1, p1, 0x5

    .line 111
    iget-object p3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXe:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p3, p1}, Landroid/support/v4/view/ViewPager;->setMinimumHeight(I)V

    .line 112
    iget-object p3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXe:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p3}, Landroid/support/v4/view/ViewPager;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    .line 113
    iput p1, p3, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 114
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->setLoading(Z)V

    .line 115
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXc:Landroid/view/ViewGroup;

    invoke-virtual {p2, v2, v2}, Landroid/view/ViewGroup;->measure(II)V

    .line 116
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXd:Landroid/widget/LinearLayout;

    invoke-virtual {p2, v2, v2}, Landroid/widget/LinearLayout;->measure(II)V

    .line 117
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXc:Landroid/view/ViewGroup;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getMeasuredHeight()I

    move-result p2

    iget-object p3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXd:Landroid/widget/LinearLayout;

    .line 118
    invoke-virtual {p3}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result p3

    add-int/2addr p2, p3

    add-int/2addr p2, p1

    iput p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXi:I

    const-string p2, "ReSignCalendarView"

    .line 120
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "ReSignCalendarView: reSignDateContentHeight="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", ddd="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v0, 0x3e2aaaac

    int-to-float p1, p1

    mul-float p1, p1, v0

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 123
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXf:Landroid/widget/ProgressBar;

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p2

    invoke-virtual {p2}, Ldef/bja;->getSkinThemeColor()I

    move-result p2

    invoke-static {p1, p2}, Ldef/bhs;->a(Landroid/widget/ProgressBar;I)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;)I
    .locals 0

    .line 48
    iget p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXh:I

    return p0
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;I)I
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->getColor(I)I

    move-result p0

    return p0
.end method

.method private synthetic aC(Landroid/view/View;)V
    .locals 0

    .line 99
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->acv()V

    return-void
.end method

.method private synthetic aM(Landroid/view/View;)V
    .locals 0

    .line 100
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->getNext()V

    return-void
.end method

.method private acv()V
    .locals 2

    .line 127
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXe:Landroid/support/v4/view/ViewPager;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXe:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v1}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    return-void
.end method

.method private cf(J)I
    .locals 1

    .line 259
    invoke-static {}, Ldef/awb;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v0

    .line 260
    invoke-virtual {v0, p1, p2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/4 p1, 0x1

    .line 261
    invoke-virtual {v0, p1}, Ljava/util/Calendar;->setFirstDayOfWeek(I)V

    const/4 p1, 0x4

    .line 262
    invoke-virtual {v0, p1}, Ljava/util/Calendar;->getActualMaximum(I)I

    move-result p1

    return p1
.end method

.method private fs(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 135
    new-instance v0, Landroid/support/v7/widget/AppCompatTextView;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/support/v7/widget/AppCompatTextView;-><init>(Landroid/content/Context;)V

    .line 136
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p1, 0x11

    .line 137
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 138
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->getSkinThemeColor()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 140
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v1, Ldef/auu$g;->common_text_size_normal:I

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    int-to-float p1, p1

    const/4 v1, 0x0

    .line 139
    invoke-virtual {v0, v1, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 141
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {p1, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 143
    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 144
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private getColor(I)I
    .locals 1

    .line 373
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    return p1
.end method

.method private getNext()V
    .locals 2

    .line 131
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXe:Landroid/support/v4/view/ViewPager;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXe:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v1}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    return-void
.end method

.method public static synthetic lambda$90cI3TzW5h9m94KB6SdgvU9Z0fg(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->aM(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$Lc4myZuh7BWnJAFMzX27rGkufBI(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->aC(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public onItemClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    .line 289
    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$b;

    .line 290
    invoke-virtual {p1, p3}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$b;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;

    if-eqz p1, :cond_0

    .line 291
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXm:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$a;

    if-eqz p2, :cond_0

    .line 292
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXm:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$a;

    invoke-interface {p2, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$a;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;)V

    :cond_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 3

    .line 150
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 151
    div-int/lit8 p2, p2, 0x8

    div-int/lit8 p2, p2, 0x2

    .line 152
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->getPaddingTop()I

    move-result v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->getPaddingBottom()I

    move-result v1

    invoke-virtual {p0, p2, v0, p2, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->setPadding(IIII)V

    .line 153
    iget p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXi:I

    .line 154
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->getPaddingTop()I

    move-result v0

    add-int/2addr p2, v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->getPaddingBottom()I

    move-result v0

    add-int/2addr p2, v0

    const-string v0, "ReSignCalendarView"

    .line 155
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onMeasure: height="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", mTotalCostHeight="

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXi:I

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 156
    iget p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXi:I

    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void
.end method

.method public onPageScrollStateChanged(I)V
    .locals 0

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 0

    return-void
.end method

.method public onPageSelected(I)V
    .locals 4

    const-string v0, "ReSignCalendarView"

    .line 272
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPageSelected: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 273
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXg:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXl:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;

    invoke-virtual {v1, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;->getPageTitle(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 274
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXj:Landroid/widget/ImageView;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-lez p1, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setEnabled(Z)V

    .line 275
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXk:Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXe:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v3}, Landroid/support/v4/view/ViewPager;->getChildCount()I

    move-result v3

    sub-int/2addr v3, v2

    if-ge p1, v3, :cond_1

    const/4 v1, 0x1

    :cond_1
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setEnabled(Z)V

    return-void
.end method

.method public setLoading(Z)V
    .locals 4

    .line 160
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXc:Landroid/view/ViewGroup;

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-nez p1, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    const/16 v3, 0x8

    :goto_0
    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 161
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXd:Landroid/widget/LinearLayout;

    if-nez p1, :cond_1

    const/4 v3, 0x0

    goto :goto_1

    :cond_1
    const/16 v3, 0x8

    :goto_1
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 162
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXe:Landroid/support/v4/view/ViewPager;

    if-nez p1, :cond_2

    const/4 v3, 0x0

    goto :goto_2

    :cond_2
    const/16 v3, 0x8

    :goto_2
    invoke-virtual {v0, v3}, Landroid/support/v4/view/ViewPager;->setVisibility(I)V

    .line 163
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXf:Landroid/widget/ProgressBar;

    if-eqz p1, :cond_3

    const/4 v1, 0x0

    :cond_3
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method

.method public setOnItemClickListener(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$a;)V
    .locals 0

    .line 284
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXm:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$a;

    return-void
.end method

.method public setUpReSignData(Ljava/util/List;)V
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    .line 167
    invoke-virtual {v0, v2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->setLoading(Z)V

    .line 168
    new-instance v3, Landroid/util/SparseArray;

    invoke-direct {v3}, Landroid/util/SparseArray;-><init>()V

    .line 169
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;

    .line 170
    invoke-virtual {v5}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->acu()I

    move-result v6

    invoke-virtual {v3, v6, v5}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_0

    .line 172
    :cond_0
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;

    .line 173
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, 0x1

    sub-int/2addr v5, v6

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;

    .line 174
    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->acu()I

    move-result v5

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->acu()I

    move-result v7

    if-le v5, v7, :cond_1

    move-object/from16 v17, v4

    move-object v4, v1

    move-object/from16 v1, v17

    .line 182
    :cond_1
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->getTimeStamp()J

    move-result-wide v7

    invoke-static {v7, v8}, Ldef/awb;->cd(J)I

    move-result v5

    .line 183
    invoke-static {}, Ldef/awb;->getCalendar()Ljava/util/Calendar;

    move-result-object v7

    .line 184
    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->getTimeStamp()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/4 v8, 0x5

    .line 185
    invoke-virtual {v7, v8, v6}, Ljava/util/Calendar;->set(II)V

    const/4 v9, 0x1

    .line 186
    :goto_1
    invoke-static {v7}, Ldef/awb;->b(Ljava/util/Calendar;)I

    move-result v10

    const/4 v11, 0x2

    if-ge v10, v5, :cond_2

    add-int/lit8 v9, v9, 0x1

    .line 188
    invoke-virtual {v7, v11, v6}, Ljava/util/Calendar;->add(II)V

    goto :goto_1

    .line 190
    :cond_2
    invoke-static {}, Ldef/awb;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v5

    invoke-static {v5}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v5

    .line 191
    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->getTimeStamp()J

    move-result-wide v12

    invoke-virtual {v5, v12, v13}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 192
    invoke-virtual {v5, v8, v6}, Ljava/util/Calendar;->set(II)V

    const/16 v10, 0xb

    .line 193
    invoke-virtual {v5, v10, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v10, 0xe

    .line 194
    invoke-virtual {v5, v10, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v10, 0xd

    .line 195
    invoke-virtual {v5, v10, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v10, 0xc

    .line 196
    invoke-virtual {v5, v10, v2}, Ljava/util/Calendar;->set(II)V

    const/4 v10, 0x7

    if-lt v9, v11, :cond_3

    .line 199
    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->getTimeStamp()J

    move-result-wide v12

    invoke-static {v12, v13}, Ldef/awb;->cc(J)I

    move-result v12

    .line 200
    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->getTimeStamp()J

    move-result-wide v13

    invoke-virtual {v7, v13, v14}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 201
    invoke-virtual {v7, v8, v6}, Ljava/util/Calendar;->set(II)V

    .line 202
    invoke-virtual {v7, v11, v6}, Ljava/util/Calendar;->add(II)V

    .line 203
    invoke-virtual {v7}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v13

    invoke-virtual {v7, v13, v14}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 204
    invoke-virtual {v7, v10, v6}, Ljava/util/Calendar;->set(II)V

    .line 205
    invoke-static {v7}, Ldef/awb;->a(Ljava/util/Calendar;)I

    move-result v4

    if-lt v12, v4, :cond_3

    .line 207
    invoke-virtual {v5, v11, v6}, Ljava/util/Calendar;->add(II)V

    add-int/lit8 v9, v9, -0x1

    :cond_3
    if-lt v9, v11, :cond_4

    .line 212
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->getTimeStamp()J

    move-result-wide v12

    invoke-static {v12, v13}, Ldef/awb;->cc(J)I

    move-result v4

    .line 213
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->getTimeStamp()J

    move-result-wide v12

    invoke-virtual {v7, v12, v13}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/4 v1, -0x1

    .line 214
    invoke-virtual {v7, v11, v1}, Ljava/util/Calendar;->add(II)V

    .line 215
    invoke-virtual {v7}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v12

    invoke-virtual {v7, v12, v13}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 216
    invoke-virtual {v7, v8}, Ljava/util/Calendar;->getActualMaximum(I)I

    move-result v1

    invoke-virtual {v7, v8, v1}, Ljava/util/Calendar;->set(II)V

    .line 217
    invoke-virtual {v7}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v12

    invoke-virtual {v7, v12, v13}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 218
    invoke-virtual {v7, v10, v10}, Ljava/util/Calendar;->set(II)V

    .line 219
    invoke-static {v7}, Ldef/awb;->a(Ljava/util/Calendar;)I

    move-result v1

    if-gt v4, v1, :cond_4

    add-int/lit8 v9, v9, -0x1

    :cond_4
    const-string v1, "ReSignCalendarView"

    .line 225
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "setUpReSignData: monthCount="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    iget-object v1, v0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXl:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;

    invoke-virtual {v1, v9}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;->ka(I)V

    .line 229
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v4, "yyyy\u5e74MM\u6708"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-direct {v1, v4, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 230
    invoke-static {}, Ldef/awb;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    const/4 v4, 0x0

    :goto_2
    if-ge v4, v9, :cond_7

    .line 232
    iget-object v7, v0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXl:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;

    invoke-virtual {v5}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v1, v12}, Ljava/text/DateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v4, v12}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;->u(ILjava/lang/String;)V

    .line 233
    invoke-static {}, Ldef/awb;->getCalendar()Ljava/util/Calendar;

    move-result-object v7

    .line 234
    invoke-virtual {v5}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v12

    invoke-virtual {v7, v12, v13}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 235
    invoke-virtual {v7, v10, v6}, Ljava/util/Calendar;->set(II)V

    .line 236
    invoke-virtual {v5}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v12

    invoke-direct {v0, v12, v13}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->cf(J)I

    move-result v12

    const/4 v13, 0x6

    .line 237
    invoke-static {v12, v8, v13}, Ldef/bha;->c(III)I

    move-result v12

    mul-int/lit8 v14, v12, 0x7

    .line 239
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15, v14}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v8, 0x0

    :goto_3
    if-ge v8, v14, :cond_6

    .line 241
    invoke-static {v7}, Ldef/awb;->a(Ljava/util/Calendar;)I

    move-result v10

    const-string v11, "ReSignCalendarView"

    .line 242
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "setUpReSignData: dayStamp="

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v11, v6}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 243
    invoke-virtual {v3, v10}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;

    if-nez v6, :cond_5

    .line 245
    new-instance v6, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;

    move/from16 v16, v14

    invoke-virtual {v7}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v13

    invoke-direct {v6, v13, v14, v10, v2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;-><init>(JII)V

    goto :goto_4

    :cond_5
    move/from16 v16, v14

    .line 247
    :goto_4
    invoke-interface {v15, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v6, 0x1

    const/4 v10, 0x6

    .line 248
    invoke-virtual {v7, v10, v6}, Ljava/util/Calendar;->add(II)V

    add-int/lit8 v8, v8, 0x1

    move/from16 v14, v16

    const/4 v10, 0x7

    const/4 v11, 0x2

    const/4 v13, 0x6

    goto :goto_3

    .line 250
    :cond_6
    iget-object v7, v0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXl:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;

    invoke-virtual {v7, v4, v15, v12}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$c;->a(ILjava/util/List;I)V

    const/4 v7, 0x2

    .line 251
    invoke-virtual {v5, v7, v6}, Ljava/util/Calendar;->add(II)V

    add-int/lit8 v4, v4, 0x1

    const/4 v8, 0x5

    const/4 v10, 0x7

    const/4 v11, 0x2

    goto/16 :goto_2

    :cond_7
    sub-int/2addr v9, v6

    .line 254
    iget-object v1, v0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->bXe:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v1, v9}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    .line 255
    invoke-virtual {v0, v9}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->onPageSelected(I)V

    return-void
.end method

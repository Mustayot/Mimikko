.class public Lcom/mimikko/schedule/view/WeekRepeatPicker;
.super Landroid/widget/LinearLayout;
.source "WeekRepeatPicker.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/schedule/view/WeekRepeatPicker$a;
    }
.end annotation


# static fields
.field private static final DIRECTION_LEFT:I = 0x0

.field private static final DIRECTION_RIGHT:I = 0x1

.field private static final dfd:I = -0x1


# instance fields
.field private dfe:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/schedule/view/CircleBackgroundButton;",
            ">;"
        }
    .end annotation
.end field

.field private dff:F

.field private dfg:F

.field private dfh:I

.field private dfi:I

.field private dfj:Z

.field private direction:I

.field private listeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/schedule/view/WeekRepeatPicker$a;",
            ">;"
        }
    .end annotation
.end field

.field private status:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 31
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfe:Ljava/util/List;

    .line 32
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->listeners:Ljava/util/List;

    const/4 p1, 0x0

    .line 34
    iput p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dff:F

    .line 35
    iput p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfg:F

    .line 37
    sget p1, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->WEEKDAY_EVERY_DAY:I

    iput p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->status:I

    .line 38
    iget p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->status:I

    iput p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfh:I

    const/4 p1, 0x0

    .line 39
    iput p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfi:I

    .line 40
    iput-boolean p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfj:Z

    const/4 p1, -0x1

    .line 41
    iput p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->direction:I

    .line 45
    invoke-direct {p0}, Lcom/mimikko/schedule/view/WeekRepeatPicker;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 49
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 31
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfe:Ljava/util/List;

    .line 32
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->listeners:Ljava/util/List;

    const/4 p1, 0x0

    .line 34
    iput p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dff:F

    .line 35
    iput p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfg:F

    .line 37
    sget p1, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->WEEKDAY_EVERY_DAY:I

    iput p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->status:I

    .line 38
    iget p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->status:I

    iput p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfh:I

    const/4 p1, 0x0

    .line 39
    iput p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfi:I

    .line 40
    iput-boolean p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfj:Z

    const/4 p1, -0x1

    .line 41
    iput p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->direction:I

    .line 50
    invoke-direct {p0}, Lcom/mimikko/schedule/view/WeekRepeatPicker;->init()V

    return-void
.end method

.method private a(Lcom/mimikko/schedule/view/CircleBackgroundButton;Z)V
    .locals 1

    .line 91
    invoke-static {}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->values()[Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    move-result-object p2

    iget v0, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfi:I

    aget-object p2, p2, v0

    .line 92
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->getMask()I

    move-result p2

    iget v0, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfh:I

    and-int/2addr p2, v0

    if-lez p2, :cond_0

    .line 93
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p2

    invoke-virtual {p2}, Ldef/bja;->getSkinThemeColor()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/mimikko/schedule/view/CircleBackgroundButton;->setBgColor(I)V

    const/4 p2, -0x1

    .line 94
    invoke-virtual {p1, p2}, Lcom/mimikko/schedule/view/CircleBackgroundButton;->setTextColor(I)V

    goto :goto_0

    .line 96
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/schedule/view/WeekRepeatPicker;->getContext()Landroid/content/Context;

    move-result-object p2

    sget v0, Lcom/mimikko/schedule/c$f;->schedule_circle_button_bg:I

    invoke-static {p2, v0}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/mimikko/schedule/view/CircleBackgroundButton;->setBgColor(I)V

    :goto_0
    return-void
.end method

.method private e(Landroid/graphics/RectF;)V
    .locals 10

    .line 65
    iget v0, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfh:I

    .line 66
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    const/4 v2, 0x0

    .line 67
    :goto_0
    iget-object v3, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfe:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 68
    iget-object v3, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfe:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimikko/schedule/view/CircleBackgroundButton;

    .line 69
    invoke-static {v2}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getWeekDay(I)Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    move-result-object v4

    .line 70
    iget v5, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfh:I

    invoke-static {v5, v4}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getStatus(ILcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;)Z

    move-result v5

    .line 71
    iget v6, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfi:I

    if-eq v2, v6, :cond_0

    .line 72
    invoke-virtual {v3}, Lcom/mimikko/schedule/view/CircleBackgroundButton;->getLeft()I

    move-result v6

    int-to-float v6, v6

    const/4 v7, 0x0

    invoke-virtual {v3}, Lcom/mimikko/schedule/view/CircleBackgroundButton;->getRight()I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {p0}, Lcom/mimikko/schedule/view/WeekRepeatPicker;->getMeasuredHeight()I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v1, v6, v7, v8, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 73
    iget v6, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->status:I

    invoke-static {v6, v4}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getStatus(ILcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;)Z

    move-result v6

    .line 75
    invoke-virtual {v1, p1}, Landroid/graphics/RectF;->intersect(Landroid/graphics/RectF;)Z

    move-result v7

    xor-int/2addr v6, v5

    xor-int/2addr v6, v7

    if-eqz v6, :cond_1

    .line 77
    iget v6, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfh:I

    xor-int/lit8 v7, v5, 0x1

    invoke-static {v6, v4, v7}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->changeStatus(ILcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;Z)I

    move-result v4

    iput v4, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfh:I

    .line 78
    invoke-direct {p0, v3, v5}, Lcom/mimikko/schedule/view/WeekRepeatPicker;->a(Lcom/mimikko/schedule/view/CircleBackgroundButton;Z)V

    goto :goto_1

    .line 80
    :cond_0
    iget-boolean v6, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfj:Z

    if-eqz v6, :cond_1

    .line 81
    iget v6, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfh:I

    xor-int/lit8 v7, v5, 0x1

    invoke-static {v6, v4, v7}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->changeStatus(ILcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;Z)I

    move-result v4

    iput v4, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfh:I

    .line 82
    invoke-direct {p0, v3, v5}, Lcom/mimikko/schedule/view/WeekRepeatPicker;->a(Lcom/mimikko/schedule/view/CircleBackgroundButton;Z)V

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 85
    :cond_2
    iget p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfh:I

    if-eq v0, p1, :cond_3

    const-string p1, "Status"

    .line 86
    iget v0, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfh:I

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-void
.end method

.method private init()V
    .locals 4

    .line 54
    invoke-virtual {p0}, Lcom/mimikko/schedule/view/WeekRepeatPicker;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/schedule/c$l;->widget_week_repeat_picker:I

    invoke-static {v0, v1, p0}, Lcom/mimikko/schedule/view/WeekRepeatPicker;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const/4 v0, 0x0

    .line 55
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/schedule/view/WeekRepeatPicker;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 56
    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/view/WeekRepeatPicker;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/mimikko/schedule/view/CircleBackgroundButton;

    .line 57
    invoke-virtual {v1, p0}, Lcom/mimikko/schedule/view/CircleBackgroundButton;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 58
    iget-object v2, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfe:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 59
    invoke-virtual {p0}, Lcom/mimikko/schedule/view/WeekRepeatPicker;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/mimikko/schedule/c$f;->schedule_circle_button_bg:I

    invoke-static {v2, v3}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/mimikko/schedule/view/CircleBackgroundButton;->setBgColor(I)V

    const/4 v2, -0x1

    .line 60
    invoke-virtual {v1, v2}, Lcom/mimikko/schedule/view/CircleBackgroundButton;->setTextColor(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/schedule/view/WeekRepeatPicker$a;)V
    .locals 1

    .line 116
    iget-object v0, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 117
    iget-object v0, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public oE(I)V
    .locals 5

    .line 101
    invoke-static {}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->values()[Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    move-result-object v0

    .line 102
    iput p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->status:I

    .line 103
    iput p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfh:I

    .line 104
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 107
    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->getMask()I

    move-result v3

    and-int/2addr v3, p1

    if-lez v3, :cond_0

    .line 108
    iget-object v3, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfe:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimikko/schedule/view/CircleBackgroundButton;

    .line 109
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v4

    invoke-virtual {v4}, Ldef/bja;->getSkinThemeColor()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/mimikko/schedule/view/CircleBackgroundButton;->setBgColor(I)V

    const/4 v4, -0x1

    .line 110
    invoke-virtual {v3, v4}, Lcom/mimikko/schedule/view/CircleBackgroundButton;->setTextColor(I)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 7

    .line 124
    iget-object v0, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfe:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    iput v0, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfi:I

    .line 125
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v0

    .line 126
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    .line 127
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/4 v2, -0x1

    const/4 v3, 0x1

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_2

    .line 162
    :pswitch_0
    iget p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->status:I

    iput p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfh:I

    goto/16 :goto_2

    :pswitch_1
    int-to-float v0, v0

    .line 137
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    add-float/2addr v0, v1

    int-to-float p1, p1

    .line 138
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    add-float/2addr p1, p2

    .line 139
    iget p2, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dff:F

    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    .line 140
    iget v1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfg:F

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 141
    iget v4, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dff:F

    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 142
    iget v5, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfg:F

    invoke-static {p1, v5}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 144
    iget v5, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dff:F

    const/4 v6, 0x0

    cmpl-float v5, v0, v5

    if-lez v5, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    .line 146
    :cond_0
    iget v5, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dff:F

    cmpg-float v0, v0, v5

    if-gez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    .line 149
    :goto_0
    iget v5, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->direction:I

    if-eq v0, v5, :cond_2

    iget v5, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->direction:I

    if-eq v5, v2, :cond_2

    const/4 v6, 0x1

    :cond_2
    iput-boolean v6, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfj:Z

    .line 150
    iput v0, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->direction:I

    .line 151
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, p2, v1, v4, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-direct {p0, v0}, Lcom/mimikko/schedule/view/WeekRepeatPicker;->e(Landroid/graphics/RectF;)V

    goto :goto_2

    .line 154
    :pswitch_2
    iget p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfh:I

    iput p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->status:I

    .line 155
    iget-object p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->listeners:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    .line 156
    iget-object p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->listeners:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/schedule/view/WeekRepeatPicker$a;

    .line 157
    iget v0, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->status:I

    invoke-interface {p2, v0}, Lcom/mimikko/schedule/view/WeekRepeatPicker$a;->onPicked(I)V

    goto :goto_1

    :pswitch_3
    int-to-float v0, v0

    .line 130
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    add-float/2addr v0, v1

    iput v0, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dff:F

    int-to-float p1, p1

    .line 131
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    add-float/2addr p1, p2

    iput p1, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfg:F

    .line 132
    iput-boolean v3, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->dfj:Z

    .line 133
    iput v2, p0, Lcom/mimikko/schedule/view/WeekRepeatPicker;->direction:I

    .line 134
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    invoke-direct {p0, p1}, Lcom/mimikko/schedule/view/WeekRepeatPicker;->e(Landroid/graphics/RectF;)V

    :cond_3
    :goto_2
    return v3

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

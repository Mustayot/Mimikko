.class public Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;
.super Landroid/widget/FrameLayout;
.source "StationLayoutView.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "StationLayoutView"


# instance fields
.field private dbA:Landroid/view/View;

.field private dbB:Landroid/view/View;

.field private dbC:Landroid/view/View;

.field private dbD:Landroid/view/View;

.field private dbE:Landroid/view/View;

.field private dbF:Landroid/view/View;

.field private dbG:I

.field private dbH:I

.field private dbx:F

.field private dby:F

.field private dbz:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 36
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 40
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const p1, 0x3f912245

    .line 46
    iput p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbx:F

    const p1, 0x3ea34bb2

    .line 47
    iput p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dby:F

    .line 48
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 p2, 0x41200000    # 10.0f

    invoke-static {p1, p2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbG:I

    .line 49
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 p2, 0x41000000    # 8.0f

    invoke-static {p1, p2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbH:I

    return-void
.end method


# virtual methods
.method protected onFinishInflate()V
    .locals 5

    .line 54
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    .line 55
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->widget_servant_photo:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbz:Landroid/view/View;

    .line 56
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->widget_station_board:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbA:Landroid/view/View;

    .line 57
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->bg_station_1:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbB:Landroid/view/View;

    .line 58
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->bg_station_2:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbC:Landroid/view/View;

    .line 59
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->iv_weather_voice_switch:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbD:Landroid/view/View;

    .line 60
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->iv_weather_servant_birthday_star:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbE:Landroid/view/View;

    .line 61
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->iv_weather_birthday_wishes:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbF:Landroid/view/View;

    .line 63
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbz:Landroid/view/View;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbB:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbB:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    iget-object v3, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbB:Landroid/view/View;

    .line 64
    invoke-virtual {v3}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    iget-object v4, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbB:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getPaddingBottom()I

    move-result v4

    .line 63
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 65
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbA:Landroid/view/View;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbC:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbC:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    iget-object v3, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbC:Landroid/view/View;

    .line 66
    invoke-virtual {v3}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    iget-object v4, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbC:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getPaddingBottom()I

    move-result v4

    .line 65
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 3

    .line 118
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->getPaddingLeft()I

    move-result p1

    .line 119
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->getHeight()I

    move-result p2

    iget-object p3, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbz:Landroid/view/View;

    invoke-virtual {p3}, Landroid/view/View;->getMeasuredHeight()I

    move-result p3

    sub-int/2addr p2, p3

    div-int/lit8 p2, p2, 0x2

    .line 120
    iget-object p3, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbz:Landroid/view/View;

    invoke-virtual {p3}, Landroid/view/View;->getMeasuredWidth()I

    move-result p3

    add-int/2addr p3, p1

    .line 121
    iget-object p4, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbz:Landroid/view/View;

    invoke-virtual {p4}, Landroid/view/View;->getMeasuredHeight()I

    move-result p4

    add-int/2addr p4, p2

    .line 122
    iget-object p5, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbz:Landroid/view/View;

    invoke-virtual {p5, p1, p2, p3, p4}, Landroid/view/View;->layout(IIII)V

    .line 123
    iget-object p5, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbA:Landroid/view/View;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbA:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    add-int/2addr v0, p3

    invoke-virtual {p5, p3, p2, v0, p4}, Landroid/view/View;->layout(IIII)V

    .line 126
    iget-object p5, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbB:Landroid/view/View;

    invoke-virtual {p5, p1, p2, p3, p4}, Landroid/view/View;->layout(IIII)V

    .line 127
    iget-object p5, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbC:Landroid/view/View;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbC:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    add-int/2addr v0, p3

    invoke-virtual {p5, p3, p2, v0, p4}, Landroid/view/View;->layout(IIII)V

    .line 129
    iget-object p3, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbD:Landroid/view/View;

    iget-object p5, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbD:Landroid/view/View;

    invoke-virtual {p5}, Landroid/view/View;->getMeasuredHeight()I

    move-result p5

    sub-int p5, p4, p5

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->getPaddingBottom()I

    move-result v0

    add-int/2addr p5, v0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbD:Landroid/view/View;

    .line 130
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    add-int/2addr v0, p1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->getPaddingBottom()I

    move-result v1

    add-int/2addr v1, p4

    .line 129
    invoke-virtual {p3, p1, p5, v0, v1}, Landroid/view/View;->layout(IIII)V

    .line 132
    iget-object p3, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbD:Landroid/view/View;

    invoke-virtual {p3}, Landroid/view/View;->getRight()I

    move-result p3

    iget p5, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbH:I

    add-int/2addr p3, p5

    .line 133
    iget-object p5, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbF:Landroid/view/View;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbF:Landroid/view/View;

    .line 134
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    sub-int v0, p4, v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->getPaddingBottom()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbF:Landroid/view/View;

    .line 135
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    add-int/2addr v1, p3

    .line 136
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->getPaddingBottom()I

    move-result v2

    add-int/2addr p4, v2

    .line 133
    invoke-virtual {p5, p3, v0, v1, p4}, Landroid/view/View;->layout(IIII)V

    .line 138
    iget-object p3, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbE:Landroid/view/View;

    iget-object p4, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbE:Landroid/view/View;

    .line 139
    invoke-virtual {p4}, Landroid/view/View;->getMeasuredWidth()I

    move-result p4

    add-int/2addr p4, p1

    iget-object p5, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbE:Landroid/view/View;

    .line 140
    invoke-virtual {p5}, Landroid/view/View;->getMeasuredHeight()I

    move-result p5

    add-int/2addr p5, p2

    .line 138
    invoke-virtual {p3, p1, p2, p4, p5}, Landroid/view/View;->layout(IIII)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 7

    .line 72
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 73
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    const-string v0, "StationLayoutView"

    .line 74
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " in onMeasure parentWidth : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " parentHeight:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->getPaddingLeft()I

    move-result v0

    sub-int v0, p1, v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    .line 77
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->getPaddingTop()I

    move-result v1

    sub-int v1, p2, v1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v2, v1

    .line 79
    iget v3, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbx:F

    mul-float v2, v2, v3

    float-to-int v2, v2

    int-to-float v3, v0

    .line 80
    iget v4, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dby:F

    mul-float v3, v3, v4

    float-to-int v3, v3

    if-le v2, v3, :cond_0

    int-to-float v1, v3

    .line 83
    iget v2, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbx:F

    div-float/2addr v1, v2

    float-to-int v1, v1

    move v2, v3

    :cond_0
    sub-int/2addr v0, v2

    const/high16 v3, 0x40000000    # 2.0f

    .line 88
    invoke-static {v2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 89
    invoke-static {v0, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 90
    invoke-static {v1, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    .line 92
    iget v6, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbG:I

    add-int/2addr v2, v6

    invoke-static {v2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 93
    iget v6, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbG:I

    add-int/2addr v1, v6

    invoke-static {v1, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 95
    iget-object v6, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbz:Landroid/view/View;

    invoke-virtual {v6, v4, v5}, Landroid/view/View;->measure(II)V

    .line 96
    iget-object v6, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbA:Landroid/view/View;

    invoke-virtual {v6, v0, v5}, Landroid/view/View;->measure(II)V

    .line 98
    iget-object v6, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbB:Landroid/view/View;

    invoke-virtual {v6, v4, v5}, Landroid/view/View;->measure(II)V

    .line 99
    iget-object v4, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbC:Landroid/view/View;

    invoke-virtual {v4, v0, v5}, Landroid/view/View;->measure(II)V

    .line 101
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbE:Landroid/view/View;

    invoke-virtual {v0, v2, v1}, Landroid/view/View;->measure(II)V

    .line 103
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbD:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 104
    iget-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbD:Landroid/view/View;

    iget v2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-static {v2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 105
    invoke-static {v0, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 104
    invoke-virtual {v1, v2, v0}, Landroid/view/View;->measure(II)V

    .line 107
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbF:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 108
    iget-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->dbF:Landroid/view/View;

    iget v2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-static {v2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 109
    invoke-static {v0, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 108
    invoke-virtual {v1, v2, v0}, Landroid/view/View;->measure(II)V

    .line 111
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/weather_widget_feature/widget/StationLayoutView;->setMeasuredDimension(II)V

    return-void
.end method

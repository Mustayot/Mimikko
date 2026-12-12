.class public Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;
.super Lcom/chad/library/adapter/base/BaseQuickAdapter;
.source "ScheduleTabLayoutAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chad/library/adapter/base/BaseQuickAdapter<",
        "Landroid/util/SparseArray<",
        "Ljava/util/Calendar;",
        ">;",
        "Lcom/chad/library/adapter/base/BaseViewHolder;",
        ">;",
        "Landroid/view/View$OnClickListener;"
    }
.end annotation


# instance fields
.field private ddn:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private ddo:Landroid/widget/LinearLayout;

.field private ddp:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            ">;"
        }
    .end annotation
.end field

.field private ddq:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/util/Calendar;",
            ">;"
        }
    .end annotation
.end field

.field private ddr:Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter$a;

.field private mContext:Landroid/content/Context;

.field private themeColor:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Landroid/util/SparseArray<",
            "Ljava/util/Calendar;",
            ">;>;",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            ">;)V"
        }
    .end annotation

    .line 41
    sget v0, Lcom/mimikko/schedule/c$l;->item_schedule_custon_tab:I

    invoke-direct {p0, v0, p2}, Lcom/chad/library/adapter/base/BaseQuickAdapter;-><init>(ILjava/util/List;)V

    const-string v1, "\u65e5"

    const-string v2, "\u4e00"

    const-string v3, "\u4e8c"

    const-string v4, "\u4e09"

    const-string v5, "\u56db"

    const-string v6, "\u4e94"

    const-string v7, "\u516d"

    .line 33
    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->ddn:Ljava/util/List;

    .line 37
    new-instance p2, Landroid/util/SparseArray;

    invoke-direct {p2}, Landroid/util/SparseArray;-><init>()V

    iput-object p2, p0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->ddq:Landroid/util/SparseArray;

    .line 42
    iput-object p1, p0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->mContext:Landroid/content/Context;

    .line 43
    iput-object p3, p0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->ddp:Ljava/util/List;

    .line 44
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->getSkinThemeColor()I

    move-result p1

    iput p1, p0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->themeColor:I

    return-void
.end method

.method private oz(I)V
    .locals 8

    .line 75
    iget-object v0, p0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->ddo:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 79
    :goto_0
    iget-object v2, p0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->ddo:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 80
    iget-object v2, p0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->ddo:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 81
    sget v3, Lcom/mimikko/schedule/c$i;->schedule_tab_item_has_schedule:I

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 82
    sget v4, Lcom/mimikko/schedule/c$i;->schedule_tab_item_bg:I

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    if-eq v1, p1, :cond_1

    .line 85
    sget v5, Lcom/mimikko/schedule/c$i;->schedule_tab_item_day:I

    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 86
    iget-object v6, p0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->mContext:Landroid/content/Context;

    sget v7, Lcom/mimikko/schedule/c$f;->white:I

    invoke-static {v6, v7}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 87
    iget-object v5, p0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->mContext:Landroid/content/Context;

    sget v6, Lcom/mimikko/schedule/c$f;->white:I

    invoke-static {v5, v6}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v5

    invoke-static {v3, v5}, Ldef/bhs;->x(Landroid/view/View;I)V

    .line 88
    iget-object v3, p0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->mContext:Landroid/content/Context;

    sget v5, Lcom/mimikko/schedule/c$f;->transparent:I

    invoke-static {v3, v5}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-static {v4, v3}, Ldef/bhs;->a(Landroid/view/View;Landroid/content/res/ColorStateList;)V

    goto :goto_1

    .line 90
    :cond_1
    sget v5, Lcom/mimikko/schedule/c$i;->schedule_tab_item_day:I

    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    iget v6, p0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->themeColor:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 91
    iget v5, p0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->themeColor:I

    invoke-static {v3, v5}, Ldef/bhs;->x(Landroid/view/View;I)V

    .line 92
    iget-object v3, p0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->mContext:Landroid/content/Context;

    sget v5, Lcom/mimikko/schedule/c$f;->white:I

    invoke-static {v3, v5}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-static {v4, v3}, Ldef/bhs;->a(Landroid/view/View;Landroid/content/res/ColorStateList;)V

    .line 95
    :goto_1
    iget-object v3, p0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->ddq:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Calendar;

    iget-object v4, p0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->ddp:Ljava/util/List;

    invoke-static {v3, v4}, Ldef/bkr;->a(Ljava/util/Calendar;Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_2

    .line 96
    sget v3, Lcom/mimikko/schedule/c$i;->schedule_tab_item_has_schedule:I

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 97
    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    .line 99
    :cond_2
    sget v3, Lcom/mimikko/schedule/c$i;->schedule_tab_item_has_schedule:I

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/16 v3, 0x8

    .line 100
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_3
    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Landroid/util/SparseArray;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chad/library/adapter/base/BaseViewHolder;",
            "Landroid/util/SparseArray<",
            "Ljava/util/Calendar;",
            ">;)V"
        }
    .end annotation

    .line 53
    iput-object p2, p0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->ddq:Landroid/util/SparseArray;

    .line 54
    sget v0, Lcom/mimikko/schedule/c$i;->item_custom_tab:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->ddo:Landroid/widget/LinearLayout;

    .line 55
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->avd()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 56
    iget-object p1, p0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->ddo:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->mContext:Landroid/content/Context;

    sget v1, Lcom/mimikko/schedule/c$f;->toolbarBackgroundCustom:I

    invoke-static {v0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    :cond_0
    const/4 p1, 0x0

    const/4 v0, -0x1

    const/4 v1, -0x1

    .line 61
    :goto_0
    iget-object v2, p0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->ddo:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge p1, v2, :cond_3

    .line 62
    iget-object v2, p0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->ddo:Landroid/widget/LinearLayout;

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 63
    invoke-virtual {v2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 64
    sget v3, Lcom/mimikko/schedule/c$i;->schedule_tab_item_week:I

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->ddn:Ljava/util/List;

    invoke-interface {v4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 65
    sget v3, Lcom/mimikko/schedule/c$i;->schedule_tab_item_day:I

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 66
    invoke-virtual {p2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Calendar;

    const/4 v4, 0x5

    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-static {v3}, Ldef/bkr;->oB(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-ne v1, v0, :cond_2

    .line 68
    invoke-virtual {p2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Calendar;

    sget-object v2, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcf:Ljava/util/Calendar;

    invoke-static {v1, v2}, Ldef/bkr;->f(Ljava/util/Calendar;Ljava/util/Calendar;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, p1

    goto :goto_1

    :cond_1
    const/4 v1, -0x1

    :cond_2
    :goto_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 71
    :cond_3
    invoke-direct {p0, v1}, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->oz(I)V

    return-void
.end method

.method public a(Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter$a;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->ddr:Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter$a;

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 30
    check-cast p2, Landroid/util/SparseArray;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Landroid/util/SparseArray;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 108
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/mimikko/schedule/c$i;->tab_one:I

    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 110
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/mimikko/schedule/c$i;->tab_two:I

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    .line 112
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/mimikko/schedule/c$i;->tab_three:I

    if-ne v0, v1, :cond_2

    const/4 v0, 0x2

    goto :goto_0

    .line 114
    :cond_2
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/mimikko/schedule/c$i;->tab_four:I

    if-ne v0, v1, :cond_3

    const/4 v0, 0x3

    goto :goto_0

    .line 116
    :cond_3
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/mimikko/schedule/c$i;->tab_five:I

    if-ne v0, v1, :cond_4

    const/4 v0, 0x4

    goto :goto_0

    .line 118
    :cond_4
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/mimikko/schedule/c$i;->tab_six:I

    if-ne v0, v1, :cond_5

    const/4 v0, 0x5

    goto :goto_0

    .line 120
    :cond_5
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/mimikko/schedule/c$i;->tab_seven:I

    if-ne v0, v1, :cond_6

    const/4 v0, 0x6

    goto :goto_0

    :cond_6
    const/4 v0, -0x1

    :goto_0
    if-eq v0, v3, :cond_7

    .line 125
    check-cast p1, Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    const-wide/16 v2, 0x190

    invoke-static {v1, v2, v3}, Ldef/bko;->b(Landroid/view/View;J)V

    .line 126
    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v4}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v2, v3}, Ldef/bko;->b(Landroid/view/View;J)V

    .line 127
    invoke-direct {p0, v0}, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->oz(I)V

    .line 128
    iget-object p1, p0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->ddr:Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter$a;

    iget-object v1, p0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->ddq:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Calendar;

    invoke-interface {p1, v0}, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter$a;->h(Ljava/util/Calendar;)V

    :cond_7
    return-void
.end method

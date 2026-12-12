.class public Lcom/mimikko/schedule/adapters/ScheduleListAdapter;
.super Lcom/mimikko/schedule/adapters/base/BaseSwipeRecyclerAdapter;
.source "ScheduleListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/schedule/adapters/ScheduleListAdapter$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/schedule/adapters/base/BaseSwipeRecyclerAdapter<",
        "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
        ">;"
    }
.end annotation


# instance fields
.field private cvG:I

.field private ddg:Ldef/bra;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bra<",
            "Lio/requery/v;",
            ">;"
        }
    .end annotation
.end field

.field private ddh:Lcom/mimikko/schedule/adapters/ScheduleListAdapter$a;

.field private ddi:Ljava/text/DateFormat;

.field private ddj:Z

.field private ddk:Ljava/util/Calendar;

.field private ddl:Landroid/app/Dialog;

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 52
    sget v0, Lcom/mimikko/schedule/c$l;->item_list_schedule:I

    invoke-direct {p0, v0}, Lcom/mimikko/schedule/adapters/base/BaseSwipeRecyclerAdapter;-><init>(I)V

    .line 46
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object v0, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->ddi:Ljava/text/DateFormat;

    .line 53
    iput-object p1, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->mContext:Landroid/content/Context;

    .line 54
    invoke-static {p1}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getScheduleDataStore(Landroid/content/Context;)Ldef/bra;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->ddg:Ldef/bra;

    .line 55
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->getSkinThemeColor()I

    move-result p1

    iput p1, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->cvG:I

    return-void
.end method

.method private a(Lcom/chad/library/adapter/base/BaseViewHolder;J)V
    .locals 1

    .line 193
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 194
    invoke-virtual {v0, p2, p3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 195
    invoke-direct {p0, p1, v0}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/util/Calendar;)V

    return-void
.end method

.method private a(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/util/Calendar;)V
    .locals 5

    .line 199
    invoke-virtual {p2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    .line 201
    iget-boolean v0, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->ddj:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 202
    sget v0, Lcom/mimikko/schedule/c$i;->swipe:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/daimajia/swipe/SwipeLayout;

    invoke-virtual {v0, v1}, Lcom/daimajia/swipe/SwipeLayout;->setSwipeEnabled(Z)V

    .line 203
    iget-object v0, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->ddk:Ljava/util/Calendar;

    invoke-static {v0, p2}, Ldef/bgs;->a(Ljava/util/Calendar;Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object p2

    .line 204
    sget v0, Lcom/mimikko/schedule/c$i;->switchButton:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 205
    sget v0, Lcom/mimikko/schedule/c$i;->list_schedule_distance:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 207
    :cond_0
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 208
    invoke-virtual {p2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {v0, p2}, Ldef/bgs;->a(Ljava/lang/Long;Ljava/lang/Long;)Ljava/lang/String;

    move-result-object p2

    .line 209
    sget v0, Lcom/mimikko/schedule/c$i;->switchButton:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 210
    sget v0, Lcom/mimikko/schedule/c$i;->list_schedule_distance:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 213
    :goto_0
    sget v0, Lcom/mimikko/schedule/c$i;->list_schedule_distance:I

    invoke-virtual {p1, v0, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    :cond_1
    return-void
.end method

.method private synthetic a(Lcom/daimajia/swipe/SwipeLayout;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Landroid/view/View;)V
    .locals 1

    .line 112
    iget-boolean p3, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->ddj:Z

    if-eqz p3, :cond_0

    return-void

    .line 115
    :cond_0
    invoke-virtual {p1}, Lcom/daimajia/swipe/SwipeLayout;->getOpenStatus()Lcom/daimajia/swipe/SwipeLayout$Status;

    move-result-object p3

    sget-object v0, Lcom/daimajia/swipe/SwipeLayout$Status;->Close:Lcom/daimajia/swipe/SwipeLayout$Status;

    if-eq p3, v0, :cond_1

    .line 116
    invoke-virtual {p1}, Lcom/daimajia/swipe/SwipeLayout;->close()V

    return-void

    .line 119
    :cond_1
    invoke-virtual {p0}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->Gc()V

    .line 120
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string p3, "/schedule/edit"

    invoke-virtual {p1, p3}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const-string p3, "schedule"

    .line 121
    invoke-virtual {p1, p3, p2}, Ldef/att;->c(Ljava/lang/String;Landroid/os/Parcelable;)Ldef/att;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->mContext:Landroid/content/Context;

    .line 122
    invoke-virtual {p1, p2}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic a(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/chad/library/adapter/base/BaseViewHolder;Landroid/view/View;)V
    .locals 1

    .line 126
    iget-object p3, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->ddg:Ldef/bra;

    invoke-static {p3, v0, p1}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->removeAlarmBySchedule(Landroid/content/Context;Ldef/bra;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 129
    invoke-virtual {p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getAdapterPosition()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->remove(I)V

    .line 130
    iget-object p1, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->ddh:Lcom/mimikko/schedule/adapters/ScheduleListAdapter$a;

    invoke-interface {p1}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter$a;->awG()V

    .line 131
    iget-object p1, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->aPB:Ldef/wy;

    sget p3, Lcom/mimikko/schedule/c$i;->swipe:I

    invoke-virtual {p2, p3}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/daimajia/swipe/SwipeLayout;

    invoke-virtual {p1, p2}, Ldef/wy;->o(Lcom/daimajia/swipe/SwipeLayout;)V

    .line 132
    iget-object p1, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->aPB:Ldef/wy;

    invoke-virtual {p1}, Ldef/wy;->Gc()V

    :cond_0
    return-void
.end method

.method private synthetic a(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;ZLandroid/content/DialogInterface;I)V
    .locals 0

    packed-switch p6, :pswitch_data_0

    goto :goto_0

    .line 161
    :pswitch_0
    invoke-direct {p0, p2, p1}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->c(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)V

    xor-int/lit8 p1, p4, 0x1

    .line 162
    invoke-virtual {p3, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->setChecked(Z)V

    goto :goto_0

    .line 157
    :pswitch_1
    iget-object p3, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->mContext:Landroid/content/Context;

    iget-object p4, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->ddg:Ldef/bra;

    invoke-static {p3, p4, p1}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->setupAlarmByScheduleSkip(Landroid/content/Context;Ldef/bra;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Ljava/util/Calendar;

    move-result-object p1

    .line 158
    invoke-direct {p0, p2, p1}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/util/Calendar;)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private synthetic a(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/chad/library/adapter/base/BaseViewHolder;Landroid/view/View;)V
    .locals 8

    .line 140
    sget-object p4, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " switchButton checked state = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->isChecked()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p4, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->isChecked()Z

    move-result v6

    const/4 p4, 0x1

    if-nez v6, :cond_0

    .line 143
    iget-object v0, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->ddg:Ldef/bra;

    .line 144
    invoke-static {v0, v1, p2, p4}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->setupAlarmByScheduleAndReturnCalendar(Landroid/content/Context;Ldef/bra;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Z)Ljava/util/Calendar;

    move-result-object p2

    .line 145
    invoke-direct {p0, p3, p2}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/util/Calendar;)V

    xor-int/lit8 p2, v6, 0x1

    .line 146
    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->setChecked(Z)V

    goto :goto_0

    .line 147
    :cond_0
    invoke-static {p2}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->isRepeat(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 148
    sget v0, Lcom/mimikko/schedule/c$i;->list_schedule_distance:I

    invoke-virtual {p3, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p3

    const/16 v0, 0x8

    invoke-virtual {p3, v0}, Landroid/view/View;->setVisibility(I)V

    .line 149
    iget-object p3, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->ddg:Ldef/bra;

    invoke-static {p3, v0, p2}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->disableAlarmBySchedule(Landroid/content/Context;Ldef/bra;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Z

    xor-int/lit8 p2, v6, 0x1

    .line 150
    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->setChecked(Z)V

    goto :goto_0

    .line 152
    :cond_1
    new-instance p4, Ldef/bfz$a;

    iget-object v0, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->mContext:Landroid/content/Context;

    invoke-direct {p4, v0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 153
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->getLabelResId()I

    move-result v0

    invoke-virtual {p4, v0}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object p4

    const-string v0, "\u5173\u95ed\u4e00\u6b21"

    const-string v1, "\u7981\u7528\u8fd9\u4e2a\u4efb\u52a1"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 154
    invoke-static {v0}, Ldef/ib;->b([Ljava/lang/Object;)Ldef/ib;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ib;->ve()Ljava/util/List;

    move-result-object v0

    new-instance v7, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$LzySSvClenyr6QRia6DhuQqG09w;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p2

    move-object v4, p3

    move-object v5, p1

    invoke-direct/range {v1 .. v6}, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$LzySSvClenyr6QRia6DhuQqG09w;-><init>(Lcom/mimikko/schedule/adapters/ScheduleListAdapter;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;Z)V

    invoke-virtual {p4, v0, v7}, Ldef/bfz$a;->a(Ljava/util/List;Landroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    sget p2, Lcom/mimikko/schedule/c$m;->cancel:I

    const/4 p3, 0x0

    .line 168
    invoke-virtual {p1, p2, p3}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    new-instance p2, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$8J6emuZAa2q3iwzntPHhbdQ2Pv4;

    invoke-direct {p2, p0}, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$8J6emuZAa2q3iwzntPHhbdQ2Pv4;-><init>(Lcom/mimikko/schedule/adapters/ScheduleListAdapter;)V

    .line 169
    invoke-virtual {p1, p2}, Ldef/bfz$a;->a(Landroid/content/DialogInterface$OnDismissListener;)Ldef/bfz$a;

    move-result-object p1

    .line 170
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->ddl:Landroid/app/Dialog;

    :goto_0
    return-void
.end method

.method private b(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)V
    .locals 4

    .line 109
    sget v0, Lcom/mimikko/schedule/c$i;->swipe:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/daimajia/swipe/SwipeLayout;

    .line 111
    sget v1, Lcom/mimikko/schedule/c$i;->schedule_item_container:I

    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$s6rRjh_NGTeAZ_0rn0rAFTKuEr0;

    invoke-direct {v2, p0, v0, p2}, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$s6rRjh_NGTeAZ_0rn0rAFTKuEr0;-><init>(Lcom/mimikko/schedule/adapters/ScheduleListAdapter;Lcom/daimajia/swipe/SwipeLayout;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 125
    sget v1, Lcom/mimikko/schedule/c$i;->delete:I

    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$MSiH8QGX-GIQjdbfH1dytUhe44c;

    invoke-direct {v2, p0, p2, p1}, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$MSiH8QGX-GIQjdbfH1dytUhe44c;-><init>(Lcom/mimikko/schedule/adapters/ScheduleListAdapter;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/chad/library/adapter/base/BaseViewHolder;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 136
    sget v1, Lcom/mimikko/schedule/c$i;->fl_switch_wrap:I

    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v1

    .line 137
    sget v2, Lcom/mimikko/schedule/c$i;->switchButton:I

    invoke-virtual {p1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    .line 139
    new-instance v3, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$CXM2gQ2IjSSkfchVoQgix6PXAos;

    invoke-direct {v3, p0, v2, p2, p1}, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$CXM2gQ2IjSSkfchVoQgix6PXAos;-><init>(Lcom/mimikko/schedule/adapters/ScheduleListAdapter;Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/chad/library/adapter/base/BaseViewHolder;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 174
    new-instance p2, Lcom/mimikko/schedule/adapters/ScheduleListAdapter$1;

    invoke-direct {p2, p0, p1}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter$1;-><init>(Lcom/mimikko/schedule/adapters/ScheduleListAdapter;Lcom/chad/library/adapter/base/BaseViewHolder;)V

    invoke-virtual {v0, p2}, Lcom/daimajia/swipe/SwipeLayout;->a(Lcom/daimajia/swipe/SwipeLayout$f;)V

    return-void
.end method

.method private bC(J)Ljava/lang/String;
    .locals 1

    .line 72
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p1, p2}, Ljava/util/Date;-><init>(J)V

    .line 73
    iget-object p1, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->ddi:Ljava/text/DateFormat;

    invoke-virtual {p1, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private c(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)V
    .locals 1

    .line 184
    sget v0, Lcom/mimikko/schedule/c$i;->list_schedule_distance:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 185
    iget-object p1, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->ddg:Ldef/bra;

    invoke-static {p1, v0, p2}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->disableAlarmBySchedule(Landroid/content/Context;Ldef/bra;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Z

    .line 186
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getId()Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->intValue()I

    move-result p1

    invoke-static {p1}, Ldef/bkp;->oA(I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 187
    sget-object p1, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->TAG:Ljava/lang/String;

    const-string v0, "okAction clearDelayNotification "

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    iget-object p1, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getId()Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Long;->intValue()I

    move-result p2

    invoke-static {p1, p2}, Ldef/bkp;->Q(Landroid/content/Context;I)V

    :cond_0
    return-void
.end method

.method private cp(Landroid/view/View;)V
    .locals 2

    .line 229
    instance-of v0, p1, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    if-eqz v0, :cond_0

    .line 230
    check-cast p1, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    iget v0, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->cvG:I

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Ldef/bhs;->a(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;IZ)V

    :cond_0
    return-void
.end method

.method private synthetic e(Landroid/content/DialogInterface;)V
    .locals 0

    const/4 p1, 0x0

    .line 169
    iput-object p1, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->ddl:Landroid/app/Dialog;

    return-void
.end method

.method public static synthetic lambda$8J6emuZAa2q3iwzntPHhbdQ2Pv4(Lcom/mimikko/schedule/adapters/ScheduleListAdapter;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->e(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic lambda$CXM2gQ2IjSSkfchVoQgix6PXAos(Lcom/mimikko/schedule/adapters/ScheduleListAdapter;Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/chad/library/adapter/base/BaseViewHolder;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->a(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/chad/library/adapter/base/BaseViewHolder;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$LzySSvClenyr6QRia6DhuQqG09w(Lcom/mimikko/schedule/adapters/ScheduleListAdapter;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;ZLandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->a(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;ZLandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$MSiH8QGX-GIQjdbfH1dytUhe44c(Lcom/mimikko/schedule/adapters/ScheduleListAdapter;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/chad/library/adapter/base/BaseViewHolder;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->a(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/chad/library/adapter/base/BaseViewHolder;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$s6rRjh_NGTeAZ_0rn0rAFTKuEr0(Lcom/mimikko/schedule/adapters/ScheduleListAdapter;Lcom/daimajia/swipe/SwipeLayout;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->a(Lcom/daimajia/swipe/SwipeLayout;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)V
    .locals 5

    .line 79
    iget-object v0, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->aPB:Ldef/wy;

    sget v1, Lcom/mimikko/schedule/c$i;->schedule:I

    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseViewHolder;->getAdapterPosition()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ldef/wy;->h(Landroid/view/View;I)V

    .line 81
    sget v0, Lcom/mimikko/schedule/c$i;->item_schedule_time:I

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getTimeLong()J

    move-result-wide v1

    invoke-direct {p0, v1, v2}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->bC(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    sget v1, Lcom/mimikko/schedule/c$i;->item_schedule_label:I

    .line 82
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->getLabelResId()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    sget v1, Lcom/mimikko/schedule/c$i;->item_schedule_repeat_des:I

    .line 83
    invoke-static {p2}, Ldef/bkr;->b(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    sget v1, Lcom/mimikko/schedule/c$i;->imageView:I

    .line 84
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->getIconResId()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setImageResource(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 86
    sget v0, Lcom/mimikko/schedule/c$i;->switchButton:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    .line 87
    sget v1, Lcom/mimikko/schedule/c$i;->list_schedule_distance:I

    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 88
    sget v2, Lcom/mimikko/schedule/c$i;->swipe:I

    invoke-virtual {p1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/daimajia/swipe/SwipeLayout;

    .line 89
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->isEnabled()Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->setChecked(Z)V

    .line 91
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v3

    invoke-virtual {v3}, Ldef/bja;->avd()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 92
    sget v3, Lcom/mimikko/schedule/c$i;->swipe:I

    invoke-virtual {p1, v3}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v3

    iget v4, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->cvG:I

    invoke-static {v3, v4}, Ldef/bhs;->x(Landroid/view/View;I)V

    .line 95
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->b(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)V

    .line 96
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getTimeLong()J

    move-result-wide v3

    invoke-direct {p0, p1, v3, v4}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;J)V

    .line 99
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 101
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->avd()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 102
    iget p1, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->cvG:I

    invoke-static {v2, p1}, Ldef/bhs;->x(Landroid/view/View;I)V

    .line 104
    :cond_2
    invoke-direct {p0, v0}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->cp(Landroid/view/View;)V

    return-void
.end method

.method public a(Lcom/mimikko/schedule/adapters/ScheduleListAdapter$a;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->ddh:Lcom/mimikko/schedule/adapters/ScheduleListAdapter$a;

    return-void
.end method

.method public axe()V
    .locals 1

    .line 218
    iget-object v0, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->ddl:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->ddl:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 219
    iget-object v0, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->ddl:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 40
    check-cast p2, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)V

    return-void
.end method

.method public ew(I)I
    .locals 0

    .line 225
    sget p1, Lcom/mimikko/schedule/c$i;->swipe:I

    return p1
.end method

.method public fb(Z)V
    .locals 0

    .line 67
    iput-boolean p1, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->ddj:Z

    return-void
.end method

.method public i(Ljava/util/Calendar;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->ddk:Ljava/util/Calendar;

    return-void
.end method

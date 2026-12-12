.class Lcom/mimikko/schedule/activity/ScheduleActivity$3;
.super Ljava/lang/Object;
.source "ScheduleActivity.java"

# interfaces
.implements Landroid/support/v4/view/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/schedule/activity/ScheduleActivity;->acf()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dcv:Lcom/mimikko/schedule/activity/ScheduleActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/schedule/activity/ScheduleActivity;)V
    .locals 0

    .line 274
    iput-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity$3;->dcv:Lcom/mimikko/schedule/activity/ScheduleActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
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

    .line 282
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity$3;->dcv:Lcom/mimikko/schedule/activity/ScheduleActivity;

    invoke-static {v0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->c(Lcom/mimikko/schedule/activity/ScheduleActivity;)I

    move-result v0

    if-eq v0, p1, :cond_0

    .line 283
    sget-object v0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcf:Ljava/util/Calendar;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    .line 284
    sget-object v2, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcf:Ljava/util/Calendar;

    iget-object v3, p0, Lcom/mimikko/schedule/activity/ScheduleActivity$3;->dcv:Lcom/mimikko/schedule/activity/ScheduleActivity;

    invoke-static {v3}, Lcom/mimikko/schedule/activity/ScheduleActivity;->c(Lcom/mimikko/schedule/activity/ScheduleActivity;)I

    move-result v3

    sub-int/2addr v3, p1

    sub-int/2addr v0, v3

    invoke-virtual {v2, v1, v0}, Ljava/util/Calendar;->set(II)V

    .line 285
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity$3;->dcv:Lcom/mimikko/schedule/activity/ScheduleActivity;

    invoke-virtual {v0, p1}, Lcom/mimikko/schedule/activity/ScheduleActivity;->ot(I)V

    :cond_0
    return-void
.end method

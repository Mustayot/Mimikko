.class Lcom/mimikko/schedule/activity/ScheduleActivity$4;
.super Landroid/support/v7/widget/RecyclerView$OnScrollListener;
.source "ScheduleActivity.java"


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

    .line 297
    iput-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity$4;->dcv:Lcom/mimikko/schedule/activity/ScheduleActivity;

    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollStateChanged(Landroid/support/v7/widget/RecyclerView;I)V
    .locals 0

    if-nez p2, :cond_0

    .line 302
    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView;->getLayoutManager()Landroid/support/v7/widget/RecyclerView$LayoutManager;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-virtual {p1}, Landroid/support/v7/widget/LinearLayoutManager;->findFirstCompletelyVisibleItemPosition()I

    move-result p1

    if-ltz p1, :cond_0

    .line 304
    iget-object p2, p0, Lcom/mimikko/schedule/activity/ScheduleActivity$4;->dcv:Lcom/mimikko/schedule/activity/ScheduleActivity;

    invoke-static {p2, p1}, Lcom/mimikko/schedule/activity/ScheduleActivity;->a(Lcom/mimikko/schedule/activity/ScheduleActivity;I)I

    .line 305
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity$4;->dcv:Lcom/mimikko/schedule/activity/ScheduleActivity;

    invoke-static {p1}, Lcom/mimikko/schedule/activity/ScheduleActivity;->d(Lcom/mimikko/schedule/activity/ScheduleActivity;)Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

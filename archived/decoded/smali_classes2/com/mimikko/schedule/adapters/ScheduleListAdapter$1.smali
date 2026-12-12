.class Lcom/mimikko/schedule/adapters/ScheduleListAdapter$1;
.super Lcom/daimajia/swipe/c;
.source "ScheduleListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->b(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ddm:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

.field final synthetic val$helper:Lcom/chad/library/adapter/base/BaseViewHolder;


# direct methods
.method constructor <init>(Lcom/mimikko/schedule/adapters/ScheduleListAdapter;Lcom/chad/library/adapter/base/BaseViewHolder;)V
    .locals 0

    .line 174
    iput-object p1, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter$1;->ddm:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    iput-object p2, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter$1;->val$helper:Lcom/chad/library/adapter/base/BaseViewHolder;

    invoke-direct {p0}, Lcom/daimajia/swipe/c;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Lcom/daimajia/swipe/SwipeLayout;)V
    .locals 2

    .line 177
    iget-object p1, p0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter$1;->val$helper:Lcom/chad/library/adapter/base/BaseViewHolder;

    sget v0, Lcom/mimikko/schedule/c$i;->swipe_delete:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    const-wide/16 v0, 0x3e8

    invoke-static {p1, v0, v1}, Ldef/bko;->a(Landroid/view/View;J)V

    return-void
.end method

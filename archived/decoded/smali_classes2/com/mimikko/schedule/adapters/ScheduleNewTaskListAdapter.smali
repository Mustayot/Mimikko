.class public Lcom/mimikko/schedule/adapters/ScheduleNewTaskListAdapter;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.source "ScheduleNewTaskListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
        "Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 1
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;",
            ">;)V"
        }
    .end annotation

    .line 19
    sget v0, Lcom/mimikko/schedule/c$l;->item_schedule_new_task:I

    invoke-direct {p0, v0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(ILjava/util/List;)V

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;)V
    .locals 2

    .line 24
    sget v0, Lcom/mimikko/schedule/c$i;->new_task_image:I

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->getIconResId()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setImageResource(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p1

    sget v0, Lcom/mimikko/schedule/c$i;->new_task_description:I

    .line 25
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->getLabelResId()I

    move-result p2

    invoke-virtual {p1, v0, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 16
    check-cast p2, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/schedule/adapters/ScheduleNewTaskListAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;)V

    return-void
.end method

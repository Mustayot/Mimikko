.class public final synthetic Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$MSiH8QGX-GIQjdbfH1dytUhe44c;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

.field private final synthetic f$1:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

.field private final synthetic f$2:Lcom/chad/library/adapter/base/BaseViewHolder;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/schedule/adapters/ScheduleListAdapter;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/chad/library/adapter/base/BaseViewHolder;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$MSiH8QGX-GIQjdbfH1dytUhe44c;->f$0:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    iput-object p2, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$MSiH8QGX-GIQjdbfH1dytUhe44c;->f$1:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    iput-object p3, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$MSiH8QGX-GIQjdbfH1dytUhe44c;->f$2:Lcom/chad/library/adapter/base/BaseViewHolder;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$MSiH8QGX-GIQjdbfH1dytUhe44c;->f$0:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    iget-object v1, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$MSiH8QGX-GIQjdbfH1dytUhe44c;->f$1:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    iget-object v2, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$MSiH8QGX-GIQjdbfH1dytUhe44c;->f$2:Lcom/chad/library/adapter/base/BaseViewHolder;

    invoke-static {v0, v1, v2, p1}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->lambda$MSiH8QGX-GIQjdbfH1dytUhe44c(Lcom/mimikko/schedule/adapters/ScheduleListAdapter;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/chad/library/adapter/base/BaseViewHolder;Landroid/view/View;)V

    return-void
.end method

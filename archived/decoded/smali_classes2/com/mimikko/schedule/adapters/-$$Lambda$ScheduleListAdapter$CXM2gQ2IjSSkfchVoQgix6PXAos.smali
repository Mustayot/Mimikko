.class public final synthetic Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$CXM2gQ2IjSSkfchVoQgix6PXAos;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

.field private final synthetic f$1:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

.field private final synthetic f$2:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

.field private final synthetic f$3:Lcom/chad/library/adapter/base/BaseViewHolder;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/schedule/adapters/ScheduleListAdapter;Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/chad/library/adapter/base/BaseViewHolder;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$CXM2gQ2IjSSkfchVoQgix6PXAos;->f$0:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    iput-object p2, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$CXM2gQ2IjSSkfchVoQgix6PXAos;->f$1:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    iput-object p3, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$CXM2gQ2IjSSkfchVoQgix6PXAos;->f$2:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    iput-object p4, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$CXM2gQ2IjSSkfchVoQgix6PXAos;->f$3:Lcom/chad/library/adapter/base/BaseViewHolder;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    iget-object v0, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$CXM2gQ2IjSSkfchVoQgix6PXAos;->f$0:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    iget-object v1, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$CXM2gQ2IjSSkfchVoQgix6PXAos;->f$1:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    iget-object v2, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$CXM2gQ2IjSSkfchVoQgix6PXAos;->f$2:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    iget-object v3, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$CXM2gQ2IjSSkfchVoQgix6PXAos;->f$3:Lcom/chad/library/adapter/base/BaseViewHolder;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->lambda$CXM2gQ2IjSSkfchVoQgix6PXAos(Lcom/mimikko/schedule/adapters/ScheduleListAdapter;Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/chad/library/adapter/base/BaseViewHolder;Landroid/view/View;)V

    return-void
.end method

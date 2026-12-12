.class public final synthetic Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$LzySSvClenyr6QRia6DhuQqG09w;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

.field private final synthetic f$1:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

.field private final synthetic f$2:Lcom/chad/library/adapter/base/BaseViewHolder;

.field private final synthetic f$3:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

.field private final synthetic f$4:Z


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/schedule/adapters/ScheduleListAdapter;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$LzySSvClenyr6QRia6DhuQqG09w;->f$0:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    iput-object p2, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$LzySSvClenyr6QRia6DhuQqG09w;->f$1:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    iput-object p3, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$LzySSvClenyr6QRia6DhuQqG09w;->f$2:Lcom/chad/library/adapter/base/BaseViewHolder;

    iput-object p4, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$LzySSvClenyr6QRia6DhuQqG09w;->f$3:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    iput-boolean p5, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$LzySSvClenyr6QRia6DhuQqG09w;->f$4:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 7

    iget-object v0, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$LzySSvClenyr6QRia6DhuQqG09w;->f$0:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    iget-object v1, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$LzySSvClenyr6QRia6DhuQqG09w;->f$1:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    iget-object v2, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$LzySSvClenyr6QRia6DhuQqG09w;->f$2:Lcom/chad/library/adapter/base/BaseViewHolder;

    iget-object v3, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$LzySSvClenyr6QRia6DhuQqG09w;->f$3:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    iget-boolean v4, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$LzySSvClenyr6QRia6DhuQqG09w;->f$4:Z

    move-object v5, p1

    move v6, p2

    invoke-static/range {v0 .. v6}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->lambda$LzySSvClenyr6QRia6DhuQqG09w(Lcom/mimikko/schedule/adapters/ScheduleListAdapter;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;ZLandroid/content/DialogInterface;I)V

    return-void
.end method

.class public final synthetic Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$s6rRjh_NGTeAZ_0rn0rAFTKuEr0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

.field private final synthetic f$1:Lcom/daimajia/swipe/SwipeLayout;

.field private final synthetic f$2:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/schedule/adapters/ScheduleListAdapter;Lcom/daimajia/swipe/SwipeLayout;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$s6rRjh_NGTeAZ_0rn0rAFTKuEr0;->f$0:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    iput-object p2, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$s6rRjh_NGTeAZ_0rn0rAFTKuEr0;->f$1:Lcom/daimajia/swipe/SwipeLayout;

    iput-object p3, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$s6rRjh_NGTeAZ_0rn0rAFTKuEr0;->f$2:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$s6rRjh_NGTeAZ_0rn0rAFTKuEr0;->f$0:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    iget-object v1, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$s6rRjh_NGTeAZ_0rn0rAFTKuEr0;->f$1:Lcom/daimajia/swipe/SwipeLayout;

    iget-object v2, p0, Lcom/mimikko/schedule/adapters/-$$Lambda$ScheduleListAdapter$s6rRjh_NGTeAZ_0rn0rAFTKuEr0;->f$2:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-static {v0, v1, v2, p1}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->lambda$s6rRjh_NGTeAZ_0rn0rAFTKuEr0(Lcom/mimikko/schedule/adapters/ScheduleListAdapter;Lcom/daimajia/swipe/SwipeLayout;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Landroid/view/View;)V

    return-void
.end method

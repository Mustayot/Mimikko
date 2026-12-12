.class public final synthetic Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$1ExJ33KINexZ93aWHGdUay28sUs;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Predicate;


# instance fields
.field private final synthetic f$0:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$1ExJ33KINexZ93aWHGdUay28sUs;->f$0:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$1ExJ33KINexZ93aWHGdUay28sUs;->f$0:Landroid/content/Context;

    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->lambda$1ExJ33KINexZ93aWHGdUay28sUs(Landroid/content/Context;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Z

    move-result p1

    return p1
.end method

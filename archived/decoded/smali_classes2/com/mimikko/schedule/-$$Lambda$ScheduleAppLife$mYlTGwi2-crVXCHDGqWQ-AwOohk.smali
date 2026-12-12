.class public final synthetic Lcom/mimikko/schedule/-$$Lambda$ScheduleAppLife$mYlTGwi2-crVXCHDGqWQ-AwOohk;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field private final synthetic f$0:Landroid/content/Context;

.field private final synthetic f$1:Ldef/bra;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ldef/bra;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/schedule/-$$Lambda$ScheduleAppLife$mYlTGwi2-crVXCHDGqWQ-AwOohk;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/mimikko/schedule/-$$Lambda$ScheduleAppLife$mYlTGwi2-crVXCHDGqWQ-AwOohk;->f$1:Ldef/bra;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lcom/mimikko/schedule/-$$Lambda$ScheduleAppLife$mYlTGwi2-crVXCHDGqWQ-AwOohk;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/mimikko/schedule/-$$Lambda$ScheduleAppLife$mYlTGwi2-crVXCHDGqWQ-AwOohk;->f$1:Ldef/bra;

    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-static {v0, v1, p1}, Lcom/mimikko/schedule/ScheduleAppLife;->lambda$mYlTGwi2-crVXCHDGqWQ-AwOohk(Landroid/content/Context;Ldef/bra;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)V

    return-void
.end method

.class public final synthetic Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$dEcD7KY5Tq4vbe7iTQrKqBziGMg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$dEcD7KY5Tq4vbe7iTQrKqBziGMg;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$dEcD7KY5Tq4vbe7iTQrKqBziGMg;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$dEcD7KY5Tq4vbe7iTQrKqBziGMg;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$dEcD7KY5Tq4vbe7iTQrKqBziGMg;->INSTANCE:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$dEcD7KY5Tq4vbe7iTQrKqBziGMg;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getTypeExtra()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

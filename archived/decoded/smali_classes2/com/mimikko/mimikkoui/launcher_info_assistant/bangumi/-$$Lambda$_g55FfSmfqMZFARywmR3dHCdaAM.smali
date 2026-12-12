.class public final synthetic Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$_g55FfSmfqMZFARywmR3dHCdaAM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Predicate;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$_g55FfSmfqMZFARywmR3dHCdaAM;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$_g55FfSmfqMZFARywmR3dHCdaAM;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$_g55FfSmfqMZFARywmR3dHCdaAM;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$_g55FfSmfqMZFARywmR3dHCdaAM;->INSTANCE:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$_g55FfSmfqMZFARywmR3dHCdaAM;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-static {p1}, Ldef/bhe;->nonNull(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

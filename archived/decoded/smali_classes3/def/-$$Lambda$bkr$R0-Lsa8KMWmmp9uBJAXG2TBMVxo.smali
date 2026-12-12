.class public final synthetic Ldef/-$$Lambda$bkr$R0-Lsa8KMWmmp9uBJAXG2TBMVxo;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/Comparator;


# static fields
.field public static final synthetic INSTANCE:Ldef/-$$Lambda$bkr$R0-Lsa8KMWmmp9uBJAXG2TBMVxo;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Ldef/-$$Lambda$bkr$R0-Lsa8KMWmmp9uBJAXG2TBMVxo;

    invoke-direct {v0}, Ldef/-$$Lambda$bkr$R0-Lsa8KMWmmp9uBJAXG2TBMVxo;-><init>()V

    sput-object v0, Ldef/-$$Lambda$bkr$R0-Lsa8KMWmmp9uBJAXG2TBMVxo;->INSTANCE:Ldef/-$$Lambda$bkr$R0-Lsa8KMWmmp9uBJAXG2TBMVxo;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    check-cast p2, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-static {p1, p2}, Ldef/bkr;->lambda$R0-Lsa8KMWmmp9uBJAXG2TBMVxo(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)I

    move-result p1

    return p1
.end method

.class public final synthetic Ldef/-$$Lambda$bkc$xso4kFqUk5YvdNocYSXNb-UYwd4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Predicate;


# static fields
.field public static final synthetic INSTANCE:Ldef/-$$Lambda$bkc$xso4kFqUk5YvdNocYSXNb-UYwd4;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Ldef/-$$Lambda$bkc$xso4kFqUk5YvdNocYSXNb-UYwd4;

    invoke-direct {v0}, Ldef/-$$Lambda$bkc$xso4kFqUk5YvdNocYSXNb-UYwd4;-><init>()V

    sput-object v0, Ldef/-$$Lambda$bkc$xso4kFqUk5YvdNocYSXNb-UYwd4;->INSTANCE:Ldef/-$$Lambda$bkc$xso4kFqUk5YvdNocYSXNb-UYwd4;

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

    check-cast p1, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;

    invoke-static {p1}, Ldef/bkc;->lambda$xso4kFqUk5YvdNocYSXNb-UYwd4(Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;)Z

    move-result p1

    return p1
.end method

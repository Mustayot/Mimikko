.class public final synthetic Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/-$$Lambda$b$YMJRr-y2ibZcI-O1GahqPhGQK6M;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/-$$Lambda$b$YMJRr-y2ibZcI-O1GahqPhGQK6M;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/-$$Lambda$b$YMJRr-y2ibZcI-O1GahqPhGQK6M;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/-$$Lambda$b$YMJRr-y2ibZcI-O1GahqPhGQK6M;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/-$$Lambda$b$YMJRr-y2ibZcI-O1GahqPhGQK6M;->INSTANCE:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/-$$Lambda$b$YMJRr-y2ibZcI-O1GahqPhGQK6M;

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

    check-cast p1, Landroid/view/View;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->lambda$YMJRr-y2ibZcI-O1GahqPhGQK6M(Landroid/view/View;)Lio/reactivex/ObservableSource;

    move-result-object p1

    return-object p1
.end method

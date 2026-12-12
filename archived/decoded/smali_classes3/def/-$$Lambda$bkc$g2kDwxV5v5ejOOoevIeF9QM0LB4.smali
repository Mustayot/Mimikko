.class public final synthetic Ldef/-$$Lambda$bkc$g2kDwxV5v5ejOOoevIeF9QM0LB4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field private final synthetic f$0:Ldef/bkc;


# direct methods
.method public synthetic constructor <init>(Ldef/bkc;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bkc$g2kDwxV5v5ejOOoevIeF9QM0LB4;->f$0:Ldef/bkc;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Ldef/-$$Lambda$bkc$g2kDwxV5v5ejOOoevIeF9QM0LB4;->f$0:Ldef/bkc;

    check-cast p1, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;

    invoke-static {v0, p1}, Ldef/bkc;->lambda$g2kDwxV5v5ejOOoevIeF9QM0LB4(Ldef/bkc;Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;)V

    return-void
.end method

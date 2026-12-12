.class public Lcom/mimikko/mimikkoui/weather_widget_feature/provider/AppResumeService;
.super Ljava/lang/Object;
.source "AppResumeService.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/servant_service/IAppResumeService;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mIntent:Landroid/content/Intent;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public init(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 25
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/AppResumeService;->mContext:Landroid/content/Context;

    .line 26
    new-instance p1, Landroid/content/Intent;

    const-string v0, "com.mimikko.action.WIDGET_RESUME_ACTION"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/AppResumeService;->mIntent:Landroid/content/Intent;

    return-void
.end method

.method public onPause()V
    .locals 0

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 31
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/AppResumeService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/AppResumeService;->mIntent:Landroid/content/Intent;

    .line 32
    invoke-virtual {v0, v1}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    return-void
.end method

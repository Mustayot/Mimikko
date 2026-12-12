.class public Lcom/mimikko/mimikkoui/toolkit/applife/AppLifeApplication;
.super Landroid/app/Application;
.source "AppLifeApplication.java"


# instance fields
.field cRR:Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    .line 18
    invoke-super {p0, p1}, Landroid/app/Application;->attachBaseContext(Landroid/content/Context;)V

    .line 19
    invoke-static {p0}, Landroid/support/multidex/MultiDex;->install(Landroid/content/Context;)V

    .line 20
    new-instance p1, Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;

    invoke-direct {p1}, Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/applife/AppLifeApplication;->cRR:Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;

    .line 21
    iget-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/applife/AppLifeApplication;->cRR:Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;

    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;->e(Landroid/app/Application;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 32
    invoke-super {p0, p1}, Landroid/app/Application;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 33
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/applife/AppLifeApplication;->cRR:Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onCreate()V
    .locals 1

    .line 26
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 27
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/applife/AppLifeApplication;->cRR:Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;->onCreate()V

    return-void
.end method

.method public onLowMemory()V
    .locals 1

    .line 44
    invoke-super {p0}, Landroid/app/Application;->onLowMemory()V

    .line 45
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/applife/AppLifeApplication;->cRR:Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;->onLowMemory()V

    return-void
.end method

.method public onTerminate()V
    .locals 1

    .line 38
    invoke-super {p0}, Landroid/app/Application;->onTerminate()V

    .line 39
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/applife/AppLifeApplication;->cRR:Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;->onTerminate()V

    return-void
.end method

.method public onTrimMemory(I)V
    .locals 1

    .line 50
    invoke-super {p0, p1}, Landroid/app/Application;->onTrimMemory(I)V

    .line 51
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/applife/AppLifeApplication;->cRR:Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;->onTrimMemory(I)V

    return-void
.end method

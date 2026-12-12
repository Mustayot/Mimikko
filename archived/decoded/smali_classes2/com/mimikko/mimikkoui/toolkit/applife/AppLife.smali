.class public Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;
.super Ljava/lang/Object;
.source "AppLife.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/toolkit/applife/a;


# instance fields
.field protected aX:Landroid/app/Application;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public e(Landroid/app/Application;)V
    .locals 0
    .annotation build Landroid/support/annotation/CallSuper;
    .end annotation

    .line 18
    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;->aX:Landroid/app/Application;

    return-void
.end method

.method public eU()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public enable()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    return-void
.end method

.method public onCreate()V
    .locals 0

    return-void
.end method

.method public onLowMemory()V
    .locals 0

    return-void
.end method

.method public onTerminate()V
    .locals 0

    return-void
.end method

.method public onTrimMemory(I)V
    .locals 0

    return-void
.end method

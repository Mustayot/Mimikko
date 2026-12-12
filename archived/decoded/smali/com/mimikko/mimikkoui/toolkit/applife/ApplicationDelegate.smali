.class public Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;
.super Ljava/lang/Object;
.source "ApplicationDelegate.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/toolkit/applife/a;


# instance fields
.field private cRS:Ljava/util/List;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/toolkit/applife/a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static synthetic a(Lcom/mimikko/mimikkoui/toolkit/applife/a;Lcom/mimikko/mimikkoui/toolkit/applife/a;)I
    .locals 0

    .line 24
    invoke-interface {p1}, Lcom/mimikko/mimikkoui/toolkit/applife/a;->eU()I

    move-result p1

    invoke-interface {p0}, Lcom/mimikko/mimikkoui/toolkit/applife/a;->eU()I

    move-result p0

    sub-int/2addr p1, p0

    return p1
.end method

.method public static synthetic lambda$PsuqYZPYGd4yV9KOU4b2qR84xhc(Lcom/mimikko/mimikkoui/toolkit/applife/a;Lcom/mimikko/mimikkoui/toolkit/applife/a;)I
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;->a(Lcom/mimikko/mimikkoui/toolkit/applife/a;Lcom/mimikko/mimikkoui/toolkit/applife/a;)I

    move-result p0

    return p0
.end method


# virtual methods
.method public e(Landroid/app/Application;)V
    .locals 3

    .line 22
    new-instance v0, Lcom/mimikko/mimikkoui/toolkit/applife/b;

    invoke-direct {v0, p1}, Lcom/mimikko/mimikkoui/toolkit/applife/b;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/applife/b;->Aa()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;->cRS:Ljava/util/List;

    .line 24
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;->cRS:Ljava/util/List;

    sget-object v1, Lcom/mimikko/mimikkoui/toolkit/applife/-$$Lambda$ApplicationDelegate$PsuqYZPYGd4yV9KOU4b2qR84xhc;->INSTANCE:Lcom/mimikko/mimikkoui/toolkit/applife/-$$Lambda$ApplicationDelegate$PsuqYZPYGd4yV9KOU4b2qR84xhc;

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 25
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;->cRS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/toolkit/applife/a;

    .line 26
    invoke-interface {v1}, Lcom/mimikko/mimikkoui/toolkit/applife/a;->enable()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 27
    invoke-interface {v1, p1}, Lcom/mimikko/mimikkoui/toolkit/applife/a;->e(Landroid/app/Application;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public eU()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public enable()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3

    .line 70
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;->cRS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/toolkit/applife/a;

    .line 71
    invoke-interface {v1}, Lcom/mimikko/mimikkoui/toolkit/applife/a;->enable()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 72
    invoke-interface {v1, p1}, Lcom/mimikko/mimikkoui/toolkit/applife/a;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onCreate()V
    .locals 3

    .line 34
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;->cRS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/toolkit/applife/a;

    .line 35
    invoke-interface {v1}, Lcom/mimikko/mimikkoui/toolkit/applife/a;->enable()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 36
    invoke-interface {v1}, Lcom/mimikko/mimikkoui/toolkit/applife/a;->onCreate()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onLowMemory()V
    .locals 3

    .line 43
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;->cRS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/toolkit/applife/a;

    .line 44
    invoke-interface {v1}, Lcom/mimikko/mimikkoui/toolkit/applife/a;->enable()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 45
    invoke-interface {v1}, Lcom/mimikko/mimikkoui/toolkit/applife/a;->onLowMemory()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onTerminate()V
    .locals 3

    .line 61
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;->cRS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/toolkit/applife/a;

    .line 62
    invoke-interface {v1}, Lcom/mimikko/mimikkoui/toolkit/applife/a;->enable()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 63
    invoke-interface {v1}, Lcom/mimikko/mimikkoui/toolkit/applife/a;->onTerminate()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onTrimMemory(I)V
    .locals 3

    .line 52
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;->cRS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/toolkit/applife/a;

    .line 53
    invoke-interface {v1}, Lcom/mimikko/mimikkoui/toolkit/applife/a;->enable()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 54
    invoke-interface {v1, p1}, Lcom/mimikko/mimikkoui/toolkit/applife/a;->onTrimMemory(I)V

    goto :goto_0

    :cond_1
    return-void
.end method

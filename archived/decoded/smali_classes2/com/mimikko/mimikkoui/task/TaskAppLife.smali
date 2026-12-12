.class public Lcom/mimikko/mimikkoui/task/TaskAppLife;
.super Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;
.source "TaskAppLife.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 2

    .line 16
    invoke-super {p0}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;->onCreate()V

    .line 18
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/TaskAppLife;->aX:Landroid/app/Application;

    sget-object v1, Ldef/bgp;->APPLICATION_ID:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/mimikko/mimikkoui/task/g;->init(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

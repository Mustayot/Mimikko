.class public abstract Lcom/mimikko/servant/service/a;
.super Ljava/lang/Object;
.source "DelegateService.java"


# static fields
.field public static final diE:Ljava/lang/String; = "command"


# instance fields
.field protected diF:Landroid/app/Service;


# direct methods
.method public constructor <init>(Landroid/app/Service;)V
    .locals 0
    .param p1    # Landroid/app/Service;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/mimikko/servant/service/a;->diF:Landroid/app/Service;

    return-void
.end method


# virtual methods
.method public abstract ayt()Ljava/lang/String;
.end method

.method public abstract b(Ljava/lang/String;Landroid/content/Intent;)V
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/content/Intent;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public getService()Landroid/app/Service;
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/mimikko/servant/service/a;->diF:Landroid/app/Service;

    return-object v0
.end method

.method public onCreate()V
    .locals 0

    return-void
.end method

.method public onDestroy()V
    .locals 0

    return-void
.end method

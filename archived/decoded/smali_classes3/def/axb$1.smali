.class Ldef/axb$1;
.super Landroid/database/ContentObserver;
.source "HomeWifiPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/axb;->aee()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic caS:Ldef/axb;


# direct methods
.method constructor <init>(Ldef/axb;Landroid/os/Handler;)V
    .locals 0

    .line 198
    iput-object p1, p0, Ldef/axb$1;->caS:Ldef/axb;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 0

    .line 201
    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    .line 202
    iget-object p1, p0, Ldef/axb$1;->caS:Ldef/axb;

    invoke-static {p1}, Ldef/axb;->a(Ldef/axb;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 203
    iget-object p1, p0, Ldef/axb$1;->caS:Ldef/axb;

    invoke-virtual {p1}, Ldef/axb;->adU()V

    :cond_0
    return-void
.end method

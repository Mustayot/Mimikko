.class Ldef/blm$3;
.super Landroid/content/BroadcastReceiver;
.source "RegisterByEmailFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/blm;->adX()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dsx:Ldef/blm;


# direct methods
.method constructor <init>(Ldef/blm;)V
    .locals 0

    .line 169
    iput-object p1, p0, Ldef/blm$3;->dsx:Ldef/blm;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 172
    iget-object p1, p0, Ldef/blm$3;->dsx:Ldef/blm;

    invoke-static {p1}, Ldef/blm;->d(Ldef/blm;)V

    return-void
.end method

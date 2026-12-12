.class Ldef/bln$3;
.super Landroid/content/BroadcastReceiver;
.source "RegisterByPhoneFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bln;->adX()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dsA:Ldef/bln;


# direct methods
.method constructor <init>(Ldef/bln;)V
    .locals 0

    .line 170
    iput-object p1, p0, Ldef/bln$3;->dsA:Ldef/bln;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 173
    iget-object p1, p0, Ldef/bln$3;->dsA:Ldef/bln;

    invoke-static {p1}, Ldef/bln;->c(Ldef/bln;)V

    return-void
.end method

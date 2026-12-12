.class public Ldef/bdq;
.super Landroid/app/Dialog;
.source "LoadingDialog.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 31
    sget v0, Ldef/bbg$o;->loadingDialog:I

    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 p1, 0x0

    .line 32
    invoke-virtual {p0, p1}, Ldef/bdq;->setCancelable(Z)V

    .line 33
    invoke-virtual {p0, p1}, Ldef/bdq;->setCanceledOnTouchOutside(Z)V

    .line 34
    sget p1, Ldef/bbg$k;->loading_wait_dialog:I

    invoke-virtual {p0, p1}, Ldef/bdq;->setContentView(I)V

    return-void
.end method

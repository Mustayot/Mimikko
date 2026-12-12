.class Ldef/axi$3;
.super Ljava/lang/Object;
.source "LauncherSettingPresenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/axi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cdK:Ldef/axi;


# direct methods
.method constructor <init>(Ldef/axi;)V
    .locals 0

    .line 111
    iput-object p1, p0, Ldef/axi$3;->cdK:Ldef/axi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 114
    iget-object v0, p0, Ldef/axi$3;->cdK:Ldef/axi;

    invoke-static {v0}, Ldef/axi;->a(Ldef/axi;)Ldef/axh;

    move-result-object v0

    invoke-virtual {v0}, Ldef/axh;->dismissDialog()V

    .line 115
    iget-object v0, p0, Ldef/axi$3;->cdK:Ldef/axi;

    invoke-static {v0}, Ldef/axi;->a(Ldef/axi;)Ldef/axh;

    move-result-object v0

    invoke-virtual {v0}, Ldef/axh;->auM()Landroid/content/Context;

    move-result-object v0

    const-string v1, "\u7f13\u5b58\u66f4\u65b0\u6210\u529f~"

    invoke-static {v0, v1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    .line 116
    iget-object v0, p0, Ldef/axi$3;->cdK:Ldef/axi;

    invoke-static {v0}, Ldef/axi;->a(Ldef/axi;)Ldef/axh;

    move-result-object v0

    invoke-virtual {v0}, Ldef/axh;->onFinish()V

    return-void
.end method

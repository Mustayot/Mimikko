.class Ldef/axi$4;
.super Lcom/mimikko/mimikkoui/launcher_core_service/IClearIconCacheCallback$Stub;
.source "LauncherSettingPresenter.java"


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

    .line 120
    iput-object p1, p0, Ldef/axi$4;->cdK:Ldef/axi;

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_core_service/IClearIconCacheCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 1

    .line 123
    iget-object v0, p0, Ldef/axi$4;->cdK:Ldef/axi;

    invoke-static {v0}, Ldef/axi;->c(Ldef/axi;)V

    .line 124
    iget-object v0, p0, Ldef/axi$4;->cdK:Ldef/axi;

    iget-object v0, v0, Ldef/axi;->cdI:Ljava/lang/Runnable;

    invoke-static {v0}, Ldef/bhp;->F(Ljava/lang/Runnable;)V

    return-void
.end method

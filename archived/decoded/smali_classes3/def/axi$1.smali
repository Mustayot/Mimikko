.class Ldef/axi$1;
.super Ljava/lang/Object;
.source "LauncherSettingPresenter.java"

# interfaces
.implements Ldef/bft;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/axi;->afC()V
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

    .line 59
    iput-object p1, p0, Ldef/axi$1;->cdK:Ldef/axi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afF()V
    .locals 3

    .line 62
    iget-object v0, p0, Ldef/axi$1;->cdK:Ldef/axi;

    invoke-static {v0}, Ldef/axi;->a(Ldef/axi;)Ldef/axh;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_has_new_version:I

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1, v2}, Ldef/axh;->c(ZIZ)V

    return-void
.end method

.method public afG()V
    .locals 0

    return-void
.end method

.method public afH()V
    .locals 3

    .line 72
    iget-object v0, p0, Ldef/axi$1;->cdK:Ldef/axi;

    invoke-static {v0}, Ldef/axi;->a(Ldef/axi;)Ldef/axh;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_has_new_version_checking:I

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1, v2}, Ldef/axh;->c(ZIZ)V

    return-void
.end method

.method public afI()V
    .locals 0

    return-void
.end method

.method public afJ()V
    .locals 3

    .line 82
    iget-object v0, p0, Ldef/axi$1;->cdK:Ldef/axi;

    invoke-static {v0}, Ldef/axi;->a(Ldef/axi;)Ldef/axh;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_already_new_version:I

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1, v2}, Ldef/axh;->c(ZIZ)V

    return-void
.end method

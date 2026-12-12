.class Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService$1;
.super Ljava/lang/Object;
.source "SetDefLauncherDialogService.java"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService$1;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x4

    if-ne p2, p1, :cond_0

    .line 112
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_0

    .line 113
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService$1;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->access$000(Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;)Ldef/axc;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService$1;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->access$000(Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;)Ldef/axc;

    move-result-object p1

    invoke-virtual {p1}, Ldef/axc;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 114
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService$1;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->access$100(Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;)V

    .line 115
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService$1;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->access$200(Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

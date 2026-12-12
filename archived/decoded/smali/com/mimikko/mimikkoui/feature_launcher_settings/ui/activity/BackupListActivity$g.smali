.class final Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$g;
.super Ljava/lang/Object;
.source "BackupListActivity.kt"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->abY()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xd
    }
    aMB = {
        0x1,
        0x0,
        0x3
    }
    aMC = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    aMD = {
        "<anonymous>",
        "",
        "it",
        "Landroid/view/View;",
        "kotlin.jvm.PlatformType",
        "onClick"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$g;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    .line 61
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$g;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;)Landroid/support/design/widget/BottomSheetDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/design/widget/BottomSheetDialog;->dismiss()V

    .line 62
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$g;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$g;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->b(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->b(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;I)V

    return-void
.end method

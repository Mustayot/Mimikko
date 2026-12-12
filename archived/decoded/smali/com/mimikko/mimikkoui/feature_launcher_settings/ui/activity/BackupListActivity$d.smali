.class final Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$d;
.super Ldef/bzt;
.source "BackupListActivity.kt"

# interfaces
.implements Ldef/bxo;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bzt;",
        "Ldef/bxo<",
        "Landroid/view/View;",
        ">;"
    }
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
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\n \u0002*\u0004\u0018\u00010\u00010\u0001H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    aMD = {
        "<anonymous>",
        "Landroid/view/View;",
        "kotlin.jvm.PlatformType",
        "invoke"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$d;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Ldef/bzt;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroid/view/View;
    .locals 4

    .line 47
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$d;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$l;->backup_bottom_sheet:I

    .line 48
    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$d;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;

    const v3, 0x1020002

    invoke-virtual {v2, v3}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    const/4 v3, 0x0

    .line 47
    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 29
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$d;->invoke()Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

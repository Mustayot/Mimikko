.class final Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$b;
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
        "Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;",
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
        "\u0000\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    aMD = {
        "<anonymous>",
        "Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter;",
        "invoke"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Ldef/bzt;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;
    .locals 2
    .annotation build Ldef/cka;
    .end annotation

    .line 39
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 29
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$b;->invoke()Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;

    move-result-object v0

    return-object v0
.end method

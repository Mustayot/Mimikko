.class final Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$d;
.super Ldef/bzt;
.source "RestoreBackupActivity.kt"

# interfaces
.implements Ldef/bxo;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bzt;",
        "Ldef/bxo<",
        "Ldef/axn$a;",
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
        "Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/backup/MimikkoBackupManager$MetaLoader;",
        "invoke"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$d;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Ldef/bzt;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ldef/axn$a;
    .locals 2
    .annotation build Ldef/cka;
    .end annotation

    .line 49
    new-instance v0, Ldef/axn$a;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$d;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;->j(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;)Ldef/axn;

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/axn$a;-><init>(Ldef/axn;)V

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 30
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$d;->invoke()Ldef/axn$a;

    move-result-object v0

    return-object v0
.end method

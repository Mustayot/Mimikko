.class final Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$m;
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
        "Landroid/widget/CheckBox;",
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
        "Landroid/widget/CheckBox;",
        "kotlin.jvm.PlatformType",
        "invoke"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$m;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Ldef/bzt;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroid/widget/CheckBox;
    .locals 2

    .line 38
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$m;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->content_homescreen:I

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 30
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$m;->invoke()Landroid/widget/CheckBox;

    move-result-object v0

    return-object v0
.end method

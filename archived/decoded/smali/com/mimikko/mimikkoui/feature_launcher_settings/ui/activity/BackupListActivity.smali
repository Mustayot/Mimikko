.class public final Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "BackupListActivity.kt"

# interfaces
.implements Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$a;
.implements Ldef/aww$b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$a;
    }
.end annotation

.annotation build Ldef/ff;
    path = "/launcher_settings/backup_list"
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
        "\u0000f\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u000f\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0011\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0015\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u0007\u0018\u0000 C2\u00020\u00012\u00020\u00022\u00020\u0003:\u0001CB\u0005\u00a2\u0006\u0002\u0010\u0004J\u0008\u0010*\u001a\u00020\u0017H\u0014J\u0008\u0010+\u001a\u00020\u0017H\u0014J\u0008\u0010,\u001a\u00020-H\u0002J\"\u0010.\u001a\u00020-2\u0006\u0010/\u001a\u00020\u00172\u0006\u00100\u001a\u00020\u00172\u0008\u00101\u001a\u0004\u0018\u000102H\u0014J\u0008\u00103\u001a\u00020-H\u0016J-\u00104\u001a\u00020-2\u0006\u0010/\u001a\u00020\u00172\u000e\u00105\u001a\n\u0012\u0006\u0008\u0001\u0012\u000207062\u0006\u00108\u001a\u000209H\u0016\u00a2\u0006\u0002\u0010:J\u0008\u0010;\u001a\u00020-H\u0016J\u0010\u0010<\u001a\u00020-2\u0006\u0010=\u001a\u00020\u0017H\u0016J\u0008\u0010>\u001a\u00020-H\u0016J\u0010\u0010>\u001a\u00020-2\u0006\u0010?\u001a\u00020@H\u0002J\u0010\u0010>\u001a\u00020-2\u0006\u0010=\u001a\u00020\u0017H\u0016J\u0010\u0010A\u001a\u00020-2\u0006\u0010=\u001a\u00020\u0017H\u0002J\u0008\u0010B\u001a\u00020-H\u0002J\u0010\u0010\'\u001a\u00020-2\u0006\u0010=\u001a\u00020\u0017H\u0002R\u001b\u0010\u0005\u001a\u00020\u00068BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\t\u0010\n\u001a\u0004\u0008\u0007\u0010\u0008R\u001b\u0010\u000b\u001a\u00020\u000c8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u000f\u0010\n\u001a\u0004\u0008\r\u0010\u000eR#\u0010\u0010\u001a\n \u0012*\u0004\u0018\u00010\u00110\u00118BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0015\u0010\n\u001a\u0004\u0008\u0013\u0010\u0014R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R#\u0010\u0018\u001a\n \u0012*\u0004\u0018\u00010\u00110\u00118BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u001a\u0010\n\u001a\u0004\u0008\u0019\u0010\u0014R\u000e\u0010\u001b\u001a\u00020\u0017X\u0082D\u00a2\u0006\u0002\n\u0000R#\u0010\u001c\u001a\n \u0012*\u0004\u0018\u00010\u001d0\u001d8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008 \u0010\n\u001a\u0004\u0008\u001e\u0010\u001fR#\u0010!\u001a\n \u0012*\u0004\u0018\u00010\u00110\u00118BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008#\u0010\n\u001a\u0004\u0008\"\u0010\u0014R#\u0010$\u001a\n \u0012*\u0004\u0018\u00010\u00110\u00118BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008&\u0010\n\u001a\u0004\u0008%\u0010\u0014R#\u0010\'\u001a\n \u0012*\u0004\u0018\u00010\u00110\u00118BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008)\u0010\n\u001a\u0004\u0008(\u0010\u0014\u00a8\u0006D"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;",
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;",
        "Lcom/mimikko/mimikkoui/feature_launcher_settings/contract/BackupContract$View;",
        "Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter$Callbacks;",
        "()V",
        "adapter",
        "Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter;",
        "getAdapter",
        "()Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter;",
        "adapter$delegate",
        "Lkotlin/Lazy;",
        "bottomSheet",
        "Landroid/support/design/widget/BottomSheetDialog;",
        "getBottomSheet",
        "()Landroid/support/design/widget/BottomSheetDialog;",
        "bottomSheet$delegate",
        "bottomSheetView",
        "Landroid/view/View;",
        "kotlin.jvm.PlatformType",
        "getBottomSheetView",
        "()Landroid/view/View;",
        "bottomSheetView$delegate",
        "currentPosition",
        "",
        "divider",
        "getDivider",
        "divider$delegate",
        "permissionRequestReadExternalStorage",
        "recyclerView",
        "Landroid/support/v7/widget/RecyclerView;",
        "getRecyclerView",
        "()Landroid/support/v7/widget/RecyclerView;",
        "recyclerView$delegate",
        "removeBackup",
        "getRemoveBackup",
        "removeBackup$delegate",
        "restoreBackup",
        "getRestoreBackup",
        "restoreBackup$delegate",
        "shareBackup",
        "getShareBackup",
        "shareBackup$delegate",
        "getLayoutId",
        "getToolbarLayoutId",
        "loadLocalBackups",
        "",
        "onActivityResult",
        "requestCode",
        "resultCode",
        "resultData",
        "Landroid/content/Intent;",
        "onInitView",
        "onRequestPermissionsResult",
        "permissions",
        "",
        "",
        "grantResults",
        "",
        "(I[Ljava/lang/String;[I)V",
        "openBackup",
        "openEdit",
        "position",
        "openRestore",
        "uri",
        "Landroid/net/Uri;",
        "removeItem",
        "saveChanges",
        "Companion",
        "launcher_settings_feature_release"
    }
    k = 0x1
.end annotation


# static fields
.field static final synthetic $$delegatedProperties:[Lkotlin/reflect/k;

.field public static final TAG:Ljava/lang/String; = "BackupListActivity"
    .annotation build Ldef/cka;
    .end annotation
.end field

.field public static final cbe:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$a;


# instance fields
.field private final caU:I

.field private final caV:Lkotlin/l;

.field private final caW:Lkotlin/l;

.field private final caX:Lkotlin/l;

.field private final caY:Lkotlin/l;

.field private final caZ:Lkotlin/l;

.field private final cba:Lkotlin/l;

.field private final cbb:Lkotlin/l;

.field private final cbc:Lkotlin/l;

.field private cbd:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/16 v0, 0x8

    new-array v0, v0, [Lkotlin/reflect/k;

    new-instance v1, Ldef/can;

    const-class v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;

    invoke-static {v2}, Ldef/car;->aG(Ljava/lang/Class;)Lkotlin/reflect/c;

    move-result-object v2

    const-string v3, "bottomSheet"

    const-string v4, "getBottomSheet()Landroid/support/design/widget/BottomSheetDialog;"

    invoke-direct {v1, v2, v3, v4}, Ldef/can;-><init>(Lkotlin/reflect/e;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Ldef/car;->a(Ldef/cam;)Lkotlin/reflect/m;

    move-result-object v1

    check-cast v1, Lkotlin/reflect/k;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Ldef/can;

    const-class v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;

    invoke-static {v2}, Ldef/car;->aG(Ljava/lang/Class;)Lkotlin/reflect/c;

    move-result-object v2

    const-string v3, "recyclerView"

    const-string v4, "getRecyclerView()Landroid/support/v7/widget/RecyclerView;"

    invoke-direct {v1, v2, v3, v4}, Ldef/can;-><init>(Lkotlin/reflect/e;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Ldef/car;->a(Ldef/cam;)Lkotlin/reflect/m;

    move-result-object v1

    check-cast v1, Lkotlin/reflect/k;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v1, Ldef/can;

    const-class v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;

    invoke-static {v2}, Ldef/car;->aG(Ljava/lang/Class;)Lkotlin/reflect/c;

    move-result-object v2

    const-string v3, "adapter"

    const-string v4, "getAdapter()Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter;"

    invoke-direct {v1, v2, v3, v4}, Ldef/can;-><init>(Lkotlin/reflect/e;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Ldef/car;->a(Ldef/cam;)Lkotlin/reflect/m;

    move-result-object v1

    check-cast v1, Lkotlin/reflect/k;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    new-instance v1, Ldef/can;

    const-class v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;

    invoke-static {v2}, Ldef/car;->aG(Ljava/lang/Class;)Lkotlin/reflect/c;

    move-result-object v2

    const-string v3, "restoreBackup"

    const-string v4, "getRestoreBackup()Landroid/view/View;"

    invoke-direct {v1, v2, v3, v4}, Ldef/can;-><init>(Lkotlin/reflect/e;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Ldef/car;->a(Ldef/cam;)Lkotlin/reflect/m;

    move-result-object v1

    check-cast v1, Lkotlin/reflect/k;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    new-instance v1, Ldef/can;

    const-class v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;

    invoke-static {v2}, Ldef/car;->aG(Ljava/lang/Class;)Lkotlin/reflect/c;

    move-result-object v2

    const-string v3, "shareBackup"

    const-string v4, "getShareBackup()Landroid/view/View;"

    invoke-direct {v1, v2, v3, v4}, Ldef/can;-><init>(Lkotlin/reflect/e;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Ldef/car;->a(Ldef/cam;)Lkotlin/reflect/m;

    move-result-object v1

    check-cast v1, Lkotlin/reflect/k;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    new-instance v1, Ldef/can;

    const-class v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;

    invoke-static {v2}, Ldef/car;->aG(Ljava/lang/Class;)Lkotlin/reflect/c;

    move-result-object v2

    const-string v3, "removeBackup"

    const-string v4, "getRemoveBackup()Landroid/view/View;"

    invoke-direct {v1, v2, v3, v4}, Ldef/can;-><init>(Lkotlin/reflect/e;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Ldef/car;->a(Ldef/cam;)Lkotlin/reflect/m;

    move-result-object v1

    check-cast v1, Lkotlin/reflect/k;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    new-instance v1, Ldef/can;

    const-class v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;

    invoke-static {v2}, Ldef/car;->aG(Ljava/lang/Class;)Lkotlin/reflect/c;

    move-result-object v2

    const-string v3, "divider"

    const-string v4, "getDivider()Landroid/view/View;"

    invoke-direct {v1, v2, v3, v4}, Ldef/can;-><init>(Lkotlin/reflect/e;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Ldef/car;->a(Ldef/cam;)Lkotlin/reflect/m;

    move-result-object v1

    check-cast v1, Lkotlin/reflect/k;

    const/4 v2, 0x6

    aput-object v1, v0, v2

    new-instance v1, Ldef/can;

    const-class v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;

    invoke-static {v2}, Ldef/car;->aG(Ljava/lang/Class;)Lkotlin/reflect/c;

    move-result-object v2

    const-string v3, "bottomSheetView"

    const-string v4, "getBottomSheetView()Landroid/view/View;"

    invoke-direct {v1, v2, v3, v4}, Ldef/can;-><init>(Lkotlin/reflect/e;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Ldef/car;->a(Ldef/cam;)Lkotlin/reflect/m;

    move-result-object v1

    check-cast v1, Lkotlin/reflect/k;

    const/4 v2, 0x7

    aput-object v1, v0, v2

    sput-object v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->$$delegatedProperties:[Lkotlin/reflect/k;

    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$a;-><init>(Ldef/bzf;)V

    sput-object v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->cbe:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    .line 37
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$c;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$c;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;)V

    check-cast v0, Ldef/bxo;

    invoke-static {v0}, Lkotlin/m;->a(Ldef/bxo;)Lkotlin/l;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->caV:Lkotlin/l;

    .line 38
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$i;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$i;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;)V

    check-cast v0, Ldef/bxo;

    invoke-static {v0}, Lkotlin/m;->a(Ldef/bxo;)Lkotlin/l;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->caW:Lkotlin/l;

    .line 39
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$b;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$b;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;)V

    check-cast v0, Ldef/bxo;

    invoke-static {v0}, Lkotlin/m;->a(Ldef/bxo;)Lkotlin/l;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->caX:Lkotlin/l;

    .line 41
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$k;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$k;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;)V

    check-cast v0, Ldef/bxo;

    invoke-static {v0}, Lkotlin/m;->a(Ldef/bxo;)Lkotlin/l;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->caY:Lkotlin/l;

    .line 42
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$l;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$l;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;)V

    check-cast v0, Ldef/bxo;

    invoke-static {v0}, Lkotlin/m;->a(Ldef/bxo;)Lkotlin/l;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->caZ:Lkotlin/l;

    .line 43
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$j;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$j;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;)V

    check-cast v0, Ldef/bxo;

    invoke-static {v0}, Lkotlin/m;->a(Ldef/bxo;)Lkotlin/l;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->cba:Lkotlin/l;

    .line 44
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$e;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$e;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;)V

    check-cast v0, Ldef/bxo;

    invoke-static {v0}, Lkotlin/m;->a(Ldef/bxo;)Lkotlin/l;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->cbb:Lkotlin/l;

    .line 46
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$d;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$d;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;)V

    check-cast v0, Ldef/bxo;

    invoke-static {v0}, Lkotlin/m;->a(Ldef/bxo;)Lkotlin/l;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->cbc:Lkotlin/l;

    return-void
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;)Landroid/support/design/widget/BottomSheetDialog;
    .locals 0
    .annotation build Ldef/cka;
    .end annotation

    .line 29
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->aeg()Landroid/support/design/widget/BottomSheetDialog;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;I)V
    .locals 0

    .line 29
    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->cbd:I

    return-void
.end method

.method private final aeg()Landroid/support/design/widget/BottomSheetDialog;
    .locals 3

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->caV:Lkotlin/l;

    sget-object v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->$$delegatedProperties:[Lkotlin/reflect/k;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-interface {v0}, Lkotlin/l;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/support/design/widget/BottomSheetDialog;

    return-object v0
.end method

.method private final aeh()Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;
    .locals 3

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->caX:Lkotlin/l;

    sget-object v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->$$delegatedProperties:[Lkotlin/reflect/k;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    invoke-interface {v0}, Lkotlin/l;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;

    return-object v0
.end method

.method private final aei()Landroid/view/View;
    .locals 3

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->caY:Lkotlin/l;

    sget-object v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->$$delegatedProperties:[Lkotlin/reflect/k;

    const/4 v2, 0x3

    aget-object v1, v1, v2

    invoke-interface {v0}, Lkotlin/l;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method private final aej()Landroid/view/View;
    .locals 3

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->caZ:Lkotlin/l;

    sget-object v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->$$delegatedProperties:[Lkotlin/reflect/k;

    const/4 v2, 0x4

    aget-object v1, v1, v2

    invoke-interface {v0}, Lkotlin/l;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method private final aek()Landroid/view/View;
    .locals 3

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->cba:Lkotlin/l;

    sget-object v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->$$delegatedProperties:[Lkotlin/reflect/k;

    const/4 v2, 0x5

    aget-object v1, v1, v2

    invoke-interface {v0}, Lkotlin/l;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method private final ael()Landroid/view/View;
    .locals 3

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->cbb:Lkotlin/l;

    sget-object v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->$$delegatedProperties:[Lkotlin/reflect/k;

    const/4 v2, 0x6

    aget-object v1, v1, v2

    invoke-interface {v0}, Lkotlin/l;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method private final aem()Landroid/view/View;
    .locals 3

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->cbc:Lkotlin/l;

    sget-object v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->$$delegatedProperties:[Lkotlin/reflect/k;

    const/4 v2, 0x7

    aget-object v1, v1, v2

    invoke-interface {v0}, Lkotlin/l;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method private final aen()V
    .locals 4

    .line 82
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-static {v0, v1}, Landroid/support/v4/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    .line 84
    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-static {v0, v1}, Landroid/support/v4/app/ActivityCompat;->shouldShowRequestPermissionRationale(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const v1, 0x1020002

    .line 86
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->read_external_storage_required:I

    const/4 v3, -0x1

    invoke-static {v1, v2, v3}, Landroid/support/design/widget/Snackbar;->make(Landroid/view/View;II)Landroid/support/design/widget/Snackbar;

    move-result-object v1

    .line 87
    invoke-virtual {v1}, Landroid/support/design/widget/Snackbar;->show()V

    :cond_0
    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    .line 90
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 91
    iget v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->caU:I

    .line 89
    invoke-static {v0, v1, v2}, Landroid/support/v4/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    goto :goto_0

    .line 93
    :cond_1
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->aeh()Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;

    move-result-object v1

    invoke-static {v0}, Ldef/axn;->dN(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    const-string v2, "MimikkoBackupManager.listLocalBackups(this)"

    invoke-static {v0, v2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->setData(Ljava/util/List;)V

    :goto_0
    return-void
.end method

.method private final aeo()V
    .locals 0

    return-void
.end method

.method public static final synthetic b(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;)I
    .locals 0

    .line 29
    iget p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->cbd:I

    return p0
.end method

.method public static final synthetic b(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;I)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->kq(I)V

    return-void
.end method

.method public static final synthetic c(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;)Landroid/view/View;
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->aem()Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic c(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;I)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->removeItem(I)V

    return-void
.end method

.method private final getRecyclerView()Landroid/support/v7/widget/RecyclerView;
    .locals 3

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->caW:Lkotlin/l;

    sget-object v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->$$delegatedProperties:[Lkotlin/reflect/k;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-interface {v0}, Lkotlin/l;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    return-object v0
.end method

.method private final kq(I)V
    .locals 5

    .line 163
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->backup_share_title:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 164
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->backup_share_text:I

    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 165
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.SEND"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "application/vnd.mimikko.backup"

    .line 166
    invoke-virtual {v2, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v3, "android.intent.extra.STREAM"

    .line 167
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->aeh()Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;

    move-result-object v4

    invoke-virtual {v4, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->kk(I)Ldef/axn;

    move-result-object p1

    invoke-virtual {p1}, Ldef/axn;->agx()Landroid/net/Uri;

    move-result-object p1

    check-cast p1, Landroid/os/Parcelable;

    invoke-virtual {v2, v3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string p1, "android.intent.extra.SUBJECT"

    .line 168
    invoke-virtual {v2, p1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "android.intent.extra.TEXT"

    .line 169
    invoke-virtual {v2, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 170
    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private final removeItem(I)V
    .locals 2

    .line 152
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->aeh()Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->kj(I)Ldef/axn;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 153
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/axn;->dM(Landroid/content/Context;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 154
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 155
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->aeh()Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->removeItem(I)V

    .line 156
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->aeo()V

    goto :goto_1

    .line 158
    :cond_1
    move-object p1, p0

    check-cast p1, Landroid/content/Context;

    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->backup_delete_fail:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    :goto_1
    return-void
.end method

.method private final y(Landroid/net/Uri;)V
    .locals 3

    .line 135
    new-instance v0, Landroid/content/Intent;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    const-class v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "uri"

    .line 136
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 135
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method protected abX()I
    .locals 1

    .line 79
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$l;->common_toolbar_white:I

    return v0
.end method

.method public abY()V
    .locals 3

    const/4 v0, 0x1

    .line 54
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->eP(Z)V

    .line 56
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->aei()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$f;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$f;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;)V

    check-cast v1, Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 60
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->aej()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$g;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$g;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;)V

    check-cast v1, Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 64
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->aek()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$h;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity$h;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;)V

    check-cast v1, Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 68
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->aeg()Landroid/support/design/widget/BottomSheetDialog;

    move-result-object v0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->aem()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/design/widget/BottomSheetDialog;->setContentView(Landroid/view/View;)V

    .line 70
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->aeh()Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;

    move-result-object v0

    move-object v1, p0

    check-cast v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$a;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$a;)V

    .line 71
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->aen()V

    .line 72
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->getRecyclerView()Landroid/support/v7/widget/RecyclerView;

    move-result-object v0

    const-string v1, "recyclerView"

    invoke-static {v0, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Landroid/support/v7/widget/LinearLayoutManager;

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    check-cast v1, Landroid/support/v7/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 73
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->getRecyclerView()Landroid/support/v7/widget/RecyclerView;

    move-result-object v0

    const-string v1, "recyclerView"

    invoke-static {v0, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->aeh()Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;

    move-result-object v1

    check-cast v1, Landroid/support/v7/widget/RecyclerView$Adapter;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    return-void
.end method

.method public adR()V
    .locals 3

    .line 116
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.OPENABLE"

    .line 117
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "application/vnd.mimikko.backup"

    .line 118
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.extra.MIME_TYPES"

    .line 119
    sget-object v2, Ldef/axn;->ceK:[Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    const/4 v1, 0x2

    .line 120
    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 122
    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->backup_cant_open_message:I

    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    const-string v1, "BackupListActivity"

    const-string v2, "openRestore"

    .line 123
    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v1, v2, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public adS()V
    .locals 3

    .line 111
    new-instance v0, Landroid/content/Intent;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    const-class v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 77
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$l;->activity_backup_list:I

    return v0
.end method

.method public kl(I)V
    .locals 3

    .line 141
    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->cbd:I

    .line 142
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->aeh()Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->kk(I)Ldef/axn;

    move-result-object v0

    invoke-virtual {v0}, Ldef/axn;->agw()Ldef/axm;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    .line 143
    :goto_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->aei()Landroid/view/View;

    move-result-object v1

    const-string v2, "restoreBackup"

    invoke-static {v1, v2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 144
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->aej()Landroid/view/View;

    move-result-object v1

    const-string v2, "shareBackup"

    invoke-static {v1, v2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 145
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->ael()Landroid/view/View;

    move-result-object v1

    const-string v2, "divider"

    invoke-static {v1, v2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 146
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->aem()Landroid/view/View;

    move-result-object v0

    const v1, 0x1020016

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "bottomSheetView.findView\u2026View>(android.R.id.title)"

    invoke-static {v0, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    .line 147
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->aeh()Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->kk(I)Ldef/axn;

    move-result-object p1

    invoke-virtual {p1}, Ldef/axn;->agw()Ldef/axm;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ldef/axm;->getName()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    sget p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->backup_invalid:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_1
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 148
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->aeg()Landroid/support/design/widget/BottomSheetDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/design/widget/BottomSheetDialog;->show()V

    return-void
.end method

.method public km(I)V
    .locals 1

    .line 128
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->aeh()Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->kk(I)Ldef/axn;

    move-result-object p1

    invoke-virtual {p1}, Ldef/axn;->agx()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 130
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->y(Landroid/net/Uri;)V

    :cond_0
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2
    .param p3    # Landroid/content/Intent;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    const/4 v0, -0x1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    if-ne p2, v0, :cond_0

    if-eqz p3, :cond_2

    .line 180
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->aeh()Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;

    move-result-object p1

    move-object p2, p0

    check-cast p2, Landroid/content/Context;

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p3

    invoke-static {p2, p3}, Ldef/axn;->i(Landroid/content/Context;Landroid/net/Uri;)Ldef/axn;

    move-result-object p2

    const-string p3, "MimikkoBackupManager.fro\u2026ri(this, resultData.data)"

    invoke-static {p2, p3}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->a(Ldef/axn;)V

    .line 181
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->aeo()V

    goto :goto_1

    :cond_0
    const/4 v1, 0x2

    if-ne p1, v1, :cond_1

    if-ne p2, v0, :cond_1

    if-eqz p3, :cond_2

    .line 184
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 186
    :try_start_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string p2, "intent"

    invoke-static {p1, p2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Intent;->getFlags()I

    move-result p1

    and-int/lit8 p1, p1, 0x3

    .line 189
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p2, v0, p1}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p1, "BackupListActivity"

    const-string p2, ""

    .line 191
    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 193
    :goto_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    const-string p2, "resultData.data"

    invoke-static {p1, p2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->y(Landroid/net/Uri;)V

    goto :goto_1

    .line 196
    :cond_1
    invoke-super {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onActivityResult(IILandroid/content/Intent;)V

    :cond_2
    :goto_1
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 1
    .param p2    # [Ljava/lang/String;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p3    # [I
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "permissions"

    invoke-static {p2, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "grantResults"

    invoke-static {p3, p2}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 99
    iget p2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->caU:I

    if-ne p1, p2, :cond_1

    .line 100
    array-length p1, p3

    const/4 p2, 0x0

    const/4 v0, 0x1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    xor-int/2addr p1, v0

    if-eqz p1, :cond_1

    aget p1, p3, p2

    if-nez p1, :cond_1

    .line 101
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity;->aeh()Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;

    move-result-object p1

    move-object p2, p0

    check-cast p2, Landroid/content/Context;

    invoke-static {p2}, Ldef/axn;->dN(Landroid/content/Context;)Ljava/util/List;

    move-result-object p2

    const-string p3, "MimikkoBackupManager.listLocalBackups(this)"

    invoke-static {p2, p3}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->setData(Ljava/util/List;)V

    :cond_1
    return-void
.end method

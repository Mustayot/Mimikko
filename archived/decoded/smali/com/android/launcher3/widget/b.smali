.class public Lcom/android/launcher3/widget/b;
.super Lcom/android/launcher3/av;
.source "PendingAddWidgetInfo.java"


# instance fields
.field public aoC:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

.field public aoD:Landroid/appwidget/AppWidgetHostView;

.field public aoE:Landroid/os/Bundle;

.field public icon:I

.field public previewImage:I


# direct methods
.method public constructor <init>(Lcom/android/launcher3/LauncherAppWidgetProviderInfo;)V
    .locals 1

    .line 39
    invoke-direct {p0}, Lcom/android/launcher3/av;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput-object v0, p0, Lcom/android/launcher3/widget/b;->aoE:Landroid/os/Bundle;

    .line 40
    iget-boolean v0, p1, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->Cs:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    .line 41
    iput v0, p0, Lcom/android/launcher3/widget/b;->ze:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x4

    .line 43
    iput v0, p0, Lcom/android/launcher3/widget/b;->ze:I

    .line 45
    :goto_0
    iput-object p1, p0, Lcom/android/launcher3/widget/b;->aoC:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    .line 46
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->getUser()Landroid/os/UserHandle;

    move-result-object v0

    goto :goto_1

    :cond_1
    invoke-static {}, Lcom/android/launcher3/compat/r;->oY()Landroid/os/UserHandle;

    move-result-object v0

    :goto_1
    iput-object v0, p0, Lcom/android/launcher3/widget/b;->yl:Landroid/os/UserHandle;

    .line 47
    iget-object v0, p1, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    iput-object v0, p0, Lcom/android/launcher3/widget/b;->componentName:Landroid/content/ComponentName;

    .line 48
    iget v0, p1, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->previewImage:I

    iput v0, p0, Lcom/android/launcher3/widget/b;->previewImage:I

    .line 49
    iget v0, p1, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->icon:I

    iput v0, p0, Lcom/android/launcher3/widget/b;->icon:I

    .line 51
    iget v0, p1, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->spanX:I

    iput v0, p0, Lcom/android/launcher3/widget/b;->spanX:I

    .line 52
    iget v0, p1, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->spanY:I

    iput v0, p0, Lcom/android/launcher3/widget/b;->spanY:I

    .line 53
    iget v0, p1, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->zf:I

    iput v0, p0, Lcom/android/launcher3/widget/b;->zf:I

    .line 54
    iget p1, p1, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->zg:I

    iput p1, p0, Lcom/android/launcher3/widget/b;->zg:I

    return-void
.end method


# virtual methods
.method public pG()Lcom/android/launcher3/widget/WidgetAddFlowHandler;
    .locals 2

    .line 58
    new-instance v0, Lcom/android/launcher3/widget/WidgetAddFlowHandler;

    iget-object v1, p0, Lcom/android/launcher3/widget/b;->aoC:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    invoke-direct {v0, v1}, Lcom/android/launcher3/widget/WidgetAddFlowHandler;-><init>(Landroid/appwidget/AppWidgetProviderInfo;)V

    return-object v0
.end method

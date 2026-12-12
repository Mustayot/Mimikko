.class public Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;
.super Lcom/android/launcher3/LauncherAppWidgetProviderInfo;
.source "MimikkoSpecLauncherAppWidgetProviderInfo.java"


# instance fields
.field public csA:I

.field private csz:Lcom/android/launcher3/i;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/launcher3/i;)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/launcher3/i;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 25
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;-><init>(Landroid/content/Context;Lcom/android/launcher3/i;)V

    .line 26
    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->csz:Lcom/android/launcher3/i;

    .line 27
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->csz:Lcom/android/launcher3/i;

    invoke-interface {p1}, Lcom/android/launcher3/i;->hT()I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->spanX:I

    .line 28
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->csz:Lcom/android/launcher3/i;

    invoke-interface {p1}, Lcom/android/launcher3/i;->hU()I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->spanY:I

    .line 29
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->csz:Lcom/android/launcher3/i;

    invoke-interface {p1}, Lcom/android/launcher3/i;->hV()I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->zf:I

    .line 30
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->csz:Lcom/android/launcher3/i;

    invoke-interface {p1}, Lcom/android/launcher3/i;->hW()I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->zg:I

    .line 31
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->csz:Lcom/android/launcher3/i;

    invoke-interface {p1}, Lcom/android/launcher3/i;->hY()I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->csA:I

    return-void
.end method


# virtual methods
.method public a(Landroid/content/pm/PackageManager;)Ljava/lang/String;
    .locals 3

    .line 50
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->Cs:Z

    if-eqz p1, :cond_0

    .line 51
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "WidgetProviderInfo("

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const-string p1, "WidgetProviderInfo provider:%s package:%s short:%s label:%s"

    const/4 v0, 0x3

    .line 53
    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    .line 54
    invoke-virtual {v2}, Landroid/content/ComponentName;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x2

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v2}, Landroid/content/ComponentName;->getShortClassName()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 53
    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public f(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 41
    iget p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->previewImage:I

    if-eqz p2, :cond_0

    .line 42
    iget p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->previewImage:I

    invoke-static {p1, p2}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getLabel(Landroid/content/pm/PackageManager;)Ljava/lang/String;
    .locals 0

    .line 36
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->csz:Lcom/android/launcher3/i;

    invoke-interface {p1}, Lcom/android/launcher3/i;->getLabel()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

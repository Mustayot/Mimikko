.class Lcom/mimikko/mimikkoui/launcher3/customization/c$2;
.super Ljava/lang/Object;
.source "MimikkoLauncherPresenter.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/app_widget_providers/IPluginCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/c;->a(Lcom/android/launcher3/aa;Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aiu:Lcom/android/launcher3/aa;

.field final synthetic clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

.field final synthetic clc:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;

.field final synthetic cld:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/c;Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;Lcom/android/launcher3/aa;)V
    .locals 0

    .line 334
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$2;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$2;->clc:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;

    iput-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$2;->cld:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;

    iput-object p4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$2;->aiu:Lcom/android/launcher3/aa;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Landroid/view/View;)V
    .locals 8

    .line 338
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$2;->clc:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->removeAllViews()V

    .line 339
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$2;->clc:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;

    invoke-virtual {v0, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->addView(Landroid/view/View;)V

    .line 340
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$2;->cld:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;

    iput-object p1, p2, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->csx:Ljava/lang/String;

    .line 341
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$2;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->a(Lcom/mimikko/mimikkoui/launcher3/customization/c;)Lcom/mimikko/mimikkoui/launcher3/customization/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->jz()Lcom/android/launcher3/model/j;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$2;->cld:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;

    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$2;->aiu:Lcom/android/launcher3/aa;

    iget-wide v2, p1, Lcom/android/launcher3/aa;->tH:J

    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$2;->aiu:Lcom/android/launcher3/aa;

    iget-wide v4, p1, Lcom/android/launcher3/aa;->tG:J

    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$2;->aiu:Lcom/android/launcher3/aa;

    iget v6, p1, Lcom/android/launcher3/aa;->tN:I

    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$2;->aiu:Lcom/android/launcher3/aa;

    iget v7, p1, Lcom/android/launcher3/aa;->tO:I

    invoke-virtual/range {v0 .. v7}, Lcom/android/launcher3/model/j;->d(Lcom/android/launcher3/aa;JJII)V

    return-void
.end method

.method public onCanceled()V
    .locals 2

    .line 348
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$2;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->a(Lcom/mimikko/mimikkoui/launcher3/customization/c;)Lcom/mimikko/mimikkoui/launcher3/customization/a;

    move-result-object v0

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$2;->clc:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Workspace;->E(Landroid/view/View;)V

    return-void
.end method

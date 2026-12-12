.class Lcom/android/launcher3/qsb/QsbWidgetHostView$1;
.super Ljava/lang/Object;
.source "QsbWidgetHostView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/qsb/QsbWidgetHostView;->onLayout(ZIIII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aiX:Lcom/android/launcher3/qsb/QsbWidgetHostView;


# direct methods
.method constructor <init>(Lcom/android/launcher3/qsb/QsbWidgetHostView;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/android/launcher3/qsb/QsbWidgetHostView$1;->aiX:Lcom/android/launcher3/qsb/QsbWidgetHostView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 65
    iget-object v0, p0, Lcom/android/launcher3/qsb/QsbWidgetHostView$1;->aiX:Lcom/android/launcher3/qsb/QsbWidgetHostView;

    new-instance v1, Landroid/widget/RemoteViews;

    iget-object v2, p0, Lcom/android/launcher3/qsb/QsbWidgetHostView$1;->aiX:Lcom/android/launcher3/qsb/QsbWidgetHostView;

    invoke-virtual {v2}, Lcom/android/launcher3/qsb/QsbWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Lcom/android/launcher3/qsb/QsbWidgetHostView;->updateAppWidget(Landroid/widget/RemoteViews;)V

    return-void
.end method

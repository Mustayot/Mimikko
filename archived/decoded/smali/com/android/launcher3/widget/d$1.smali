.class Lcom/android/launcher3/widget/d$1;
.super Ljava/lang/Object;
.source "WidgetHostViewLoader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/widget/d;->ty()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aoZ:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

.field final synthetic apa:Lcom/android/launcher3/widget/d;

.field final synthetic val$options:Landroid/os/Bundle;


# direct methods
.method constructor <init>(Lcom/android/launcher3/widget/d;Lcom/android/launcher3/LauncherAppWidgetProviderInfo;Landroid/os/Bundle;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/android/launcher3/widget/d$1;->apa:Lcom/android/launcher3/widget/d;

    iput-object p2, p0, Lcom/android/launcher3/widget/d$1;->aoZ:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    iput-object p3, p0, Lcom/android/launcher3/widget/d$1;->val$options:Landroid/os/Bundle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 102
    iget-object v0, p0, Lcom/android/launcher3/widget/d$1;->apa:Lcom/android/launcher3/widget/d;

    iget-object v1, p0, Lcom/android/launcher3/widget/d$1;->apa:Lcom/android/launcher3/widget/d;

    iget-object v1, v1, Lcom/android/launcher3/widget/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jx()Lcom/android/launcher3/ae;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/launcher3/ae;->allocateAppWidgetId()I

    move-result v1

    iput v1, v0, Lcom/android/launcher3/widget/d;->aoY:I

    .line 106
    iget-object v0, p0, Lcom/android/launcher3/widget/d$1;->apa:Lcom/android/launcher3/widget/d;

    iget-object v0, v0, Lcom/android/launcher3/widget/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v0}, Lcom/android/launcher3/compat/b;->am(Landroid/content/Context;)Lcom/android/launcher3/compat/b;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/widget/d$1;->apa:Lcom/android/launcher3/widget/d;

    iget v1, v1, Lcom/android/launcher3/widget/d;->aoY:I

    iget-object v2, p0, Lcom/android/launcher3/widget/d$1;->aoZ:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    iget-object v3, p0, Lcom/android/launcher3/widget/d$1;->val$options:Landroid/os/Bundle;

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/launcher3/compat/b;->a(ILandroid/appwidget/AppWidgetProviderInfo;Landroid/os/Bundle;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 110
    iget-object v0, p0, Lcom/android/launcher3/widget/d$1;->apa:Lcom/android/launcher3/widget/d;

    iget-object v0, v0, Lcom/android/launcher3/widget/d;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/launcher3/widget/d$1;->apa:Lcom/android/launcher3/widget/d;

    iget-object v1, v1, Lcom/android/launcher3/widget/d;->aoV:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

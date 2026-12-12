.class Lcom/android/launcher3/Launcher$36;
.super Ljava/lang/Object;
.source "Launcher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Launcher;->a(IILcom/android/launcher3/util/PendingRequestArgs;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AK:Lcom/android/launcher3/Launcher;

.field final synthetic Bs:I

.field final synthetic Bt:Lcom/android/launcher3/util/PendingRequestArgs;

.field final synthetic Bv:Landroid/appwidget/AppWidgetHostView;

.field final synthetic val$resultCode:I


# direct methods
.method constructor <init>(Lcom/android/launcher3/Launcher;ILcom/android/launcher3/util/PendingRequestArgs;Landroid/appwidget/AppWidgetHostView;I)V
    .locals 0

    .line 968
    iput-object p1, p0, Lcom/android/launcher3/Launcher$36;->AK:Lcom/android/launcher3/Launcher;

    iput p2, p0, Lcom/android/launcher3/Launcher$36;->Bs:I

    iput-object p3, p0, Lcom/android/launcher3/Launcher$36;->Bt:Lcom/android/launcher3/util/PendingRequestArgs;

    iput-object p4, p0, Lcom/android/launcher3/Launcher$36;->Bv:Landroid/appwidget/AppWidgetHostView;

    iput p5, p0, Lcom/android/launcher3/Launcher$36;->val$resultCode:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 971
    iget-object v0, p0, Lcom/android/launcher3/Launcher$36;->AK:Lcom/android/launcher3/Launcher;

    iget v1, p0, Lcom/android/launcher3/Launcher$36;->Bs:I

    iget-object v2, p0, Lcom/android/launcher3/Launcher$36;->Bt:Lcom/android/launcher3/util/PendingRequestArgs;

    iget-object v3, p0, Lcom/android/launcher3/Launcher$36;->Bv:Landroid/appwidget/AppWidgetHostView;

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/android/launcher3/Launcher;->a(ILcom/android/launcher3/aa;Landroid/appwidget/AppWidgetHostView;Lcom/android/launcher3/LauncherAppWidgetProviderInfo;)V

    .line 972
    iget-object v0, p0, Lcom/android/launcher3/Launcher$36;->AK:Lcom/android/launcher3/Launcher;

    iget v1, p0, Lcom/android/launcher3/Launcher$36;->val$resultCode:I

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v4}, Lcom/android/launcher3/Launcher;->a(ZILjava/lang/Runnable;)V

    return-void
.end method

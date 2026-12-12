.class Lcom/android/launcher3/widget/d$2;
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


# direct methods
.method constructor <init>(Lcom/android/launcher3/widget/d;Lcom/android/launcher3/LauncherAppWidgetProviderInfo;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lcom/android/launcher3/widget/d$2;->apa:Lcom/android/launcher3/widget/d;

    iput-object p2, p0, Lcom/android/launcher3/widget/d$2;->aoZ:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 121
    iget-object v0, p0, Lcom/android/launcher3/widget/d$2;->apa:Lcom/android/launcher3/widget/d;

    iget v0, v0, Lcom/android/launcher3/widget/d;->aoY:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return-void

    .line 124
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/widget/d$2;->apa:Lcom/android/launcher3/widget/d;

    iget-object v0, v0, Lcom/android/launcher3/widget/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jx()Lcom/android/launcher3/ae;

    move-result-object v0

    iget-object v2, p0, Lcom/android/launcher3/widget/d$2;->apa:Lcom/android/launcher3/widget/d;

    iget-object v2, v2, Lcom/android/launcher3/widget/d;->pD:Lcom/android/launcher3/Launcher;

    iget-object v3, p0, Lcom/android/launcher3/widget/d$2;->apa:Lcom/android/launcher3/widget/d;

    iget v3, v3, Lcom/android/launcher3/widget/d;->aoY:I

    iget-object v4, p0, Lcom/android/launcher3/widget/d$2;->aoZ:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    invoke-virtual {v0, v2, v3, v4}, Lcom/android/launcher3/ae;->a(Landroid/content/Context;ILcom/android/launcher3/LauncherAppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object v0

    .line 126
    iget-object v2, p0, Lcom/android/launcher3/widget/d$2;->apa:Lcom/android/launcher3/widget/d;

    iget-object v2, v2, Lcom/android/launcher3/widget/d;->aoX:Lcom/android/launcher3/widget/b;

    iput-object v0, v2, Lcom/android/launcher3/widget/b;->aoD:Landroid/appwidget/AppWidgetHostView;

    .line 129
    iget-object v2, p0, Lcom/android/launcher3/widget/d$2;->apa:Lcom/android/launcher3/widget/d;

    iput v1, v2, Lcom/android/launcher3/widget/d;->aoY:I

    const/4 v1, 0x4

    .line 131
    invoke-virtual {v0, v1}, Landroid/appwidget/AppWidgetHostView;->setVisibility(I)V

    .line 132
    iget-object v1, p0, Lcom/android/launcher3/widget/d$2;->apa:Lcom/android/launcher3/widget/d;

    iget-object v1, v1, Lcom/android/launcher3/widget/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v1

    iget-object v2, p0, Lcom/android/launcher3/widget/d$2;->apa:Lcom/android/launcher3/widget/d;

    iget-object v2, v2, Lcom/android/launcher3/widget/d;->aoX:Lcom/android/launcher3/widget/b;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/aa;ZZ)[I

    move-result-object v1

    .line 135
    new-instance v2, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;

    aget v5, v1, v4

    aget v1, v1, v3

    invoke-direct {v2, v5, v1}, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;-><init>(II)V

    .line 137
    iput v4, v2, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->y:I

    iput v4, v2, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->x:I

    .line 138
    iput-boolean v3, v2, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->VK:Z

    .line 139
    invoke-virtual {v0, v2}, Landroid/appwidget/AppWidgetHostView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    iget-object v1, p0, Lcom/android/launcher3/widget/d$2;->apa:Lcom/android/launcher3/widget/d;

    iget-object v1, v1, Lcom/android/launcher3/widget/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/launcher3/dragndrop/DragLayer;->addView(Landroid/view/View;)V

    .line 144
    iget-object v0, p0, Lcom/android/launcher3/widget/d$2;->apa:Lcom/android/launcher3/widget/d;

    iget-object v0, v0, Lcom/android/launcher3/widget/d;->mView:Landroid/view/View;

    iget-object v1, p0, Lcom/android/launcher3/widget/d$2;->apa:Lcom/android/launcher3/widget/d;

    iget-object v1, v1, Lcom/android/launcher3/widget/d;->aoX:Lcom/android/launcher3/widget/b;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-void
.end method

.class public Lcom/android/launcher3/widget/d;
.super Ljava/lang/Object;
.source "WidgetHostViewLoader.java"

# interfaces
.implements Lcom/android/launcher3/dragndrop/b$a;


# static fields
.field private static final LOGD:Z = false

.field private static final TAG:Ljava/lang/String; = "WidgetHostViewLoader"


# instance fields
.field aoV:Ljava/lang/Runnable;

.field private aoW:Ljava/lang/Runnable;

.field final aoX:Lcom/android/launcher3/widget/b;

.field aoY:I

.field mHandler:Landroid/os/Handler;

.field final mView:Landroid/view/View;

.field pD:Lcom/android/launcher3/Launcher;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/Launcher;Landroid/view/View;)V
    .locals 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-object v0, p0, Lcom/android/launcher3/widget/d;->aoV:Ljava/lang/Runnable;

    .line 28
    iput-object v0, p0, Lcom/android/launcher3/widget/d;->aoW:Ljava/lang/Runnable;

    const/4 v0, -0x1

    .line 39
    iput v0, p0, Lcom/android/launcher3/widget/d;->aoY:I

    .line 42
    iput-object p1, p0, Lcom/android/launcher3/widget/d;->pD:Lcom/android/launcher3/Launcher;

    .line 43
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/widget/d;->mHandler:Landroid/os/Handler;

    .line 44
    iput-object p2, p0, Lcom/android/launcher3/widget/d;->mView:Landroid/view/View;

    .line 45
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/widget/b;

    iput-object p1, p0, Lcom/android/launcher3/widget/d;->aoX:Lcom/android/launcher3/widget/b;

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/android/launcher3/widget/b;)Landroid/os/Bundle;
    .locals 4

    .line 156
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 157
    iget v1, p1, Lcom/android/launcher3/widget/b;->spanX:I

    iget v2, p1, Lcom/android/launcher3/widget/b;->spanY:I

    invoke-static {p0, v1, v2, v0}, Lcom/android/launcher3/AppWidgetResizeFrame;->a(Landroid/content/Context;IILandroid/graphics/Rect;)Landroid/graphics/Rect;

    .line 158
    iget-object p1, p1, Lcom/android/launcher3/widget/b;->componentName:Landroid/content/ComponentName;

    const/4 v1, 0x0

    invoke-static {p0, p1, v1}, Landroid/appwidget/AppWidgetHostView;->getDefaultPaddingForWidget(Landroid/content/Context;Landroid/content/ComponentName;Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object p1

    .line 161
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 162
    iget v1, p1, Landroid/graphics/Rect;->left:I

    iget v2, p1, Landroid/graphics/Rect;->right:I

    add-int/2addr v1, v2

    int-to-float v1, v1

    div-float/2addr v1, p0

    float-to-int v1, v1

    .line 163
    iget v2, p1, Landroid/graphics/Rect;->top:I

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v2, p1

    int-to-float p1, v2

    div-float/2addr p1, p0

    float-to-int p0, p1

    .line 165
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "appWidgetMinWidth"

    .line 166
    iget v3, v0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v3, v1

    invoke-virtual {p1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v2, "appWidgetMinHeight"

    .line 168
    iget v3, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v3, p0

    invoke-virtual {p1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v2, "appWidgetMaxWidth"

    .line 170
    iget v3, v0, Landroid/graphics/Rect;->right:I

    sub-int/2addr v3, v1

    invoke-virtual {p1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "appWidgetMaxHeight"

    .line 172
    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v0, p0

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object p1
.end method

.method private ty()Z
    .locals 4

    .line 86
    iget-object v0, p0, Lcom/android/launcher3/widget/d;->aoX:Lcom/android/launcher3/widget/b;

    iget-object v0, v0, Lcom/android/launcher3/widget/b;->aoC:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    .line 88
    iget-boolean v1, v0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->Cs:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 91
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/widget/d;->pD:Lcom/android/launcher3/Launcher;

    iget-object v3, p0, Lcom/android/launcher3/widget/d;->aoX:Lcom/android/launcher3/widget/b;

    invoke-static {v1, v3}, Lcom/android/launcher3/widget/d;->a(Landroid/content/Context;Lcom/android/launcher3/widget/b;)Landroid/os/Bundle;

    move-result-object v1

    .line 94
    iget-object v3, p0, Lcom/android/launcher3/widget/d;->aoX:Lcom/android/launcher3/widget/b;

    invoke-virtual {v3}, Lcom/android/launcher3/widget/b;->pG()Lcom/android/launcher3/widget/WidgetAddFlowHandler;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/launcher3/widget/WidgetAddFlowHandler;->pH()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 95
    iget-object v0, p0, Lcom/android/launcher3/widget/d;->aoX:Lcom/android/launcher3/widget/b;

    iput-object v1, v0, Lcom/android/launcher3/widget/b;->aoE:Landroid/os/Bundle;

    return v2

    .line 99
    :cond_1
    new-instance v2, Lcom/android/launcher3/widget/d$1;

    invoke-direct {v2, p0, v0, v1}, Lcom/android/launcher3/widget/d$1;-><init>(Lcom/android/launcher3/widget/d;Lcom/android/launcher3/LauncherAppWidgetProviderInfo;Landroid/os/Bundle;)V

    iput-object v2, p0, Lcom/android/launcher3/widget/d;->aoW:Ljava/lang/Runnable;

    .line 115
    new-instance v1, Lcom/android/launcher3/widget/d$2;

    invoke-direct {v1, p0, v0}, Lcom/android/launcher3/widget/d$2;-><init>(Lcom/android/launcher3/widget/d;Lcom/android/launcher3/LauncherAppWidgetProviderInfo;)V

    iput-object v1, p0, Lcom/android/launcher3/widget/d;->aoV:Ljava/lang/Runnable;

    .line 151
    iget-object v0, p0, Lcom/android/launcher3/widget/d;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/launcher3/widget/d;->aoW:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public a(Lcom/android/launcher3/m$a;Lcom/android/launcher3/dragndrop/d;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Lcom/android/launcher3/widget/d;->ty()Z

    return-void
.end method

.method public hk()V
    .locals 3

    .line 60
    iget-object v0, p0, Lcom/android/launcher3/widget/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jC()Lcom/android/launcher3/dragndrop/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/launcher3/dragndrop/b;->b(Lcom/android/launcher3/dragndrop/b$a;)V

    .line 62
    iget-object v0, p0, Lcom/android/launcher3/widget/d;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/launcher3/widget/d;->aoW:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 63
    iget-object v0, p0, Lcom/android/launcher3/widget/d;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/launcher3/widget/d;->aoV:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 66
    iget v0, p0, Lcom/android/launcher3/widget/d;->aoY:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 67
    iget-object v0, p0, Lcom/android/launcher3/widget/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jx()Lcom/android/launcher3/ae;

    move-result-object v0

    iget v2, p0, Lcom/android/launcher3/widget/d;->aoY:I

    invoke-virtual {v0, v2}, Lcom/android/launcher3/ae;->deleteAppWidgetId(I)V

    .line 68
    iput v1, p0, Lcom/android/launcher3/widget/d;->aoY:I

    .line 72
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/widget/d;->aoX:Lcom/android/launcher3/widget/b;

    iget-object v0, v0, Lcom/android/launcher3/widget/b;->aoD:Landroid/appwidget/AppWidgetHostView;

    if-eqz v0, :cond_1

    .line 76
    iget-object v0, p0, Lcom/android/launcher3/widget/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/widget/d;->aoX:Lcom/android/launcher3/widget/b;

    iget-object v1, v1, Lcom/android/launcher3/widget/b;->aoD:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/dragndrop/DragLayer;->removeView(Landroid/view/View;)V

    .line 77
    iget-object v0, p0, Lcom/android/launcher3/widget/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jx()Lcom/android/launcher3/ae;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/widget/d;->aoX:Lcom/android/launcher3/widget/b;

    iget-object v1, v1, Lcom/android/launcher3/widget/b;->aoD:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v1}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ae;->deleteAppWidgetId(I)V

    .line 78
    iget-object v0, p0, Lcom/android/launcher3/widget/d;->aoX:Lcom/android/launcher3/widget/b;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/android/launcher3/widget/b;->aoD:Landroid/appwidget/AppWidgetHostView;

    :cond_1
    return-void
.end method

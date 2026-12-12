.class public Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;
.super Landroid/app/Fragment;
.source "QsbContainerView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/qsb/QsbContainerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "QsbFragment"
.end annotation


# static fields
.field private static final aiQ:I = 0x1

.field private static final aiR:Ljava/lang/String; = "qsb_widget_id"


# instance fields
.field private aiS:Lcom/android/launcher3/qsb/QsbContainerView$a;

.field private aiT:Landroid/appwidget/AppWidgetProviderInfo;

.field private aiU:Lcom/android/launcher3/qsb/QsbWidgetHostView;

.field private aiV:Landroid/widget/FrameLayout;

.field private mOrientation:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 74
    invoke-direct {p0}, Landroid/app/Fragment;-><init>()V

    return-void
.end method

.method private by(I)V
    .locals 2

    .line 183
    invoke-virtual {p0}, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/bf;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "qsb_widget_id"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private c(Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 9

    .line 114
    invoke-virtual {p0}, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 115
    invoke-static {v0}, Lcom/android/launcher3/qsb/QsbContainerView;->aL(Landroid/content/Context;)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v1

    iput-object v1, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->aiT:Landroid/appwidget/AppWidgetProviderInfo;

    .line 116
    iget-object v1, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->aiT:Landroid/appwidget/AppWidgetProviderInfo;

    if-nez v1, :cond_0

    .line 118
    invoke-static {p1}, Lcom/android/launcher3/qsb/QsbWidgetHostView;->d(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 121
    :cond_0
    invoke-static {v0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v1

    .line 122
    invoke-static {v0}, Lcom/android/launcher3/ad;->U(Landroid/content/Context;)Lcom/android/launcher3/y;

    move-result-object v2

    .line 124
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 125
    iget v2, v2, Lcom/android/launcher3/y;->numColumns:I

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-static {v0, v2, v5, v4}, Lcom/android/launcher3/AppWidgetResizeFrame;->a(Landroid/content/Context;IILandroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v2

    const-string v4, "appWidgetMinWidth"

    .line 126
    iget v6, v2, Landroid/graphics/Rect;->left:I

    invoke-virtual {v3, v4, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v4, "appWidgetMinHeight"

    .line 127
    iget v6, v2, Landroid/graphics/Rect;->top:I

    invoke-virtual {v3, v4, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v4, "appWidgetMaxWidth"

    .line 128
    iget v6, v2, Landroid/graphics/Rect;->right:I

    invoke-virtual {v3, v4, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v4, "appWidgetMaxHeight"

    .line 129
    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v3, v4, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 131
    invoke-static {v0}, Lcom/android/launcher3/bf;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v4, "qsb_widget_id"

    const/4 v6, -0x1

    invoke-interface {v2, v4, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 132
    invoke-virtual {v1, v2}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v4

    const/4 v7, 0x0

    if-eqz v4, :cond_1

    .line 133
    iget-object v4, v4, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    iget-object v8, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->aiT:Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v8, v8, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    .line 134
    invoke-virtual {v4, v8}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    :cond_1
    const/4 v5, 0x0

    :goto_0
    if-nez v5, :cond_6

    if-le v2, v6, :cond_2

    .line 140
    iget-object v4, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->aiS:Lcom/android/launcher3/qsb/QsbContainerView$a;

    invoke-virtual {v4}, Lcom/android/launcher3/qsb/QsbContainerView$a;->deleteHost()V

    .line 143
    :cond_2
    iget-object v4, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->aiS:Lcom/android/launcher3/qsb/QsbContainerView$a;

    invoke-virtual {v4}, Lcom/android/launcher3/qsb/QsbContainerView$a;->allocateAppWidgetId()I

    move-result v4

    .line 144
    sget-boolean v5, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v5, :cond_3

    .line 145
    iget-object v5, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->aiT:Landroid/appwidget/AppWidgetProviderInfo;

    .line 146
    invoke-virtual {v5}, Landroid/appwidget/AppWidgetProviderInfo;->getProfile()Landroid/os/UserHandle;

    move-result-object v5

    iget-object v8, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->aiT:Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v8, v8, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    .line 145
    invoke-virtual {v1, v4, v5, v8, v3}, Landroid/appwidget/AppWidgetManager;->bindAppWidgetIdIfAllowed(ILandroid/os/UserHandle;Landroid/content/ComponentName;Landroid/os/Bundle;)Z

    move-result v1

    :goto_1
    move v5, v1

    goto :goto_2

    .line 148
    :cond_3
    iget-object v5, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->aiT:Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v5, v5, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v1, v4, v5}, Landroid/appwidget/AppWidgetManager;->bindAppWidgetIdIfAllowed(ILandroid/content/ComponentName;)Z

    move-result v1

    goto :goto_1

    :goto_2
    if-nez v5, :cond_4

    .line 152
    iget-object v1, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->aiS:Lcom/android/launcher3/qsb/QsbContainerView$a;

    invoke-virtual {v1, v4}, Lcom/android/launcher3/qsb/QsbContainerView$a;->deleteAppWidgetId(I)V

    const/4 v4, -0x1

    :cond_4
    if-eq v2, v4, :cond_5

    .line 157
    invoke-direct {p0, v4}, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->by(I)V

    :cond_5
    move v2, v4

    :cond_6
    if-eqz v5, :cond_8

    .line 162
    iget-object p1, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->aiS:Lcom/android/launcher3/qsb/QsbContainerView$a;

    iget-object v1, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->aiT:Landroid/appwidget/AppWidgetProviderInfo;

    invoke-virtual {p1, v0, v2, v1}, Lcom/android/launcher3/qsb/QsbContainerView$a;->createView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/qsb/QsbWidgetHostView;

    iput-object p1, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->aiU:Lcom/android/launcher3/qsb/QsbWidgetHostView;

    .line 163
    iget-object p1, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->aiU:Lcom/android/launcher3/qsb/QsbWidgetHostView;

    sget v1, Lcom/android/launcher3/ba$j;->qsb_widget:I

    invoke-virtual {p1, v1}, Lcom/android/launcher3/qsb/QsbWidgetHostView;->setId(I)V

    .line 165
    invoke-static {v0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object p1

    .line 166
    invoke-virtual {p1, v2}, Landroid/appwidget/AppWidgetManager;->getAppWidgetOptions(I)Landroid/os/Bundle;

    move-result-object p1

    .line 165
    invoke-static {p1, v3}, Lcom/android/launcher3/bf;->a(Landroid/os/Bundle;Landroid/os/Bundle;)Z

    move-result p1

    if-nez p1, :cond_7

    .line 167
    iget-object p1, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->aiU:Lcom/android/launcher3/qsb/QsbWidgetHostView;

    invoke-virtual {p1, v3}, Lcom/android/launcher3/qsb/QsbWidgetHostView;->updateAppWidgetOptions(Landroid/os/Bundle;)V

    .line 169
    :cond_7
    iget-object p1, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->aiU:Lcom/android/launcher3/qsb/QsbWidgetHostView;

    invoke-virtual {p1, v7, v7, v7, v7}, Lcom/android/launcher3/qsb/QsbWidgetHostView;->setPadding(IIII)V

    .line 170
    iget-object p1, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->aiS:Lcom/android/launcher3/qsb/QsbContainerView$a;

    invoke-virtual {p1}, Lcom/android/launcher3/qsb/QsbContainerView$a;->startListening()V

    .line 171
    iget-object p1, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->aiU:Lcom/android/launcher3/qsb/QsbWidgetHostView;

    return-object p1

    .line 175
    :cond_8
    invoke-static {p1}, Lcom/android/launcher3/qsb/QsbWidgetHostView;->d(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 176
    sget v0, Lcom/android/launcher3/ba$j;->btn_qsb_setup:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 177
    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    .line 178
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method private sm()V
    .locals 0

    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    const-string p2, "appWidgetId"

    .line 200
    invoke-virtual {p3, p2, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->by(I)V

    .line 201
    invoke-direct {p0}, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->sm()V

    goto :goto_0

    .line 203
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->aiS:Lcom/android/launcher3/qsb/QsbContainerView$a;

    invoke-virtual {p1}, Lcom/android/launcher3/qsb/QsbContainerView$a;->deleteHost()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 189
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.appwidget.action.APPWIDGET_BIND"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "appWidgetId"

    .line 191
    iget-object v1, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->aiS:Lcom/android/launcher3/qsb/QsbContainerView$a;

    invoke-virtual {v1}, Lcom/android/launcher3/qsb/QsbContainerView$a;->allocateAppWidgetId()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v0, "appWidgetProvider"

    .line 192
    iget-object v1, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->aiT:Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v1, v1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 v0, 0x1

    .line 193
    invoke-virtual {p0, p1, v0}, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 89
    invoke-super {p0, p1}, Landroid/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 90
    new-instance p1, Lcom/android/launcher3/qsb/QsbContainerView$a;

    invoke-virtual {p0}, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/android/launcher3/qsb/QsbContainerView$a;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->aiS:Lcom/android/launcher3/qsb/QsbContainerView$a;

    .line 91
    sget-boolean p1, Lcom/android/launcher3/bf;->Jt:Z

    if-eqz p1, :cond_0

    .line 92
    invoke-virtual {p0}, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    iput p1, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->mOrientation:I

    goto :goto_0

    .line 94
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    iput p1, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->mOrientation:I

    :goto_0
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    .line 104
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->getActivity()Landroid/app/Activity;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->aiV:Landroid/widget/FrameLayout;

    .line 110
    iget-object p1, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->aiV:Landroid/widget/FrameLayout;

    return-object p1
.end method

.method public onDestroy()V
    .locals 1

    .line 218
    iget-object v0, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->aiS:Lcom/android/launcher3/qsb/QsbContainerView$a;

    invoke-virtual {v0}, Lcom/android/launcher3/qsb/QsbContainerView$a;->stopListening()V

    .line 219
    invoke-super {p0}, Landroid/app/Fragment;->onDestroy()V

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 210
    invoke-super {p0}, Landroid/app/Fragment;->onResume()V

    .line 211
    iget-object v0, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->aiU:Lcom/android/launcher3/qsb/QsbWidgetHostView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->aiU:Lcom/android/launcher3/qsb/QsbWidgetHostView;

    iget v1, p0, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->mOrientation:I

    invoke-virtual {v0, v1}, Lcom/android/launcher3/qsb/QsbWidgetHostView;->ab(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 212
    invoke-direct {p0}, Lcom/android/launcher3/qsb/QsbContainerView$QsbFragment;->sm()V

    :cond_0
    return-void
.end method

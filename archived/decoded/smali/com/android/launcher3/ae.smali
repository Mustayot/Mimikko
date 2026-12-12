.class public Lcom/android/launcher3/ae;
.super Landroid/appwidget/AppWidgetHost;
.source "LauncherAppWidgetHost.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/ae$a;
    }
.end annotation


# static fields
.field public static final BL:I = 0x400


# instance fields
.field private final BM:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/ae$a;",
            ">;"
        }
    .end annotation
.end field

.field private final BN:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/launcher3/LauncherAppWidgetHostView;",
            ">;"
        }
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/16 v0, 0x400

    .line 53
    invoke-direct {p0, p1, v0}, Landroid/appwidget/AppWidgetHost;-><init>(Landroid/content/Context;I)V

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/ae;->BM:Ljava/util/ArrayList;

    .line 48
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/ae;->BN:Landroid/util/SparseArray;

    .line 54
    iput-object p1, p0, Lcom/android/launcher3/ae;->mContext:Landroid/content/Context;

    return-void
.end method

.method private a(Lcom/android/launcher3/BaseActivity;I)V
    .locals 2

    .line 232
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/android/launcher3/ae$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/launcher3/ae$1;-><init>(Lcom/android/launcher3/ae;Lcom/android/launcher3/BaseActivity;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;ILcom/android/launcher3/LauncherAppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;
    .locals 1

    .line 121
    iget-boolean v0, p3, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->Cs:Z

    if-eqz v0, :cond_0

    .line 122
    new-instance p2, Lcom/android/launcher3/LauncherAppWidgetHostView;

    invoke-direct {p2, p1}, Lcom/android/launcher3/LauncherAppWidgetHostView;-><init>(Landroid/content/Context;)V

    const-string v0, "layout_inflater"

    .line 124
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    .line 125
    iget v0, p3, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->initialLayout:I

    invoke-virtual {p1, v0, p2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    const/4 p1, 0x0

    .line 126
    invoke-virtual {p2, p1, p3}, Lcom/android/launcher3/LauncherAppWidgetHostView;->setAppWidget(ILandroid/appwidget/AppWidgetProviderInfo;)V

    .line 127
    invoke-virtual {p2}, Lcom/android/launcher3/LauncherAppWidgetHostView;->kF()V

    return-object p2

    .line 131
    :cond_0
    :try_start_0
    invoke-super {p0, p1, p2, p3}, Landroid/appwidget/AppWidgetHost;->createView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 133
    invoke-static {p1}, Lcom/android/launcher3/bf;->b(Ljava/lang/Exception;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 140
    iget-object p1, p0, Lcom/android/launcher3/ae;->BN:Landroid/util/SparseArray;

    invoke-virtual {p1, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/LauncherAppWidgetHostView;

    if-nez p1, :cond_1

    .line 142
    iget-object p1, p0, Lcom/android/launcher3/ae;->mContext:Landroid/content/Context;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/launcher3/ae;->a(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Lcom/android/launcher3/LauncherAppWidgetHostView;

    move-result-object p1

    .line 144
    :cond_1
    invoke-virtual {p1, p2, p3}, Lcom/android/launcher3/LauncherAppWidgetHostView;->setAppWidget(ILandroid/appwidget/AppWidgetProviderInfo;)V

    .line 145
    invoke-virtual {p1}, Lcom/android/launcher3/LauncherAppWidgetHostView;->kH()V

    return-object p1

    .line 134
    :cond_2
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method protected a(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Lcom/android/launcher3/LauncherAppWidgetHostView;
    .locals 0

    .line 60
    new-instance p3, Lcom/android/launcher3/LauncherAppWidgetHostView;

    invoke-direct {p3, p1}, Lcom/android/launcher3/LauncherAppWidgetHostView;-><init>(Landroid/content/Context;)V

    .line 61
    iget-object p1, p0, Lcom/android/launcher3/ae;->BN:Landroid/util/SparseArray;

    invoke-virtual {p1, p2, p3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-object p3
.end method

.method public a(Lcom/android/launcher3/BaseActivity;IILcom/android/launcher3/LauncherAppWidgetProviderInfo;)V
    .locals 7

    .line 215
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_0

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v5, p3

    .line 217
    :try_start_0
    invoke-virtual/range {v1 .. v6}, Lcom/android/launcher3/ae;->startAppWidgetConfigureActivityForResult(Landroid/app/Activity;IIILandroid/os/Bundle;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 219
    :catch_0
    sget p2, Lcom/android/launcher3/ba$q;->activity_not_found:I

    const/4 p4, 0x0

    invoke-static {p1, p2, p4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    .line 220
    invoke-direct {p0, p1, p3}, Lcom/android/launcher3/ae;->a(Lcom/android/launcher3/BaseActivity;I)V

    goto :goto_0

    :cond_0
    if-eqz p4, :cond_1

    .line 223
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.appwidget.action.APPWIDGET_CONFIGURE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 224
    iget-object p4, p4, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->configure:Landroid/content/ComponentName;

    invoke-virtual {v0, p4}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const-string p4, "appWidgetId"

    .line 225
    invoke-virtual {v0, p4, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 226
    invoke-static {p1, v0, p3}, Lcom/android/launcher3/bf;->b(Landroid/app/Activity;Landroid/content/Intent;I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public a(Lcom/android/launcher3/BaseActivity;ILandroid/appwidget/AppWidgetProviderInfo;I)V
    .locals 2

    .line 186
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_0

    .line 187
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.appwidget.action.APPWIDGET_BIND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "appWidgetId"

    .line 188
    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p2

    const-string v0, "appWidgetProvider"

    iget-object v1, p3, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    .line 189
    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object p2

    const-string v0, "appWidgetProviderProfile"

    .line 190
    invoke-virtual {p3}, Landroid/appwidget/AppWidgetProviderInfo;->getProfile()Landroid/os/UserHandle;

    move-result-object p3

    invoke-virtual {p2, v0, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object p2

    goto :goto_0

    .line 191
    :cond_0
    sget-boolean v0, Lcom/android/launcher3/bf;->Jw:Z

    if-eqz v0, :cond_1

    .line 192
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.appwidget.action.APPWIDGET_BIND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "appWidgetId"

    .line 193
    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p2, "appWidgetProvider"

    .line 194
    iget-object p3, p3, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v0, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 195
    iget-object p2, p0, Lcom/android/launcher3/ae;->mContext:Landroid/content/Context;

    invoke-static {p2}, Lcom/android/launcher3/compat/b;->am(Landroid/content/Context;)Lcom/android/launcher3/compat/b;

    move-result-object p2

    const/4 p3, 0x0

    .line 196
    invoke-virtual {p2, p3}, Lcom/android/launcher3/compat/b;->a(Lcom/android/launcher3/LauncherAppWidgetProviderInfo;)Lcom/android/launcher3/compat/r;

    move-result-object p2

    const-string p3, "appWidgetProviderProfile"

    .line 197
    invoke-virtual {p2, v0, p3}, Lcom/android/launcher3/compat/r;->a(Landroid/content/Intent;Ljava/lang/String;)V

    move-object p2, v0

    .line 204
    :goto_0
    invoke-virtual {p1, p2, p4}, Lcom/android/launcher3/BaseActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    .line 199
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Not Support below 4.4"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Lcom/android/launcher3/ae$a;)V
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/android/launcher3/ae;->BM:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public allocateAppWidgetId()I
    .locals 1

    .line 99
    invoke-super {p0}, Landroid/appwidget/AppWidgetHost;->allocateAppWidgetId()I

    move-result v0

    return v0
.end method

.method public b(Lcom/android/launcher3/ae$a;)V
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/android/launcher3/ae;->BM:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method protected clearViews()V
    .locals 1

    .line 172
    invoke-super {p0}, Landroid/appwidget/AppWidgetHost;->clearViews()V

    .line 173
    iget-object v0, p0, Lcom/android/launcher3/ae;->BN:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    return-void
.end method

.method public deleteAppWidgetId(I)V
    .locals 1

    .line 166
    invoke-super {p0, p1}, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V

    .line 167
    iget-object v0, p0, Lcom/android/launcher3/ae;->BN:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->remove(I)V

    return-void
.end method

.method protected synthetic onCreateView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;
    .locals 0

    .line 43
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/launcher3/ae;->a(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Lcom/android/launcher3/LauncherAppWidgetHostView;

    move-result-object p1

    return-object p1
.end method

.method protected onProviderChanged(ILandroid/appwidget/AppWidgetProviderInfo;)V
    .locals 1

    .line 156
    iget-object v0, p0, Lcom/android/launcher3/ae;->mContext:Landroid/content/Context;

    invoke-static {v0, p2}, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->a(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;)Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    move-result-object p2

    .line 158
    invoke-super {p0, p1, p2}, Landroid/appwidget/AppWidgetHost;->onProviderChanged(ILandroid/appwidget/AppWidgetProviderInfo;)V

    .line 161
    iget-object p1, p0, Lcom/android/launcher3/ae;->mContext:Landroid/content/Context;

    invoke-virtual {p2, p1}, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->W(Landroid/content/Context;)V

    return-void
.end method

.method protected onProvidersChanged()V
    .locals 2

    .line 112
    iget-object v0, p0, Lcom/android/launcher3/ae;->BM:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 113
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/launcher3/ae;->BM:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/ae$a;

    .line 114
    invoke-interface {v1}, Lcom/android/launcher3/ae$a;->kf()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public startListening()V
    .locals 2

    .line 72
    :try_start_0
    invoke-super {p0}, Landroid/appwidget/AppWidgetHost;->startListening()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 74
    invoke-static {v0}, Lcom/android/launcher3/bf;->b(Ljava/lang/Exception;)Z

    move-result v1

    if-eqz v1, :cond_0

    :goto_0
    return-void

    .line 75
    :cond_0
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public stopListening()V
    .locals 0

    .line 90
    invoke-super {p0}, Landroid/appwidget/AppWidgetHost;->stopListening()V

    return-void
.end method

.class public Lcom/android/launcher3/widget/WidgetAddFlowHandler;
.super Ljava/lang/Object;
.source "WidgetAddFlowHandler.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/android/launcher3/widget/WidgetAddFlowHandler;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final aoI:Landroid/appwidget/AppWidgetProviderInfo;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 91
    new-instance v0, Lcom/android/launcher3/widget/WidgetAddFlowHandler$1;

    invoke-direct {v0}, Lcom/android/launcher3/widget/WidgetAddFlowHandler$1;-><init>()V

    sput-object v0, Lcom/android/launcher3/widget/WidgetAddFlowHandler;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Landroid/appwidget/AppWidgetProviderInfo;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/android/launcher3/widget/WidgetAddFlowHandler;->aoI:Landroid/appwidget/AppWidgetProviderInfo;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    sget-object v0, Landroid/appwidget/AppWidgetProviderInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/appwidget/AppWidgetProviderInfo;

    iput-object p1, p0, Lcom/android/launcher3/widget/WidgetAddFlowHandler;->aoI:Landroid/appwidget/AppWidgetProviderInfo;

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/Launcher;ILcom/android/launcher3/aa;I)Z
    .locals 1

    .line 74
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetAddFlowHandler;->pH()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 77
    :cond_0
    invoke-static {p2, p0, p3}, Lcom/android/launcher3/util/PendingRequestArgs;->a(ILcom/android/launcher3/widget/WidgetAddFlowHandler;Lcom/android/launcher3/aa;)Lcom/android/launcher3/util/PendingRequestArgs;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/util/PendingRequestArgs;)V

    .line 78
    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jx()Lcom/android/launcher3/ae;

    move-result-object p3

    .line 79
    invoke-virtual {p0, p1}, Lcom/android/launcher3/widget/WidgetAddFlowHandler;->aX(Landroid/content/Context;)Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    move-result-object v0

    .line 78
    invoke-virtual {p3, p1, p2, p4, v0}, Lcom/android/launcher3/ae;->a(Lcom/android/launcher3/BaseActivity;IILcom/android/launcher3/LauncherAppWidgetProviderInfo;)V

    const/4 p1, 0x1

    return p1
.end method

.method public a(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/af;I)Z
    .locals 1

    .line 65
    iget v0, p2, Lcom/android/launcher3/af;->Cl:I

    invoke-virtual {p0, p1, v0, p2, p3}, Lcom/android/launcher3/widget/WidgetAddFlowHandler;->a(Lcom/android/launcher3/Launcher;ILcom/android/launcher3/aa;I)Z

    move-result p1

    return p1
.end method

.method public aX(Landroid/content/Context;)Lcom/android/launcher3/LauncherAppWidgetProviderInfo;
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetAddFlowHandler;->aoI:Landroid/appwidget/AppWidgetProviderInfo;

    invoke-static {p1, v0}, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->a(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;)Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    move-result-object p1

    return-object p1
.end method

.method public b(Lcom/android/launcher3/Launcher;ILcom/android/launcher3/aa;I)V
    .locals 1

    .line 55
    invoke-static {p2, p0, p3}, Lcom/android/launcher3/util/PendingRequestArgs;->a(ILcom/android/launcher3/widget/WidgetAddFlowHandler;Lcom/android/launcher3/aa;)Lcom/android/launcher3/util/PendingRequestArgs;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/util/PendingRequestArgs;)V

    .line 56
    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jx()Lcom/android/launcher3/ae;

    move-result-object p3

    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetAddFlowHandler;->aoI:Landroid/appwidget/AppWidgetProviderInfo;

    .line 57
    invoke-virtual {p3, p1, p2, v0, p4}, Lcom/android/launcher3/ae;->a(Lcom/android/launcher3/BaseActivity;ILandroid/appwidget/AppWidgetProviderInfo;I)V

    return-void
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public pH()Z
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetAddFlowHandler;->aoI:Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v0, v0, Landroid/appwidget/AppWidgetProviderInfo;->configure:Landroid/content/ComponentName;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetAddFlowHandler;->aoI:Landroid/appwidget/AppWidgetProviderInfo;

    invoke-virtual {v0, p1, p2}, Landroid/appwidget/AppWidgetProviderInfo;->writeToParcel(Landroid/os/Parcel;I)V

    return-void
.end method

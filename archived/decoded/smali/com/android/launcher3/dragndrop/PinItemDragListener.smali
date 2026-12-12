.class public Lcom/android/launcher3/dragndrop/PinItemDragListener;
.super Lcom/android/launcher3/dragndrop/a;
.source "PinItemDragListener.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation build Landroid/annotation/TargetApi;
    value = 0x1a
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/android/launcher3/dragndrop/PinItemDragListener;",
            ">;"
        }
    .end annotation
.end field

.field public static final Uz:Ljava/lang/String; = "pin_item_drag_listener"


# instance fields
.field private final Ur:Landroid/content/pm/LauncherApps$PinItemRequest;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 148
    new-instance v0, Lcom/android/launcher3/dragndrop/PinItemDragListener$2;

    invoke-direct {v0}, Lcom/android/launcher3/dragndrop/PinItemDragListener$2;-><init>()V

    sput-object v0, Lcom/android/launcher3/dragndrop/PinItemDragListener;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Landroid/content/pm/LauncherApps$PinItemRequest;Landroid/graphics/Rect;II)V
    .locals 0

    .line 57
    invoke-direct {p0, p2, p3, p4}, Lcom/android/launcher3/dragndrop/a;-><init>(Landroid/graphics/Rect;II)V

    .line 58
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/PinItemDragListener;->Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 62
    invoke-direct {p0, p1}, Lcom/android/launcher3/dragndrop/a;-><init>(Landroid/os/Parcel;)V

    .line 63
    sget-object v0, Landroid/content/pm/LauncherApps$PinItemRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/pm/LauncherApps$PinItemRequest;

    iput-object p1, p0, Lcom/android/launcher3/dragndrop/PinItemDragListener;->Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/android/launcher3/dragndrop/PinItemDragListener$1;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/android/launcher3/dragndrop/PinItemDragListener;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public static a(Landroid/content/pm/LauncherApps$PinItemRequest;)Landroid/widget/RemoteViews;
    .locals 1

    .line 122
    invoke-virtual {p0}, Landroid/content/pm/LauncherApps$PinItemRequest;->getExtras()Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string v0, "appWidgetPreview"

    .line 124
    invoke-virtual {p0, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Landroid/widget/RemoteViews;

    if-eqz v0, :cond_0

    const-string v0, "appWidgetPreview"

    .line 125
    invoke-virtual {p0, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/RemoteViews;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static a(Lcom/android/launcher3/Launcher;Landroid/content/Intent;)Z
    .locals 3

    .line 131
    sget-boolean v0, Lcom/android/launcher3/bf;->Jq:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    if-eqz p1, :cond_3

    const-string v0, "android.intent.action.MAIN"

    .line 134
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "pin_item_drag_listener"

    .line 137
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    .line 138
    instance-of v0, p1, Lcom/android/launcher3/dragndrop/PinItemDragListener;

    if-eqz v0, :cond_2

    .line 139
    check-cast p1, Lcom/android/launcher3/dragndrop/PinItemDragListener;

    .line 140
    invoke-virtual {p1, p0}, Lcom/android/launcher3/dragndrop/PinItemDragListener;->e(Lcom/android/launcher3/Launcher;)V

    .line 142
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->setOnDragListener(Landroid/view/View$OnDragListener;)V

    const/4 p0, 0x1

    return p0

    :cond_2
    return v1

    :cond_3
    :goto_0
    return v1
.end method


# virtual methods
.method public a(Landroid/view/View;Lcom/android/launcher3/aa;Ldef/hl$f;Ldef/hl$f;)V
    .locals 0

    const/16 p1, 0xa

    .line 118
    iput p1, p4, Ldef/hl$f;->containerType:I

    return-void
.end method

.method protected a(Landroid/view/DragEvent;)Z
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/PinItemDragListener;->Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

    invoke-virtual {v0}, Landroid/content/pm/LauncherApps$PinItemRequest;->isValid()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 82
    :cond_0
    invoke-super {p0, p1}, Lcom/android/launcher3/dragndrop/a;->a(Landroid/view/DragEvent;)Z

    move-result p1

    return p1
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected ph()Lcom/android/launcher3/widget/c;
    .locals 4

    .line 88
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/PinItemDragListener;->Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

    invoke-virtual {v0}, Landroid/content/pm/LauncherApps$PinItemRequest;->getRequestType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 89
    new-instance v0, Lcom/android/launcher3/widget/a;

    new-instance v1, Lcom/android/launcher3/dragndrop/h;

    iget-object v2, p0, Lcom/android/launcher3/dragndrop/PinItemDragListener;->Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

    iget-object v3, p0, Lcom/android/launcher3/dragndrop/PinItemDragListener;->pD:Lcom/android/launcher3/Launcher;

    invoke-direct {v1, v2, v3}, Lcom/android/launcher3/dragndrop/h;-><init>(Landroid/content/pm/LauncherApps$PinItemRequest;Landroid/content/Context;)V

    invoke-direct {v0, v1}, Lcom/android/launcher3/widget/a;-><init>(Lcom/android/launcher3/compat/q;)V

    goto :goto_0

    .line 93
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/PinItemDragListener;->pD:Lcom/android/launcher3/Launcher;

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/PinItemDragListener;->Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

    iget-object v2, p0, Lcom/android/launcher3/dragndrop/PinItemDragListener;->pD:Lcom/android/launcher3/Launcher;

    .line 95
    invoke-virtual {v1, v2}, Landroid/content/pm/LauncherApps$PinItemRequest;->getAppWidgetProviderInfo(Landroid/content/Context;)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v1

    .line 94
    invoke-static {v0, v1}, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->a(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;)Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    move-result-object v0

    .line 96
    new-instance v1, Lcom/android/launcher3/dragndrop/PinWidgetFlowHandler;

    iget-object v2, p0, Lcom/android/launcher3/dragndrop/PinItemDragListener;->Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

    invoke-direct {v1, v0, v2}, Lcom/android/launcher3/dragndrop/PinWidgetFlowHandler;-><init>(Landroid/appwidget/AppWidgetProviderInfo;Landroid/content/pm/LauncherApps$PinItemRequest;)V

    .line 98
    new-instance v2, Lcom/android/launcher3/dragndrop/PinItemDragListener$1;

    invoke-direct {v2, p0, v0, v1}, Lcom/android/launcher3/dragndrop/PinItemDragListener$1;-><init>(Lcom/android/launcher3/dragndrop/PinItemDragListener;Lcom/android/launcher3/LauncherAppWidgetProviderInfo;Lcom/android/launcher3/dragndrop/PinWidgetFlowHandler;)V

    move-object v0, v2

    .line 105
    :goto_0
    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lcom/android/launcher3/dragndrop/PinItemDragListener;->pD:Lcom/android/launcher3/Launcher;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 106
    invoke-virtual {v1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 108
    new-instance v0, Lcom/android/launcher3/widget/c;

    invoke-direct {v0, v1}, Lcom/android/launcher3/widget/c;-><init>(Landroid/view/View;)V

    .line 109
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/PinItemDragListener;->Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

    invoke-virtual {v1}, Landroid/content/pm/LauncherApps$PinItemRequest;->getRequestType()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    .line 110
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/PinItemDragListener;->Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

    invoke-static {v1}, Lcom/android/launcher3/dragndrop/PinItemDragListener;->a(Landroid/content/pm/LauncherApps$PinItemRequest;)Landroid/widget/RemoteViews;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/widget/c;->setPreview(Landroid/widget/RemoteViews;)V

    :cond_1
    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 73
    invoke-super {p0, p1, p2}, Lcom/android/launcher3/dragndrop/a;->writeToParcel(Landroid/os/Parcel;I)V

    .line 74
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/PinItemDragListener;->Ur:Landroid/content/pm/LauncherApps$PinItemRequest;

    invoke-virtual {v0, p1, p2}, Landroid/content/pm/LauncherApps$PinItemRequest;->writeToParcel(Landroid/os/Parcel;I)V

    return-void
.end method

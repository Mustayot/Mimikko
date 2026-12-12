.class final Lcom/android/launcher3/widget/WidgetAddFlowHandler$1;
.super Ljava/lang/Object;
.source "WidgetAddFlowHandler.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/widget/WidgetAddFlowHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/android/launcher3/widget/WidgetAddFlowHandler;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bM(I)[Lcom/android/launcher3/widget/WidgetAddFlowHandler;
    .locals 0

    .line 98
    new-array p1, p1, [Lcom/android/launcher3/widget/WidgetAddFlowHandler;

    return-object p1
.end method

.method public synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 92
    invoke-virtual {p0, p1}, Lcom/android/launcher3/widget/WidgetAddFlowHandler$1;->l(Landroid/os/Parcel;)Lcom/android/launcher3/widget/WidgetAddFlowHandler;

    move-result-object p1

    return-object p1
.end method

.method public l(Landroid/os/Parcel;)Lcom/android/launcher3/widget/WidgetAddFlowHandler;
    .locals 1

    .line 94
    new-instance v0, Lcom/android/launcher3/widget/WidgetAddFlowHandler;

    invoke-direct {v0, p1}, Lcom/android/launcher3/widget/WidgetAddFlowHandler;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 92
    invoke-virtual {p0, p1}, Lcom/android/launcher3/widget/WidgetAddFlowHandler$1;->bM(I)[Lcom/android/launcher3/widget/WidgetAddFlowHandler;

    move-result-object p1

    return-object p1
.end method

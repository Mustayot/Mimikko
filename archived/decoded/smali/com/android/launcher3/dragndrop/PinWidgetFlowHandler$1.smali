.class final Lcom/android/launcher3/dragndrop/PinWidgetFlowHandler$1;
.super Ljava/lang/Object;
.source "PinWidgetFlowHandler.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/dragndrop/PinWidgetFlowHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/android/launcher3/dragndrop/PinWidgetFlowHandler;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bc(I)[Lcom/android/launcher3/dragndrop/PinWidgetFlowHandler;
    .locals 0

    .line 80
    new-array p1, p1, [Lcom/android/launcher3/dragndrop/PinWidgetFlowHandler;

    return-object p1
.end method

.method public synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 74
    invoke-virtual {p0, p1}, Lcom/android/launcher3/dragndrop/PinWidgetFlowHandler$1;->h(Landroid/os/Parcel;)Lcom/android/launcher3/dragndrop/PinWidgetFlowHandler;

    move-result-object p1

    return-object p1
.end method

.method public h(Landroid/os/Parcel;)Lcom/android/launcher3/dragndrop/PinWidgetFlowHandler;
    .locals 1

    .line 76
    new-instance v0, Lcom/android/launcher3/dragndrop/PinWidgetFlowHandler;

    invoke-direct {v0, p1}, Lcom/android/launcher3/dragndrop/PinWidgetFlowHandler;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 74
    invoke-virtual {p0, p1}, Lcom/android/launcher3/dragndrop/PinWidgetFlowHandler$1;->bc(I)[Lcom/android/launcher3/dragndrop/PinWidgetFlowHandler;

    move-result-object p1

    return-object p1
.end method

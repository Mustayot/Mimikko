.class public abstract Lcom/mimikko/mimikkoui/servant_service/IServantControllerService$Stub;
.super Landroid/os/Binder;
.source "IServantControllerService.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/servant_service/IServantControllerService$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.mimikko.mimikkoui.servant_service.IServantControllerService"

.field static final TRANSACTION_initServant:I = 0x5

.field static final TRANSACTION_playSound:I = 0x6

.field static final TRANSACTION_registerUpdateServantEvent:I = 0x1

.field static final TRANSACTION_sendClientPausedNotification:I = 0x3

.field static final TRANSACTION_sendClientResumedNotification:I = 0x4

.field static final TRANSACTION_unregisterUpdateServantEvent:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 17
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.mimikko.mimikkoui.servant_service.IServantControllerService"

    .line 18
    invoke-virtual {p0, p0, v0}, Lcom/mimikko/mimikkoui/servant_service/IServantControllerService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "com.mimikko.mimikkoui.servant_service.IServantControllerService"

    .line 29
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 30
    instance-of v1, v0, Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;

    if-eqz v1, :cond_1

    .line 31
    check-cast v0, Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;

    return-object v0

    .line 33
    :cond_1
    new-instance v0, Lcom/mimikko/mimikkoui/servant_service/IServantControllerService$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/servant_service/IServantControllerService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "com.mimikko.mimikkoui.servant_service.IServantControllerService"

    const v1, 0x5f4e5446

    const/4 v2, 0x1

    if-eq p1, v1, :cond_1

    packed-switch p1, :pswitch_data_0

    .line 114
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 100
    :pswitch_0
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 102
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_0

    .line 103
    sget-object p1, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 108
    :goto_0
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/servant_service/IServantControllerService$Stub;->playSound(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V

    .line 109
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v2

    .line 91
    :pswitch_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 93
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/mimikkoui/servant_service/IInitCallBack$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;

    move-result-object p1

    .line 94
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/servant_service/IServantControllerService$Stub;->initServant(Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;)V

    .line 95
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v2

    .line 82
    :pswitch_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 84
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 85
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/servant_service/IServantControllerService$Stub;->sendClientResumedNotification(I)V

    .line 86
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v2

    .line 73
    :pswitch_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 75
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 76
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/servant_service/IServantControllerService$Stub;->sendClientPausedNotification(I)V

    .line 77
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v2

    .line 62
    :pswitch_4
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 64
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;

    move-result-object p1

    .line 66
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 67
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/servant_service/IServantControllerService$Stub;->unregisterUpdateServantEvent(Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;I)V

    .line 68
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v2

    .line 51
    :pswitch_5
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 53
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;

    move-result-object p1

    .line 55
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 56
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/servant_service/IServantControllerService$Stub;->registerUpdateServantEvent(Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;I)V

    .line 57
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v2

    .line 46
    :cond_1
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v2

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

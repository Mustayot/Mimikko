.class public abstract Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent$Stub;
.super Landroid/os/Binder;
.source "IUpdateServantEvent.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.mimikko.mimikkoui.servant_service.IUpdateServantEvent"

.field static final TRANSACTION_onForceUpdateNextOrder:I = 0x2

.field static final TRANSACTION_onReload:I = 0x4

.field static final TRANSACTION_onResetPos:I = 0x3

.field static final TRANSACTION_onUpdateNextOrder:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 17
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.mimikko.mimikkoui.servant_service.IUpdateServantEvent"

    .line 18
    invoke-virtual {p0, p0, v0}, Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "com.mimikko.mimikkoui.servant_service.IUpdateServantEvent"

    .line 29
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 30
    instance-of v1, v0, Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;

    if-eqz v1, :cond_1

    .line 31
    check-cast v0, Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;

    return-object v0

    .line 33
    :cond_1
    new-instance v0, Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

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

    const-string v0, "com.mimikko.mimikkoui.servant_service.IUpdateServantEvent"

    const v1, 0x5f4e5446

    const/4 v2, 0x1

    if-eq p1, v1, :cond_2

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    .line 97
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 86
    :pswitch_0
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 88
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 90
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 91
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent$Stub;->onReload(Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v2

    .line 79
    :pswitch_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 80
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent$Stub;->onResetPos()V

    .line 81
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v2

    .line 65
    :pswitch_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 67
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_0

    .line 68
    sget-object p1, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;

    .line 73
    :cond_0
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent$Stub;->onForceUpdateNextOrder(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V

    .line 74
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v2

    .line 51
    :pswitch_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 53
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_1

    .line 54
    sget-object p1, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;

    .line 59
    :cond_1
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent$Stub;->onUpdateNextOrder(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V

    .line 60
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v2

    .line 46
    :cond_2
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

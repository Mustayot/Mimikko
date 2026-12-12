.class public abstract Lcom/mimikko/mimikkoui/servant_service/IInitCallBack$Stub;
.super Landroid/os/Binder;
.source "IInitCallBack.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/servant_service/IInitCallBack$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.mimikko.mimikkoui.servant_service.IInitCallBack"

.field static final TRANSACTION_onCancel:I = 0x3

.field static final TRANSACTION_onComplete:I = 0x1

.field static final TRANSACTION_onError:I = 0x2

.field static final TRANSACTION_onPrepareBegin:I = 0x4

.field static final TRANSACTION_onPrepareComplete:I = 0x5

.field static final TRANSACTION_onProgress:I = 0x6


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.mimikko.mimikkoui.servant_service.IInitCallBack"

    .line 17
    invoke-virtual {p0, p0, v0}, Lcom/mimikko/mimikkoui/servant_service/IInitCallBack$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "com.mimikko.mimikkoui.servant_service.IInitCallBack"

    .line 28
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 29
    instance-of v1, v0, Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;

    if-eqz v1, :cond_1

    .line 30
    check-cast v0, Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;

    return-object v0

    .line 32
    :cond_1
    new-instance v0, Lcom/mimikko/mimikkoui/servant_service/IInitCallBack$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/servant_service/IInitCallBack$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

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

    const-string v0, "com.mimikko.mimikkoui.servant_service.IInitCallBack"

    const v1, 0x5f4e5446

    const/4 v2, 0x1

    if-eq p1, v1, :cond_0

    packed-switch p1, :pswitch_data_0

    .line 94
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 85
    :pswitch_0
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 87
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 88
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/servant_service/IInitCallBack$Stub;->onProgress(I)V

    .line 89
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v2

    .line 78
    :pswitch_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 79
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/servant_service/IInitCallBack$Stub;->onPrepareComplete()V

    .line 80
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v2

    .line 71
    :pswitch_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 72
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/servant_service/IInitCallBack$Stub;->onPrepareBegin()V

    .line 73
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v2

    .line 64
    :pswitch_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 65
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/servant_service/IInitCallBack$Stub;->onCancel()V

    .line 66
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v2

    .line 57
    :pswitch_4
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 58
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/servant_service/IInitCallBack$Stub;->onError()V

    .line 59
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v2

    .line 50
    :pswitch_5
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 51
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/servant_service/IInitCallBack$Stub;->onComplete()V

    .line 52
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v2

    .line 45
    :cond_0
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

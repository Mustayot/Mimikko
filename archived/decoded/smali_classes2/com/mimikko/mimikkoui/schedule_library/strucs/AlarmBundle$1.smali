.class final Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle$1;
.super Ljava/lang/Object;
.source "AlarmBundle.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;
    .locals 1

    .line 48
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;

    invoke-direct {v0, p1}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 45
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle$1;->createFromParcel(Landroid/os/Parcel;)Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;
    .locals 0

    .line 53
    new-array p1, p1, [Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 45
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle$1;->newArray(I)[Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;

    move-result-object p1

    return-object p1
.end method

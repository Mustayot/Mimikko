.class public Lcom/mimikko/mimikkoui/photo_process/durban/model/AspectRatio;
.super Ljava/lang/Object;
.source "AspectRatio.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/mimikkoui/photo_process/durban/model/AspectRatio;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final cIO:Ljava/lang/String;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private final cIP:F

.field private final cIQ:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 56
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/durban/model/AspectRatio$1;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/model/AspectRatio$1;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/durban/model/AspectRatio;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/AspectRatio;->cIO:Ljava/lang/String;

    .line 40
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/AspectRatio;->cIP:F

    .line 41
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/AspectRatio;->cIQ:F

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;FF)V
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/AspectRatio;->cIO:Ljava/lang/String;

    .line 34
    iput p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/AspectRatio;->cIP:F

    .line 35
    iput p3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/AspectRatio;->cIQ:F

    return-void
.end method


# virtual methods
.method public arH()Ljava/lang/String;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 70
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/AspectRatio;->cIO:Ljava/lang/String;

    return-object v0
.end method

.method public arI()F
    .locals 1

    .line 74
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/AspectRatio;->cIP:F

    return v0
.end method

.method public arJ()F
    .locals 1

    .line 78
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/AspectRatio;->cIQ:F

    return v0
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 46
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/AspectRatio;->cIO:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 47
    iget p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/AspectRatio;->cIP:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 48
    iget p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/AspectRatio;->cIQ:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    return-void
.end method

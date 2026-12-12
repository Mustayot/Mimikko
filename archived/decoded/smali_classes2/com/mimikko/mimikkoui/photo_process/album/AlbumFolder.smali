.class public Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;
.super Ljava/lang/Object;
.source "AlbumFolder.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private cDT:Z

.field private cDV:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;"
        }
    .end annotation
.end field

.field private cDW:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;"
        }
    .end annotation
.end field

.field private id:I

.field private name:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 108
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder$1;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder$1;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->cDV:Ljava/util/ArrayList;

    .line 40
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->cDW:Ljava/util/HashSet;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->cDV:Ljava/util/ArrayList;

    .line 40
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->cDW:Ljava/util/HashSet;

    .line 89
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->id:I

    .line 90
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->name:Ljava/lang/String;

    .line 91
    sget-object v0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->cDV:Ljava/util/ArrayList;

    .line 92
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->cDT:Z

    return-void
.end method


# virtual methods
.method public aqd()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;"
        }
    .end annotation

    .line 67
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->cDV:Ljava/util/ArrayList;

    return-object v0
.end method

.method public b(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->cDW:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 73
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->cDW:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 74
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->cDV:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getId()I
    .locals 1

    .line 51
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->id:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->name:Ljava/lang/String;

    return-object v0
.end method

.method public isChecked()Z
    .locals 1

    .line 81
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->cDT:Z

    return v0
.end method

.method public setChecked(Z)V
    .locals 0

    .line 85
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->cDT:Z

    return-void
.end method

.method public setId(I)V
    .locals 0

    .line 55
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->id:I

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->name:Ljava/lang/String;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 97
    iget p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->id:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 98
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 99
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->cDV:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 100
    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->cDT:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    return-void
.end method

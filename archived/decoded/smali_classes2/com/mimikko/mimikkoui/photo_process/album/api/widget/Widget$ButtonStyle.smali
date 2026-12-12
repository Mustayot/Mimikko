.class public Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;
.super Ljava/lang/Object;
.source "Widget.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ButtonStyle"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private cEw:I

.field private cEx:Landroid/content/res/ColorStateList;

.field private mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 328
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$1;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$1;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 311
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 313
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;->cEw:I

    .line 314
    const-class v0, Landroid/content/res/ColorStateList;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/content/res/ColorStateList;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;->cEx:Landroid/content/res/ColorStateList;

    return-void
.end method

.method private constructor <init>(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;)V
    .locals 2

    .line 293
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 294
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;->a(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;)Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;->mContext:Landroid/content/Context;

    .line 295
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;->b(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;->cEw:I

    .line 296
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;->c(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;)Landroid/content/res/ColorStateList;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;->mContext:Landroid/content/Context;

    sget v0, Ldef/bbg$e;->album_ColorPrimary:I

    .line 297
    invoke-static {p1, v0}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;->mContext:Landroid/content/Context;

    sget v1, Ldef/bbg$e;->album_ColorPrimaryDark:I

    .line 298
    invoke-static {v0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    .line 297
    invoke-static {p1, v0}, Ldef/bcv;->bG(II)Landroid/content/res/ColorStateList;

    move-result-object p1

    goto :goto_0

    .line 300
    :cond_0
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;->c(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;)Landroid/content/res/ColorStateList;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;->cEx:Landroid/content/res/ColorStateList;

    return-void
.end method

.method synthetic constructor <init>(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$1;)V
    .locals 0

    .line 272
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;)V

    return-void
.end method

.method public static fk(Landroid/content/Context;)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;
    .locals 3
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 278
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;-><init>(Landroid/content/Context;ILcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$1;)V

    return-object v0
.end method

.method public static fl(Landroid/content/Context;)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;
    .locals 3
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 285
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;-><init>(Landroid/content/Context;ILcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$1;)V

    return-object v0
.end method


# virtual methods
.method public aqv()I
    .locals 1

    .line 304
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;->cEw:I

    return v0
.end method

.method public aqw()Landroid/content/res/ColorStateList;
    .locals 1

    .line 308
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;->cEx:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 319
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;->cEw:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 320
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;->cEx:Landroid/content/res/ColorStateList;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    return-void
.end method

.class public Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;
.super Ljava/lang/Object;
.source "Widget.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;,
        Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;,
        Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$b;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;",
            ">;"
        }
    .end annotation
.end field

.field public static final cEo:I = 0x1

.field public static final cEp:I = 0x2


# instance fields
.field private cDJ:Ljava/lang/String;

.field private cEq:I
    .annotation build Landroid/support/annotation/ColorInt;
    .end annotation
.end field

.field private cEr:I
    .annotation build Landroid/support/annotation/ColorInt;
    .end annotation
.end field

.field private cEs:I
    .annotation build Landroid/support/annotation/ColorInt;
    .end annotation
.end field

.field private cEt:Landroid/content/res/ColorStateList;

.field private cEu:Landroid/content/res/ColorStateList;

.field private cEv:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;

.field private mContext:Landroid/content/Context;

.field private mStyle:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 168
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$1;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$1;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 141
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->mStyle:I

    .line 142
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cEq:I

    .line 143
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cEr:I

    .line 144
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cEs:I

    .line 145
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cDJ:Ljava/lang/String;

    .line 146
    const-class v0, Landroid/content/res/ColorStateList;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/content/res/ColorStateList;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cEt:Landroid/content/res/ColorStateList;

    .line 147
    const-class v0, Landroid/content/res/ColorStateList;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/content/res/ColorStateList;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cEu:Landroid/content/res/ColorStateList;

    .line 148
    const-class v0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cEv:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;

    return-void
.end method

.method private constructor <init>(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)V
    .locals 3

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->a(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->mContext:Landroid/content/Context;

    .line 78
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->b(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->mStyle:I

    .line 79
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->c(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->mContext:Landroid/content/Context;

    sget v1, Ldef/bbg$e;->album_ColorPrimaryDark:I

    .line 80
    invoke-static {v0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->c(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)I

    move-result v0

    :goto_0
    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cEq:I

    .line 81
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->d(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->mContext:Landroid/content/Context;

    sget v1, Ldef/bbg$e;->album_ColorPrimary:I

    .line 82
    invoke-static {v0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    goto :goto_1

    :cond_1
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->d(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)I

    move-result v0

    :goto_1
    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cEr:I

    .line 83
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->e(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)I

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->mContext:Landroid/content/Context;

    sget v1, Ldef/bbg$e;->album_ColorPrimaryBlack:I

    .line 84
    invoke-static {v0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    goto :goto_2

    :cond_2
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->e(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)I

    move-result v0

    :goto_2
    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cEs:I

    .line 85
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->f(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->mContext:Landroid/content/Context;

    sget v1, Ldef/bbg$n;->album_title:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_3
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->f(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)Ljava/lang/String;

    move-result-object v0

    :goto_3
    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cDJ:Ljava/lang/String;

    .line 86
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->g(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)Landroid/content/res/ColorStateList;

    move-result-object v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->mContext:Landroid/content/Context;

    sget v1, Ldef/bbg$e;->album_WhiteGray:I

    .line 87
    invoke-static {v0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->mContext:Landroid/content/Context;

    sget v2, Ldef/bbg$e;->album_ColorPrimary:I

    .line 88
    invoke-static {v1, v2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    .line 87
    invoke-static {v0, v1}, Ldef/bcv;->bG(II)Landroid/content/res/ColorStateList;

    move-result-object v0

    goto :goto_4

    .line 90
    :cond_4
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->g(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)Landroid/content/res/ColorStateList;

    move-result-object v0

    :goto_4
    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cEt:Landroid/content/res/ColorStateList;

    .line 91
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->h(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)Landroid/content/res/ColorStateList;

    move-result-object v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->mContext:Landroid/content/Context;

    sget v1, Ldef/bbg$e;->album_WhiteGray:I

    .line 92
    invoke-static {v0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->mContext:Landroid/content/Context;

    sget v2, Ldef/bbg$e;->album_ColorPrimary:I

    .line 93
    invoke-static {v1, v2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    .line 92
    invoke-static {v0, v1}, Ldef/bcv;->bG(II)Landroid/content/res/ColorStateList;

    move-result-object v0

    goto :goto_5

    .line 95
    :cond_5
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->h(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)Landroid/content/res/ColorStateList;

    move-result-object v0

    :goto_5
    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cEu:Landroid/content/res/ColorStateList;

    .line 96
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->i(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;

    move-result-object v0

    if-nez v0, :cond_6

    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;->fk(Landroid/content/Context;)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;->aqx()Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;

    move-result-object p1

    goto :goto_6

    :cond_6
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->i(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;

    move-result-object p1

    :goto_6
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cEv:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;

    return-void
.end method

.method synthetic constructor <init>(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$1;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;)V

    return-void
.end method

.method public static fh(Landroid/content/Context;)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;
    .locals 3

    .line 47
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;-><init>(Landroid/content/Context;ILcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$1;)V

    return-object v0
.end method

.method public static fi(Landroid/content/Context;)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;
    .locals 3

    .line 54
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;-><init>(Landroid/content/Context;ILcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$1;)V

    return-object v0
.end method

.method public static fj(Landroid/content/Context;)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;
    .locals 4

    .line 366
    invoke-static {p0}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->fh(Landroid/content/Context;)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;

    move-result-object v0

    sget v1, Ldef/bbg$e;->album_ColorPrimaryDark:I

    .line 367
    invoke-static {p0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->mJ(I)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;

    move-result-object v0

    sget v1, Ldef/bbg$e;->album_ColorPrimary:I

    .line 368
    invoke-static {p0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->mK(I)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;

    move-result-object v0

    sget v1, Ldef/bbg$e;->album_ColorPrimaryBlack:I

    .line 369
    invoke-static {p0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->mL(I)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;

    move-result-object v0

    sget v1, Ldef/bbg$e;->album_WhiteGray:I

    .line 371
    invoke-static {p0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    sget v2, Ldef/bbg$e;->album_ColorPrimary:I

    .line 372
    invoke-static {p0, v2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    .line 371
    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->bC(II)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;

    move-result-object v0

    sget v1, Ldef/bbg$e;->album_WhiteGray:I

    .line 373
    invoke-static {p0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    sget v2, Ldef/bbg$e;->album_ColorPrimary:I

    .line 374
    invoke-static {p0, v2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    .line 373
    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->bD(II)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;

    move-result-object v0

    .line 376
    invoke-static {p0}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;->fk(Landroid/content/Context;)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;

    move-result-object v1

    sget v2, Ldef/bbg$e;->album_ColorPrimary:I

    .line 377
    invoke-static {p0, v2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    sget v3, Ldef/bbg$e;->album_ColorPrimaryDark:I

    .line 378
    invoke-static {p0, v3}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p0

    .line 377
    invoke-virtual {v1, v2, p0}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;->bE(II)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;

    move-result-object p0

    .line 379
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$a;->aqx()Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;

    move-result-object p0

    .line 375
    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->a(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;

    move-result-object p0

    .line 381
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$a;->aqu()Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public aqq()I
    .locals 1
    .annotation build Landroid/support/annotation/ColorInt;
    .end annotation

    .line 111
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cEr:I

    return v0
.end method

.method public aqr()Landroid/content/res/ColorStateList;
    .locals 1

    .line 128
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cEt:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public aqs()Landroid/content/res/ColorStateList;
    .locals 1

    .line 132
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cEu:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public aqt()Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;
    .locals 1

    .line 136
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cEv:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;

    return-object v0
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getNavigationBarColor()I
    .locals 1
    .annotation build Landroid/support/annotation/ColorInt;
    .end annotation

    .line 116
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cEs:I

    return v0
.end method

.method public getStatusBarColor()I
    .locals 1
    .annotation build Landroid/support/annotation/ColorInt;
    .end annotation

    .line 106
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cEq:I

    return v0
.end method

.method public getStyle()I
    .locals 1

    .line 101
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->mStyle:I

    return v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cDJ:Ljava/lang/String;

    return-object v0
.end method

.method public hr(Ljava/lang/String;)V
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 124
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cDJ:Ljava/lang/String;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 153
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->mStyle:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 154
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cEq:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 155
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cEr:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 156
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cEs:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 157
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cDJ:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 158
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cEt:Landroid/content/res/ColorStateList;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 159
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cEu:Landroid/content/res/ColorStateList;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 160
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->cEv:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    return-void
.end method

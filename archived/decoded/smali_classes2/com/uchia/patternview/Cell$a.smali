.class public final Lcom/uchia/patternview/Cell$a;
.super Ljava/lang/Object;
.source "Cell.kt"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/uchia/patternview/Cell;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/uchia/patternview/Cell;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xa
    }
    aMB = {
        0x1,
        0x0,
        0x2
    }
    aMC = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00022\u0006\u0010\u0005\u001a\u00020\u0006H\u0016J\u001d\u0010\u0007\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u00082\u0006\u0010\t\u001a\u00020\nH\u0016\u00a2\u0006\u0002\u0010\u000b\u00a8\u0006\u000c"
    }
    aMD = {
        "Lcom/uchia/patternview/Cell$CREATOR;",
        "Landroid/os/Parcelable$Creator;",
        "Lcom/uchia/patternview/Cell;",
        "()V",
        "createFromParcel",
        "parcel",
        "Landroid/os/Parcel;",
        "newArray",
        "",
        "size",
        "",
        "(I)[Lcom/uchia/patternview/Cell;",
        "patternview_release"
    }
    k = 0x1
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ldef/bzf;)V
    .locals 0

    .line 71
    invoke-direct {p0}, Lcom/uchia/patternview/Cell$a;-><init>()V

    return-void
.end method


# virtual methods
.method public L(Landroid/os/Parcel;)Lcom/uchia/patternview/Cell;
    .locals 1
    .param p1    # Landroid/os/Parcel;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "parcel"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 73
    new-instance v0, Lcom/uchia/patternview/Cell;

    invoke-direct {v0, p1}, Lcom/uchia/patternview/Cell;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 71
    invoke-virtual {p0, p1}, Lcom/uchia/patternview/Cell$a;->L(Landroid/os/Parcel;)Lcom/uchia/patternview/Cell;

    move-result-object p1

    return-object p1
.end method

.method public synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 71
    invoke-virtual {p0, p1}, Lcom/uchia/patternview/Cell$a;->qo(I)[Lcom/uchia/patternview/Cell;

    move-result-object p1

    return-object p1
.end method

.method public qo(I)[Lcom/uchia/patternview/Cell;
    .locals 0
    .annotation build Ldef/cka;
    .end annotation

    .line 77
    new-array p1, p1, [Lcom/uchia/patternview/Cell;

    return-object p1
.end method

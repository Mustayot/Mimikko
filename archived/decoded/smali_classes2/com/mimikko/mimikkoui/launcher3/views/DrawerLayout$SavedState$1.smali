.class final Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState$1;
.super Ljava/lang/Object;
.source "DrawerLayout.java"

# interfaces
.implements Landroid/os/Parcelable$ClassLoaderCreator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$ClassLoaderCreator<",
        "Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 2039
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/os/Parcel;Ljava/lang/ClassLoader;)Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;
    .locals 1

    .line 2042
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;

    invoke-direct {v0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object v0
.end method

.method public synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 2039
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState$1;->w(Landroid/os/Parcel;)Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;

    move-result-object p1

    return-object p1
.end method

.method public synthetic createFromParcel(Landroid/os/Parcel;Ljava/lang/ClassLoader;)Ljava/lang/Object;
    .locals 0

    .line 2039
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState$1;->a(Landroid/os/Parcel;Ljava/lang/ClassLoader;)Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;

    move-result-object p1

    return-object p1
.end method

.method public lU(I)[Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;
    .locals 0

    .line 2052
    new-array p1, p1, [Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;

    return-object p1
.end method

.method public synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 2039
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState$1;->lU(I)[Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;

    move-result-object p1

    return-object p1
.end method

.method public w(Landroid/os/Parcel;)Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;
    .locals 2

    .line 2047
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object v0
.end method

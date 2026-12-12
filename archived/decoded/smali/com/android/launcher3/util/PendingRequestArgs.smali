.class public Lcom/android/launcher3/util/PendingRequestArgs;
.super Lcom/android/launcher3/aa;
.source "PendingRequestArgs.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/android/launcher3/util/PendingRequestArgs;",
            ">;"
        }
    .end annotation
.end field

.field private static final TYPE_NONE:I = 0x0

.field private static final amU:I = 0x1

.field private static final amV:I = 0x2


# instance fields
.field private final amW:I

.field private final amX:I

.field private final amY:Landroid/os/Parcelable;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 110
    new-instance v0, Lcom/android/launcher3/util/PendingRequestArgs$1;

    invoke-direct {v0}, Lcom/android/launcher3/util/PendingRequestArgs$1;-><init>()V

    sput-object v0, Lcom/android/launcher3/util/PendingRequestArgs;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(IILandroid/os/Parcelable;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Lcom/android/launcher3/aa;-><init>()V

    .line 49
    iput p1, p0, Lcom/android/launcher3/util/PendingRequestArgs;->amW:I

    .line 50
    iput p2, p0, Lcom/android/launcher3/util/PendingRequestArgs;->amX:I

    .line 51
    iput-object p3, p0, Lcom/android/launcher3/util/PendingRequestArgs;->amY:Landroid/os/Parcelable;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 54
    invoke-direct {p0}, Lcom/android/launcher3/aa;-><init>()V

    .line 55
    sget-object v0, Landroid/content/ContentValues;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ContentValues;

    invoke-virtual {p0, v0}, Lcom/android/launcher3/util/PendingRequestArgs;->a(Landroid/content/ContentValues;)V

    const/4 v0, 0x0

    .line 56
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/os/UserHandle;

    iput-object v1, p0, Lcom/android/launcher3/util/PendingRequestArgs;->yl:Landroid/os/UserHandle;

    .line 58
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/launcher3/util/PendingRequestArgs;->amW:I

    .line 59
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/android/launcher3/util/PendingRequestArgs;->amX:I

    .line 60
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/util/PendingRequestArgs;->amY:Landroid/os/Parcelable;

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/aa;)V
    .locals 1

    .line 40
    invoke-direct {p0}, Lcom/android/launcher3/aa;-><init>()V

    const/4 v0, 0x0

    .line 41
    iput v0, p0, Lcom/android/launcher3/util/PendingRequestArgs;->amW:I

    .line 42
    iput v0, p0, Lcom/android/launcher3/util/PendingRequestArgs;->amX:I

    const/4 v0, 0x0

    .line 43
    iput-object v0, p0, Lcom/android/launcher3/util/PendingRequestArgs;->amY:Landroid/os/Parcelable;

    .line 45
    invoke-virtual {p0, p1}, Lcom/android/launcher3/util/PendingRequestArgs;->c(Lcom/android/launcher3/aa;)V

    return-void
.end method

.method public static a(ILandroid/content/Intent;Lcom/android/launcher3/aa;)Lcom/android/launcher3/util/PendingRequestArgs;
    .locals 2

    .line 105
    new-instance v0, Lcom/android/launcher3/util/PendingRequestArgs;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1, p1}, Lcom/android/launcher3/util/PendingRequestArgs;-><init>(IILandroid/os/Parcelable;)V

    .line 106
    invoke-virtual {v0, p2}, Lcom/android/launcher3/util/PendingRequestArgs;->c(Lcom/android/launcher3/aa;)V

    return-object v0
.end method

.method public static a(ILcom/android/launcher3/widget/WidgetAddFlowHandler;Lcom/android/launcher3/aa;)Lcom/android/launcher3/util/PendingRequestArgs;
    .locals 2

    .line 98
    new-instance v0, Lcom/android/launcher3/util/PendingRequestArgs;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1, p1}, Lcom/android/launcher3/util/PendingRequestArgs;-><init>(IILandroid/os/Parcelable;)V

    .line 100
    invoke-virtual {v0, p2}, Lcom/android/launcher3/util/PendingRequestArgs;->c(Lcom/android/launcher3/aa;)V

    return-object v0
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getRequestCode()I
    .locals 2

    .line 93
    iget v0, p0, Lcom/android/launcher3/util/PendingRequestArgs;->amX:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/android/launcher3/util/PendingRequestArgs;->amW:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public sW()Lcom/android/launcher3/widget/WidgetAddFlowHandler;
    .locals 2

    .line 81
    iget v0, p0, Lcom/android/launcher3/util/PendingRequestArgs;->amX:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/util/PendingRequestArgs;->amY:Landroid/os/Parcelable;

    check-cast v0, Lcom/android/launcher3/widget/WidgetAddFlowHandler;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public sX()I
    .locals 2

    .line 85
    iget v0, p0, Lcom/android/launcher3/util/PendingRequestArgs;->amX:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/android/launcher3/util/PendingRequestArgs;->amW:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public sY()Landroid/content/Intent;
    .locals 2

    .line 89
    iget v0, p0, Lcom/android/launcher3/util/PendingRequestArgs;->amX:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/util/PendingRequestArgs;->amY:Landroid/os/Parcelable;

    check-cast v0, Landroid/content/Intent;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 3

    .line 70
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 71
    new-instance v1, Lcom/android/launcher3/util/d;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lcom/android/launcher3/util/d;-><init>(Landroid/content/ContentValues;Landroid/content/Context;)V

    invoke-virtual {p0, v1}, Lcom/android/launcher3/util/PendingRequestArgs;->b(Lcom/android/launcher3/util/d;)V

    .line 72
    invoke-virtual {v0, p1, p2}, Landroid/content/ContentValues;->writeToParcel(Landroid/os/Parcel;I)V

    .line 73
    iget-object v0, p0, Lcom/android/launcher3/util/PendingRequestArgs;->yl:Landroid/os/UserHandle;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 75
    iget v0, p0, Lcom/android/launcher3/util/PendingRequestArgs;->amW:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 76
    iget v0, p0, Lcom/android/launcher3/util/PendingRequestArgs;->amX:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 77
    iget-object v0, p0, Lcom/android/launcher3/util/PendingRequestArgs;->amY:Landroid/os/Parcelable;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    return-void
.end method

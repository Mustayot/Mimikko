.class public Lcom/android/launcher3/util/u;
.super Ljava/lang/Object;
.source "PackageUserKey.java"


# instance fields
.field private alN:I

.field public mPackageName:Ljava/lang/String;

.field public xA:Landroid/os/UserHandle;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/os/UserHandle;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/util/u;->m(Ljava/lang/String;Landroid/os/UserHandle;)V

    return-void
.end method

.method public static d(Landroid/service/notification/StatusBarNotification;)Lcom/android/launcher3/util/u;
    .locals 2

    .line 23
    new-instance v0, Lcom/android/launcher3/util/u;

    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getUser()Landroid/os/UserHandle;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/android/launcher3/util/u;-><init>(Ljava/lang/String;Landroid/os/UserHandle;)V

    return-object v0
.end method

.method private m(Ljava/lang/String;Landroid/os/UserHandle;)V
    .locals 2

    .line 31
    iput-object p1, p0, Lcom/android/launcher3/util/u;->mPackageName:Ljava/lang/String;

    .line 32
    iput-object p2, p0, Lcom/android/launcher3/util/u;->xA:Landroid/os/UserHandle;

    const/4 v0, 0x2

    .line 33
    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p2, v0, p1

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/util/u;->alN:I

    return-void
.end method

.method public static u(Lcom/android/launcher3/aa;)Lcom/android/launcher3/util/u;
    .locals 2

    .line 19
    new-instance v0, Lcom/android/launcher3/util/u;

    invoke-virtual {p0}, Lcom/android/launcher3/aa;->iQ()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object p0, p0, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    invoke-direct {v0, v1, p0}, Lcom/android/launcher3/util/u;-><init>(Ljava/lang/String;Landroid/os/UserHandle;)V

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 55
    instance-of v0, p1, Lcom/android/launcher3/util/u;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 56
    :cond_0
    check-cast p1, Lcom/android/launcher3/util/u;

    .line 57
    iget-object v0, p0, Lcom/android/launcher3/util/u;->mPackageName:Ljava/lang/String;

    iget-object v2, p1, Lcom/android/launcher3/util/u;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/util/u;->xA:Landroid/os/UserHandle;

    iget-object p1, p1, Lcom/android/launcher3/util/u;->xA:Landroid/os/UserHandle;

    invoke-virtual {v0, p1}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public hashCode()I
    .locals 1

    .line 50
    iget v0, p0, Lcom/android/launcher3/util/u;->alN:I

    return v0
.end method

.method public v(Lcom/android/launcher3/aa;)Z
    .locals 1

    .line 41
    invoke-static {p1}, Lcom/android/launcher3/shortcuts/a;->s(Lcom/android/launcher3/aa;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 42
    invoke-virtual {p1}, Lcom/android/launcher3/aa;->iQ()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iget-object p1, p1, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    invoke-direct {p0, v0, p1}, Lcom/android/launcher3/util/u;->m(Ljava/lang/String;Landroid/os/UserHandle;)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

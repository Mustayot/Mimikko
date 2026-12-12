.class public Lcom/android/launcher3/compat/r;
.super Ljava/lang/Object;
.source "UserHandleCompat.java"


# instance fields
.field private xA:Landroid/os/UserHandle;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private constructor <init>(Landroid/os/UserHandle;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/android/launcher3/compat/r;->xA:Landroid/os/UserHandle;

    return-void
.end method

.method public static c(Landroid/os/UserHandle;)Lcom/android/launcher3/compat/r;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 37
    :cond_0
    new-instance v0, Lcom/android/launcher3/compat/r;

    invoke-direct {v0, p0}, Lcom/android/launcher3/compat/r;-><init>(Landroid/os/UserHandle;)V

    return-object v0
.end method

.method public static oX()Lcom/android/launcher3/compat/r;
    .locals 2
    .annotation build Landroid/annotation/TargetApi;
        value = 0x11
    .end annotation

    .line 26
    sget-boolean v0, Lcom/android/launcher3/bf;->Jy:Z

    if-eqz v0, :cond_0

    .line 27
    new-instance v0, Lcom/android/launcher3/compat/r;

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/launcher3/compat/r;-><init>(Landroid/os/UserHandle;)V

    return-object v0

    .line 29
    :cond_0
    new-instance v0, Lcom/android/launcher3/compat/r;

    invoke-direct {v0}, Lcom/android/launcher3/compat/r;-><init>()V

    return-object v0
.end method

.method public static oY()Landroid/os/UserHandle;
    .locals 1

    .line 47
    invoke-static {}, Lcom/android/launcher3/compat/r;->oX()Lcom/android/launcher3/compat/r;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/compat/r;->getUser()Landroid/os/UserHandle;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public a(Landroid/content/Intent;Ljava/lang/String;)V
    .locals 1

    .line 87
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/compat/r;->xA:Landroid/os/UserHandle;

    if-eqz v0, :cond_0

    .line 88
    iget-object v0, p0, Lcom/android/launcher3/compat/r;->xA:Landroid/os/UserHandle;

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    :cond_0
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 62
    instance-of v0, p1, Lcom/android/launcher3/compat/r;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 65
    :cond_0
    sget-boolean v0, Lcom/android/launcher3/bf;->Jy:Z

    if-eqz v0, :cond_1

    .line 66
    iget-object v0, p0, Lcom/android/launcher3/compat/r;->xA:Landroid/os/UserHandle;

    check-cast p1, Lcom/android/launcher3/compat/r;

    iget-object p1, p1, Lcom/android/launcher3/compat/r;->xA:Landroid/os/UserHandle;

    invoke-virtual {v0, p1}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public getUser()Landroid/os/UserHandle;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/android/launcher3/compat/r;->xA:Landroid/os/UserHandle;

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 74
    sget-boolean v0, Lcom/android/launcher3/bf;->Jy:Z

    if-eqz v0, :cond_0

    .line 75
    iget-object v0, p0, Lcom/android/launcher3/compat/r;->xA:Landroid/os/UserHandle;

    invoke-virtual {v0}, Landroid/os/UserHandle;->hashCode()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 53
    sget-boolean v0, Lcom/android/launcher3/bf;->Jy:Z

    if-eqz v0, :cond_0

    .line 54
    iget-object v0, p0, Lcom/android/launcher3/compat/r;->xA:Landroid/os/UserHandle;

    invoke-virtual {v0}, Landroid/os/UserHandle;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, ""

    return-object v0
.end method

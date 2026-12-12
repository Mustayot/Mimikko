.class public Lcom/android/launcher3/allapps/f;
.super Ljava/lang/Object;
.source "AppInfoComparator.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/android/launcher3/e;",
        ">;"
    }
.end annotation


# instance fields
.field private final Qy:Lcom/android/launcher3/util/l;

.field private final mMyUser:Landroid/os/UserHandle;

.field private final xn:Lcom/android/launcher3/compat/s;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    invoke-static {p1}, Lcom/android/launcher3/compat/s;->ap(Landroid/content/Context;)Lcom/android/launcher3/compat/s;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/allapps/f;->xn:Lcom/android/launcher3/compat/s;

    .line 39
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/allapps/f;->mMyUser:Landroid/os/UserHandle;

    .line 40
    new-instance p1, Lcom/android/launcher3/util/l;

    invoke-direct {p1}, Lcom/android/launcher3/util/l;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/allapps/f;->Qy:Lcom/android/launcher3/util/l;

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/e;Lcom/android/launcher3/e;)I
    .locals 3

    .line 46
    iget-object v0, p0, Lcom/android/launcher3/allapps/f;->Qy:Lcom/android/launcher3/util/l;

    iget-object v1, p1, Lcom/android/launcher3/e;->title:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p2, Lcom/android/launcher3/e;->title:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/util/l;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    return v0

    .line 52
    :cond_0
    iget-object v0, p1, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    iget-object v1, p2, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v0, v1}, Landroid/content/ComponentName;->compareTo(Landroid/content/ComponentName;)I

    move-result v0

    if-eqz v0, :cond_1

    return v0

    .line 57
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/allapps/f;->mMyUser:Landroid/os/UserHandle;

    iget-object v1, p1, Lcom/android/launcher3/e;->yl:Landroid/os/UserHandle;

    invoke-virtual {v0, v1}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 p1, -0x1

    return p1

    .line 60
    :cond_2
    iget-object v0, p0, Lcom/android/launcher3/allapps/f;->xn:Lcom/android/launcher3/compat/s;

    iget-object p1, p1, Lcom/android/launcher3/e;->yl:Landroid/os/UserHandle;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/compat/s;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    .line 61
    iget-object v0, p0, Lcom/android/launcher3/allapps/f;->xn:Lcom/android/launcher3/compat/s;

    iget-object p2, p2, Lcom/android/launcher3/e;->yl:Landroid/os/UserHandle;

    invoke-virtual {v0, p2}, Lcom/android/launcher3/compat/s;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    .line 62
    invoke-virtual {p1, p2}, Ljava/lang/Long;->compareTo(Ljava/lang/Long;)I

    move-result p1

    return p1
.end method

.method public synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 31
    check-cast p1, Lcom/android/launcher3/e;

    check-cast p2, Lcom/android/launcher3/e;

    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/allapps/f;->a(Lcom/android/launcher3/e;Lcom/android/launcher3/e;)I

    move-result p1

    return p1
.end method

.class public Lcom/android/launcher3/notification/c;
.super Ljava/lang/Object;
.source "NotificationKeyData.java"


# instance fields
.field public final afQ:Ljava/lang/String;

.field public final age:Ljava/lang/String;

.field public count:I


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/android/launcher3/notification/c;->afQ:Ljava/lang/String;

    .line 41
    iput-object p2, p0, Lcom/android/launcher3/notification/c;->age:Ljava/lang/String;

    const/4 p1, 0x1

    .line 42
    invoke-static {p1, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/notification/c;->count:I

    return-void
.end method

.method public static a(Landroid/service/notification/StatusBarNotification;)Lcom/android/launcher3/notification/c;
    .locals 3

    .line 46
    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v0

    .line 47
    new-instance v1, Lcom/android/launcher3/notification/c;

    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object p0

    sget-boolean v2, Lcom/android/launcher3/bf;->Jq:Z

    if-eqz v2, :cond_0

    .line 48
    invoke-virtual {v0}, Landroid/app/Notification;->getShortcutId()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    iget v0, v0, Landroid/app/Notification;->number:I

    invoke-direct {v1, p0, v2, v0}, Lcom/android/launcher3/notification/c;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    return-object v1
.end method

.method public static q(Ljava/util/List;)Ljava/util/List;
    .locals 2
    .param p0    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/notification/c;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 53
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/notification/c;

    .line 54
    iget-object v1, v1, Lcom/android/launcher3/notification/c;->afQ:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 61
    instance-of v0, p1, Lcom/android/launcher3/notification/c;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 65
    :cond_0
    check-cast p1, Lcom/android/launcher3/notification/c;

    iget-object p1, p1, Lcom/android/launcher3/notification/c;->afQ:Ljava/lang/String;

    iget-object v0, p0, Lcom/android/launcher3/notification/c;->afQ:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

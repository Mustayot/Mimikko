.class Lcom/android/launcher3/notification/NotificationListener$a;
.super Ljava/lang/Object;
.source "NotificationListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/notification/NotificationListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final afP:Lcom/android/launcher3/util/u;

.field final synthetic agq:Lcom/android/launcher3/notification/NotificationListener;

.field final agr:Lcom/android/launcher3/notification/c;

.field final ags:Z


# direct methods
.method constructor <init>(Lcom/android/launcher3/notification/NotificationListener;Landroid/service/notification/StatusBarNotification;)V
    .locals 1

    .line 229
    iput-object p1, p0, Lcom/android/launcher3/notification/NotificationListener$a;->agq:Lcom/android/launcher3/notification/NotificationListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 230
    invoke-static {p2}, Lcom/android/launcher3/util/u;->d(Landroid/service/notification/StatusBarNotification;)Lcom/android/launcher3/util/u;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/notification/NotificationListener$a;->afP:Lcom/android/launcher3/util/u;

    .line 231
    invoke-static {p2}, Lcom/android/launcher3/notification/c;->a(Landroid/service/notification/StatusBarNotification;)Lcom/android/launcher3/notification/c;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/notification/NotificationListener$a;->agr:Lcom/android/launcher3/notification/c;

    .line 232
    invoke-static {p1, p2}, Lcom/android/launcher3/notification/NotificationListener;->a(Lcom/android/launcher3/notification/NotificationListener;Landroid/service/notification/StatusBarNotification;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/launcher3/notification/NotificationListener$a;->ags:Z

    return-void
.end method

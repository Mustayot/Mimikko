.class Lcom/android/launcher3/notification/NotificationListener$3;
.super Lcom/android/launcher3/util/z$a;
.source "NotificationListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/notification/NotificationListener;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic agq:Lcom/android/launcher3/notification/NotificationListener;


# direct methods
.method constructor <init>(Lcom/android/launcher3/notification/NotificationListener;Landroid/content/ContentResolver;)V
    .locals 0

    .line 146
    iput-object p1, p0, Lcom/android/launcher3/notification/NotificationListener$3;->agq:Lcom/android/launcher3/notification/NotificationListener;

    invoke-direct {p0, p2}, Lcom/android/launcher3/util/z$a;-><init>(Landroid/content/ContentResolver;)V

    return-void
.end method


# virtual methods
.method public ah(Z)V
    .locals 0

    if-nez p1, :cond_0

    .line 149
    sget-boolean p1, Lcom/android/launcher3/bf;->Js:Z

    if-eqz p1, :cond_0

    .line 150
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationListener$3;->agq:Lcom/android/launcher3/notification/NotificationListener;

    invoke-virtual {p1}, Lcom/android/launcher3/notification/NotificationListener;->requestUnbind()V

    :cond_0
    return-void
.end method

.class Lcom/android/launcher3/notification/NotificationListener$2;
.super Ljava/lang/Object;
.source "NotificationListener.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/notification/NotificationListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic agq:Lcom/android/launcher3/notification/NotificationListener;


# direct methods
.method constructor <init>(Lcom/android/launcher3/notification/NotificationListener;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lcom/android/launcher3/notification/NotificationListener$2;->agq:Lcom/android/launcher3/notification/NotificationListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 3

    .line 108
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 124
    :pswitch_0
    invoke-static {}, Lcom/android/launcher3/notification/NotificationListener;->rU()Lcom/android/launcher3/notification/NotificationListener$b;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 125
    invoke-static {}, Lcom/android/launcher3/notification/NotificationListener;->rU()Lcom/android/launcher3/notification/NotificationListener$b;

    move-result-object v0

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    invoke-interface {v0, p1}, Lcom/android/launcher3/notification/NotificationListener$b;->s(Ljava/util/List;)V

    goto :goto_0

    .line 117
    :pswitch_1
    invoke-static {}, Lcom/android/launcher3/notification/NotificationListener;->rU()Lcom/android/launcher3/notification/NotificationListener$b;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 118
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/util/Pair;

    .line 120
    invoke-static {}, Lcom/android/launcher3/notification/NotificationListener;->rU()Lcom/android/launcher3/notification/NotificationListener$b;

    move-result-object v0

    iget-object v1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Lcom/android/launcher3/util/u;

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Lcom/android/launcher3/notification/c;

    invoke-interface {v0, v1, p1}, Lcom/android/launcher3/notification/NotificationListener$b;->a(Lcom/android/launcher3/util/u;Lcom/android/launcher3/notification/c;)V

    goto :goto_0

    .line 110
    :pswitch_2
    invoke-static {}, Lcom/android/launcher3/notification/NotificationListener;->rU()Lcom/android/launcher3/notification/NotificationListener$b;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 111
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/launcher3/notification/NotificationListener$a;

    .line 112
    invoke-static {}, Lcom/android/launcher3/notification/NotificationListener;->rU()Lcom/android/launcher3/notification/NotificationListener$b;

    move-result-object v0

    iget-object v1, p1, Lcom/android/launcher3/notification/NotificationListener$a;->afP:Lcom/android/launcher3/util/u;

    iget-object v2, p1, Lcom/android/launcher3/notification/NotificationListener$a;->agr:Lcom/android/launcher3/notification/c;

    iget-boolean p1, p1, Lcom/android/launcher3/notification/NotificationListener$a;->ags:Z

    invoke-interface {v0, v1, v2, p1}, Lcom/android/launcher3/notification/NotificationListener$b;->a(Lcom/android/launcher3/util/u;Lcom/android/launcher3/notification/c;Z)V

    :cond_0
    :goto_0
    const/4 p1, 0x1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.class Lcom/android/launcher3/notification/NotificationItemView$1;
.super Ljava/lang/Object;
.source "NotificationItemView.java"

# interfaces
.implements Lcom/android/launcher3/notification/NotificationFooterLayout$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/notification/NotificationItemView;->o(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic agd:Lcom/android/launcher3/notification/NotificationItemView;


# direct methods
.method constructor <init>(Lcom/android/launcher3/notification/NotificationItemView;)V
    .locals 0

    .line 189
    iput-object p1, p0, Lcom/android/launcher3/notification/NotificationItemView$1;->agd:Lcom/android/launcher3/notification/NotificationItemView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public d(Lcom/android/launcher3/notification/b;)V
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 193
    iget-object v1, p0, Lcom/android/launcher3/notification/NotificationItemView$1;->agd:Lcom/android/launcher3/notification/NotificationItemView;

    invoke-static {v1}, Lcom/android/launcher3/notification/NotificationItemView;->b(Lcom/android/launcher3/notification/NotificationItemView;)Lcom/android/launcher3/notification/NotificationMainView;

    move-result-object v1

    iget-object v2, p0, Lcom/android/launcher3/notification/NotificationItemView$1;->agd:Lcom/android/launcher3/notification/NotificationItemView;

    invoke-static {v2}, Lcom/android/launcher3/notification/NotificationItemView;->a(Lcom/android/launcher3/notification/NotificationItemView;)Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v1, p1, v2, v3}, Lcom/android/launcher3/notification/NotificationMainView;->a(Lcom/android/launcher3/notification/b;Landroid/view/View;Z)V

    .line 194
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationItemView$1;->agd:Lcom/android/launcher3/notification/NotificationItemView;

    invoke-static {p1}, Lcom/android/launcher3/notification/NotificationItemView;->b(Lcom/android/launcher3/notification/NotificationItemView;)Lcom/android/launcher3/notification/NotificationMainView;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/launcher3/notification/NotificationMainView;->setVisibility(I)V

    .line 196
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationItemView$1;->agd:Lcom/android/launcher3/notification/NotificationItemView;

    invoke-static {p1, v0}, Lcom/android/launcher3/notification/NotificationItemView;->a(Lcom/android/launcher3/notification/NotificationItemView;Z)Z

    return-void
.end method

.class Lcom/android/launcher3/notification/NotificationFooterLayout$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "NotificationFooterLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/notification/NotificationFooterLayout;->a(Landroid/graphics/Rect;Lcom/android/launcher3/notification/NotificationFooterLayout$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic afL:Lcom/android/launcher3/notification/NotificationFooterLayout$a;

.field final synthetic afM:Landroid/view/View;

.field final synthetic afN:Lcom/android/launcher3/notification/NotificationFooterLayout;


# direct methods
.method constructor <init>(Lcom/android/launcher3/notification/NotificationFooterLayout;Lcom/android/launcher3/notification/NotificationFooterLayout$a;Landroid/view/View;)V
    .locals 0

    .line 162
    iput-object p1, p0, Lcom/android/launcher3/notification/NotificationFooterLayout$1;->afN:Lcom/android/launcher3/notification/NotificationFooterLayout;

    iput-object p2, p0, Lcom/android/launcher3/notification/NotificationFooterLayout$1;->afL:Lcom/android/launcher3/notification/NotificationFooterLayout$a;

    iput-object p3, p0, Lcom/android/launcher3/notification/NotificationFooterLayout$1;->afM:Landroid/view/View;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 165
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationFooterLayout$1;->afL:Lcom/android/launcher3/notification/NotificationFooterLayout$a;

    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationFooterLayout$1;->afM:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/notification/b;

    invoke-interface {p1, v0}, Lcom/android/launcher3/notification/NotificationFooterLayout$a;->d(Lcom/android/launcher3/notification/b;)V

    .line 166
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationFooterLayout$1;->afN:Lcom/android/launcher3/notification/NotificationFooterLayout;

    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationFooterLayout$1;->afM:Landroid/view/View;

    invoke-static {p1, v0}, Lcom/android/launcher3/notification/NotificationFooterLayout;->a(Lcom/android/launcher3/notification/NotificationFooterLayout;Landroid/view/View;)V

    return-void
.end method

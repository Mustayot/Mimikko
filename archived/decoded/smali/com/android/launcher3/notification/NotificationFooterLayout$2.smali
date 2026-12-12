.class Lcom/android/launcher3/notification/NotificationFooterLayout$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "NotificationFooterLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/notification/NotificationFooterLayout;->S(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic afN:Lcom/android/launcher3/notification/NotificationFooterLayout;

.field final synthetic afO:I


# direct methods
.method constructor <init>(Lcom/android/launcher3/notification/NotificationFooterLayout;I)V
    .locals 0

    .line 209
    iput-object p1, p0, Lcom/android/launcher3/notification/NotificationFooterLayout$2;->afN:Lcom/android/launcher3/notification/NotificationFooterLayout;

    iput p2, p0, Lcom/android/launcher3/notification/NotificationFooterLayout$2;->afO:I

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 212
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationFooterLayout$2;->afN:Lcom/android/launcher3/notification/NotificationFooterLayout;

    invoke-virtual {p1}, Lcom/android/launcher3/notification/NotificationFooterLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    sget v0, Lcom/android/launcher3/ba$j;->divider:I

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 215
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationFooterLayout$2;->afN:Lcom/android/launcher3/notification/NotificationFooterLayout;

    invoke-virtual {p1}, Lcom/android/launcher3/notification/NotificationFooterLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget v0, p0, Lcom/android/launcher3/notification/NotificationFooterLayout$2;->afO:I

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 216
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationFooterLayout$2;->afN:Lcom/android/launcher3/notification/NotificationFooterLayout;

    invoke-virtual {p1}, Lcom/android/launcher3/notification/NotificationFooterLayout;->requestLayout()V

    return-void
.end method

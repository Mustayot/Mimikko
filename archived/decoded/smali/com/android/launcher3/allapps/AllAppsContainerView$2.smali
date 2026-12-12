.class Lcom/android/launcher3/allapps/AllAppsContainerView$2;
.super Ljava/lang/Object;
.source "AllAppsContainerView.java"

# interfaces
.implements Lcom/android/launcher3/dragndrop/b$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/allapps/AllAppsContainerView;->onLongClick(Landroid/view/View;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AX:Landroid/view/View;

.field final synthetic Og:Lcom/android/launcher3/allapps/AllAppsContainerView;

.field final synthetic Oh:Lcom/android/launcher3/dragndrop/b;


# direct methods
.method constructor <init>(Lcom/android/launcher3/allapps/AllAppsContainerView;Landroid/view/View;Lcom/android/launcher3/dragndrop/b;)V
    .locals 0

    .line 281
    iput-object p1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView$2;->Og:Lcom/android/launcher3/allapps/AllAppsContainerView;

    iput-object p2, p0, Lcom/android/launcher3/allapps/AllAppsContainerView$2;->AX:Landroid/view/View;

    iput-object p3, p0, Lcom/android/launcher3/allapps/AllAppsContainerView$2;->Oh:Lcom/android/launcher3/dragndrop/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/m$a;Lcom/android/launcher3/dragndrop/d;)V
    .locals 0

    .line 284
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView$2;->AX:Landroid/view/View;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public hk()V
    .locals 2

    .line 289
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView$2;->AX:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 290
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView$2;->Oh:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/dragndrop/b;->b(Lcom/android/launcher3/dragndrop/b$a;)V

    return-void
.end method

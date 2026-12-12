.class Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$1;
.super Ljava/lang/Object;
.source "DrawerLayout.java"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;)V
    .locals 0

    .line 339
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$1;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 1
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    .line 343
    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    .line 344
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1, p2, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->setChildInsets(Ljava/lang/Object;Z)V

    .line 345
    invoke-virtual {p2}, Landroid/view/WindowInsets;->consumeSystemWindowInsets()Landroid/view/WindowInsets;

    move-result-object p1

    return-object p1
.end method

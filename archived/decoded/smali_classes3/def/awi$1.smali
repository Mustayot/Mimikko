.class Ldef/awi$1;
.super Ljava/lang/Object;
.source "BaseFragment.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/awi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bYv:Ldef/awi;


# direct methods
.method constructor <init>(Ldef/awi;)V
    .locals 0

    .line 38
    iput-object p1, p0, Ldef/awi$1;->bYv:Ldef/awi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 41
    iget-object p2, p0, Ldef/awi$1;->bYv:Ldef/awi;

    invoke-virtual {p2, p1}, Ldef/awi;->aW(Landroid/view/View;)V

    .line 42
    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    return-void
.end method

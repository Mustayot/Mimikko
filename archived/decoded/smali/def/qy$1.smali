.class Ldef/qy$1;
.super Ljava/lang/Object;
.source "ViewTarget.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/qy;->Bn()Ldef/qy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aJg:Ldef/qy;


# direct methods
.method constructor <init>(Ldef/qy;)V
    .locals 0

    .line 111
    iput-object p1, p0, Ldef/qy$1;->aJg:Ldef/qy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    .line 114
    iget-object p1, p0, Ldef/qy$1;->aJg:Ldef/qy;

    invoke-virtual {p1}, Ldef/qy;->Bo()V

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 0

    .line 119
    iget-object p1, p0, Ldef/qy$1;->aJg:Ldef/qy;

    invoke-virtual {p1}, Ldef/qy;->Bp()V

    return-void
.end method

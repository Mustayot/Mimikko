.class public final synthetic Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$a$EPodDDwCZJikI_ioZk1pz0VRf8o;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

.field private final synthetic f$1:Landroid/support/v7/widget/RecyclerView$ViewHolder;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/support/v7/widget/RecyclerView$ViewHolder;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$a$EPodDDwCZJikI_ioZk1pz0VRf8o;->f$0:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$a$EPodDDwCZJikI_ioZk1pz0VRf8o;->f$1:Landroid/support/v7/widget/RecyclerView$ViewHolder;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$a$EPodDDwCZJikI_ioZk1pz0VRf8o;->f$0:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$a$EPodDDwCZJikI_ioZk1pz0VRf8o;->f$1:Landroid/support/v7/widget/RecyclerView$ViewHolder;

    invoke-static {v0, v1, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->lambda$EPodDDwCZJikI_ioZk1pz0VRf8o(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/support/v7/widget/RecyclerView$ViewHolder;Landroid/view/View;)Z

    move-result p1

    return p1
.end method

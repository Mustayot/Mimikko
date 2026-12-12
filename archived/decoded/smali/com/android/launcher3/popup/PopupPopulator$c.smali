.class Lcom/android/launcher3/popup/PopupPopulator$c;
.super Ljava/lang/Object;
.source "PopupPopulator.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/popup/PopupPopulator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "c"
.end annotation


# instance fields
.field private final aim:Lcom/android/launcher3/popup/PopupContainerWithArrow;

.field private final aiq:Landroid/view/View;

.field private final air:Lcom/android/launcher3/popup/b;

.field private final ais:Lcom/android/launcher3/aa;

.field private final pD:Lcom/android/launcher3/Launcher;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/popup/PopupContainerWithArrow;Landroid/view/View;Lcom/android/launcher3/popup/b;Lcom/android/launcher3/Launcher;Lcom/android/launcher3/aa;)V
    .locals 0

    .line 286
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 287
    iput-object p1, p0, Lcom/android/launcher3/popup/PopupPopulator$c;->aim:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    .line 288
    iput-object p2, p0, Lcom/android/launcher3/popup/PopupPopulator$c;->aiq:Landroid/view/View;

    .line 289
    iput-object p3, p0, Lcom/android/launcher3/popup/PopupPopulator$c;->air:Lcom/android/launcher3/popup/b;

    .line 290
    iput-object p4, p0, Lcom/android/launcher3/popup/PopupPopulator$c;->pD:Lcom/android/launcher3/Launcher;

    .line 291
    iput-object p5, p0, Lcom/android/launcher3/popup/PopupPopulator$c;->ais:Lcom/android/launcher3/aa;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 296
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupPopulator$c;->aiq:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 297
    iget-object v1, p0, Lcom/android/launcher3/popup/PopupPopulator$c;->aiq:Landroid/view/View;

    iget-object v2, p0, Lcom/android/launcher3/popup/PopupPopulator$c;->air:Lcom/android/launcher3/popup/b;

    invoke-static {v0, v1, v2}, Lcom/android/launcher3/popup/PopupPopulator;->a(Landroid/content/Context;Landroid/view/View;Lcom/android/launcher3/popup/b;)V

    .line 298
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupPopulator$c;->aiq:Landroid/view/View;

    iget-object v1, p0, Lcom/android/launcher3/popup/PopupPopulator$c;->air:Lcom/android/launcher3/popup/b;

    iget-object v2, p0, Lcom/android/launcher3/popup/PopupPopulator$c;->pD:Lcom/android/launcher3/Launcher;

    iget-object v3, p0, Lcom/android/launcher3/popup/PopupPopulator$c;->ais:Lcom/android/launcher3/aa;

    .line 299
    invoke-virtual {v1, v2, v3}, Lcom/android/launcher3/popup/b;->b(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/aa;)Landroid/view/View$OnClickListener;

    move-result-object v1

    .line 298
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

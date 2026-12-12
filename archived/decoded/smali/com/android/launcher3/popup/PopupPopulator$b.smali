.class Lcom/android/launcher3/popup/PopupPopulator$b;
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
    name = "b"
.end annotation


# instance fields
.field private final aim:Lcom/android/launcher3/popup/PopupContainerWithArrow;

.field private final ain:Lcom/android/launcher3/shortcuts/DeepShortcutView;

.field private final aio:Lcom/android/launcher3/bb;

.field private final aip:Lcom/android/launcher3/shortcuts/e;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/popup/PopupContainerWithArrow;Lcom/android/launcher3/shortcuts/DeepShortcutView;Lcom/android/launcher3/bb;Lcom/android/launcher3/shortcuts/e;)V
    .locals 0

    .line 245
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 246
    iput-object p1, p0, Lcom/android/launcher3/popup/PopupPopulator$b;->aim:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    .line 247
    iput-object p2, p0, Lcom/android/launcher3/popup/PopupPopulator$b;->ain:Lcom/android/launcher3/shortcuts/DeepShortcutView;

    .line 248
    iput-object p3, p0, Lcom/android/launcher3/popup/PopupPopulator$b;->aio:Lcom/android/launcher3/bb;

    .line 249
    iput-object p4, p0, Lcom/android/launcher3/popup/PopupPopulator$b;->aip:Lcom/android/launcher3/shortcuts/e;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 254
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupPopulator$b;->ain:Lcom/android/launcher3/shortcuts/DeepShortcutView;

    iget-object v1, p0, Lcom/android/launcher3/popup/PopupPopulator$b;->aio:Lcom/android/launcher3/bb;

    iget-object v2, p0, Lcom/android/launcher3/popup/PopupPopulator$b;->aip:Lcom/android/launcher3/shortcuts/e;

    iget-object v3, p0, Lcom/android/launcher3/popup/PopupPopulator$b;->aim:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    iget-object v3, v3, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahy:Lcom/android/launcher3/shortcuts/ShortcutsItemView;

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->a(Lcom/android/launcher3/bb;Lcom/android/launcher3/shortcuts/e;Lcom/android/launcher3/shortcuts/ShortcutsItemView;)V

    return-void
.end method

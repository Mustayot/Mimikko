.class final Lcom/android/launcher3/popup/PopupPopulator$2;
.super Ljava/lang/Object;
.source "PopupPopulator.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/popup/PopupPopulator;->a(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/aa;Landroid/os/Handler;Lcom/android/launcher3/popup/PopupContainerWithArrow;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/android/launcher3/notification/NotificationItemView;Ljava/util/List;Ljava/util/List;)Ljava/lang/Runnable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic Bo:Landroid/os/UserHandle;

.field final synthetic Jg:Lcom/android/launcher3/Launcher;

.field final synthetic ahX:Lcom/android/launcher3/notification/NotificationItemView;

.field final synthetic ahY:Ljava/util/List;

.field final synthetic ahZ:Landroid/os/Handler;

.field final synthetic aia:Landroid/content/ComponentName;

.field final synthetic aib:Ljava/util/List;

.field final synthetic aic:Ljava/util/List;

.field final synthetic aie:Lcom/android/launcher3/popup/PopupContainerWithArrow;

.field final synthetic aif:Ljava/util/List;

.field final synthetic aig:Ljava/util/List;

.field final synthetic aih:Lcom/android/launcher3/aa;


# direct methods
.method constructor <init>(Lcom/android/launcher3/notification/NotificationItemView;Lcom/android/launcher3/Launcher;Ljava/util/List;Landroid/os/Handler;Landroid/content/ComponentName;Ljava/util/List;Landroid/os/UserHandle;Ljava/util/List;Lcom/android/launcher3/popup/PopupContainerWithArrow;Ljava/util/List;Ljava/util/List;Lcom/android/launcher3/aa;)V
    .locals 0

    .line 189
    iput-object p1, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->ahX:Lcom/android/launcher3/notification/NotificationItemView;

    iput-object p2, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->Jg:Lcom/android/launcher3/Launcher;

    iput-object p3, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->ahY:Ljava/util/List;

    iput-object p4, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->ahZ:Landroid/os/Handler;

    iput-object p5, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->aia:Landroid/content/ComponentName;

    iput-object p6, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->aib:Ljava/util/List;

    iput-object p7, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->Bo:Landroid/os/UserHandle;

    iput-object p8, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->aic:Ljava/util/List;

    iput-object p9, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->aie:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    iput-object p10, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->aif:Ljava/util/List;

    iput-object p11, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->aig:Ljava/util/List;

    iput-object p12, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->aih:Lcom/android/launcher3/aa;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 192
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->ahX:Lcom/android/launcher3/notification/NotificationItemView;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 193
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->Jg:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jf()Lcom/android/launcher3/popup/a;

    move-result-object v0

    iget-object v2, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->ahY:Ljava/util/List;

    .line 194
    invoke-virtual {v0, v2}, Lcom/android/launcher3/popup/a;->t(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 195
    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v3, 0x0

    .line 196
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_0

    .line 197
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/service/notification/StatusBarNotification;

    .line 198
    new-instance v5, Lcom/android/launcher3/notification/b;

    iget-object v6, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->Jg:Lcom/android/launcher3/Launcher;

    invoke-direct {v5, v6, v4}, Lcom/android/launcher3/notification/b;-><init>(Landroid/content/Context;Landroid/service/notification/StatusBarNotification;)V

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 200
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->ahZ:Landroid/os/Handler;

    new-instance v3, Lcom/android/launcher3/popup/PopupPopulator$a;

    iget-object v4, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->ahX:Lcom/android/launcher3/notification/NotificationItemView;

    invoke-direct {v3, v4, v2}, Lcom/android/launcher3/popup/PopupPopulator$a;-><init>(Lcom/android/launcher3/notification/NotificationItemView;Ljava/util/List;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 203
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->Jg:Lcom/android/launcher3/Launcher;

    invoke-static {v0}, Lcom/android/launcher3/shortcuts/a;->aM(Landroid/content/Context;)Lcom/android/launcher3/shortcuts/a;

    move-result-object v0

    iget-object v2, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->aia:Landroid/content/ComponentName;

    iget-object v3, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->aib:Ljava/util/List;

    iget-object v4, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->Bo:Landroid/os/UserHandle;

    .line 204
    invoke-virtual {v0, v2, v3, v4}, Lcom/android/launcher3/shortcuts/a;->a(Landroid/content/ComponentName;Ljava/util/List;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v0

    .line 205
    iget-object v2, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->ahY:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x0

    goto :goto_1

    :cond_2
    iget-object v2, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->ahY:Ljava/util/List;

    .line 206
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/notification/c;

    iget-object v2, v2, Lcom/android/launcher3/notification/c;->age:Ljava/lang/String;

    .line 207
    :goto_1
    invoke-static {v0, v2}, Lcom/android/launcher3/popup/PopupPopulator;->c(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    const/4 v2, 0x0

    .line 208
    :goto_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_3

    iget-object v3, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->aic:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 209
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/shortcuts/e;

    .line 210
    new-instance v4, Lcom/android/launcher3/bb;

    iget-object v5, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->Jg:Lcom/android/launcher3/Launcher;

    invoke-direct {v4, v3, v5}, Lcom/android/launcher3/bb;-><init>(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;)V

    .line 212
    iget-object v5, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->Jg:Lcom/android/launcher3/Launcher;

    invoke-static {v3, v5, v1}, Lcom/android/launcher3/graphics/LauncherIcons;->createShortcutIcon(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;Z)Landroid/graphics/Bitmap;

    move-result-object v5

    iput-object v5, v4, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    .line 214
    iput v2, v4, Lcom/android/launcher3/bb;->zh:I

    .line 215
    iget-object v5, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->ahZ:Landroid/os/Handler;

    new-instance v6, Lcom/android/launcher3/popup/PopupPopulator$b;

    iget-object v7, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->aie:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    iget-object v8, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->aic:Ljava/util/List;

    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/launcher3/shortcuts/DeepShortcutView;

    invoke-direct {v6, v7, v8, v4, v3}, Lcom/android/launcher3/popup/PopupPopulator$b;-><init>(Lcom/android/launcher3/popup/PopupContainerWithArrow;Lcom/android/launcher3/shortcuts/DeepShortcutView;Lcom/android/launcher3/bb;Lcom/android/launcher3/shortcuts/e;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 221
    :cond_3
    :goto_3
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->aif:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_4

    .line 222
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->aif:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/android/launcher3/popup/b;

    .line 223
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->ahZ:Landroid/os/Handler;

    new-instance v8, Lcom/android/launcher3/popup/PopupPopulator$c;

    iget-object v3, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->aie:Lcom/android/launcher3/popup/PopupContainerWithArrow;

    iget-object v2, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->aig:Ljava/util/List;

    .line 224
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Landroid/view/View;

    iget-object v6, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->Jg:Lcom/android/launcher3/Launcher;

    iget-object v7, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->aih:Lcom/android/launcher3/aa;

    move-object v2, v8

    invoke-direct/range {v2 .. v7}, Lcom/android/launcher3/popup/PopupPopulator$c;-><init>(Lcom/android/launcher3/popup/PopupContainerWithArrow;Landroid/view/View;Lcom/android/launcher3/popup/b;Lcom/android/launcher3/Launcher;Lcom/android/launcher3/aa;)V

    .line 223
    invoke-virtual {v0, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 226
    :cond_4
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupPopulator$2;->ahZ:Landroid/os/Handler;

    new-instance v1, Lcom/android/launcher3/popup/PopupPopulator$2$1;

    invoke-direct {v1, p0}, Lcom/android/launcher3/popup/PopupPopulator$2$1;-><init>(Lcom/android/launcher3/popup/PopupPopulator$2;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

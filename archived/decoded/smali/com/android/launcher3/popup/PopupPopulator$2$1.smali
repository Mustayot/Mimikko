.class Lcom/android/launcher3/popup/PopupPopulator$2$1;
.super Ljava/lang/Object;
.source "PopupPopulator.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/popup/PopupPopulator$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aii:Lcom/android/launcher3/popup/PopupPopulator$2;


# direct methods
.method constructor <init>(Lcom/android/launcher3/popup/PopupPopulator$2;)V
    .locals 0

    .line 226
    iput-object p1, p0, Lcom/android/launcher3/popup/PopupPopulator$2$1;->aii:Lcom/android/launcher3/popup/PopupPopulator$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 229
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupPopulator$2$1;->aii:Lcom/android/launcher3/popup/PopupPopulator$2;

    iget-object v0, v0, Lcom/android/launcher3/popup/PopupPopulator$2;->Jg:Lcom/android/launcher3/Launcher;

    iget-object v1, p0, Lcom/android/launcher3/popup/PopupPopulator$2$1;->aii:Lcom/android/launcher3/popup/PopupPopulator$2;

    iget-object v1, v1, Lcom/android/launcher3/popup/PopupPopulator$2;->aih:Lcom/android/launcher3/aa;

    .line 230
    invoke-static {v1}, Lcom/android/launcher3/util/u;->u(Lcom/android/launcher3/aa;)Lcom/android/launcher3/util/u;

    move-result-object v1

    .line 229
    invoke-virtual {v0, v1}, Lcom/android/launcher3/Launcher;->b(Lcom/android/launcher3/util/u;)V

    return-void
.end method

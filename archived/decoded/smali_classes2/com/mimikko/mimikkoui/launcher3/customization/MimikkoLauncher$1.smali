.class Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$1;
.super Ljava/lang/Object;
.source "MimikkoLauncher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->a(Lcom/android/launcher3/widget/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ckL:Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V
    .locals 0

    .line 396
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$1;->ckL:Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 400
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$1;->ckL:Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    const/4 v1, 0x1

    const/16 v2, 0x1f4

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->a(ZILjava/lang/Runnable;)V

    return-void
.end method

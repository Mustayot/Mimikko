.class Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$5;
.super Ljava/lang/Object;
.source "MimikkoLauncher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->b(ZZZ)V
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

    .line 891
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$5;->ckL:Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 897
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$5;->ckL:Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->d(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->requestFocusFromTouch()Z

    return-void
.end method

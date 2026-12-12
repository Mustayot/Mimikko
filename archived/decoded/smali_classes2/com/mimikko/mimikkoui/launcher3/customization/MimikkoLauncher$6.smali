.class Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$6;
.super Ljava/lang/Object;
.source "MimikkoLauncher.java"

# interfaces
.implements Ldef/bfg;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->li()V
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

    .line 994
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$6;->ckL:Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afu()V
    .locals 1

    .line 998
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$6;->ckL:Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->e(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 999
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$6;->ckL:Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->f(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V

    :cond_0
    return-void
.end method

.method public afv()V
    .locals 0

    return-void
.end method

.class Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$2;
.super Ljava/lang/Object;
.source "MimikkoLauncher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->a(Ljava/util/List;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Bd:Ljava/util/List;

.field final synthetic Be:Z

.field final synthetic ckL:Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Ljava/util/List;Z)V
    .locals 0

    .line 423
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$2;->ckL:Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$2;->Bd:Ljava/util/List;

    iput-boolean p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$2;->Be:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 426
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$2;->ckL:Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$2;->Bd:Ljava/util/List;

    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$2;->Be:Z

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->a(Ljava/util/List;Z)V

    return-void
.end method

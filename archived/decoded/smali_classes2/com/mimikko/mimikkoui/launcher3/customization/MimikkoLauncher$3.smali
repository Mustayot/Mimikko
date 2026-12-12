.class Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$3;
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
.field final synthetic Bf:Landroid/animation/AnimatorSet;

.field final synthetic Bg:Ljava/util/Collection;

.field final synthetic ckL:Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Landroid/animation/AnimatorSet;Ljava/util/Collection;)V
    .locals 0

    .line 521
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$3;->ckL:Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$3;->Bf:Landroid/animation/AnimatorSet;

    iput-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$3;->Bg:Ljava/util/Collection;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 524
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$3;->Bf:Landroid/animation/AnimatorSet;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$3;->Bg:Ljava/util/Collection;

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->playTogether(Ljava/util/Collection;)V

    .line 525
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$3;->Bf:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method

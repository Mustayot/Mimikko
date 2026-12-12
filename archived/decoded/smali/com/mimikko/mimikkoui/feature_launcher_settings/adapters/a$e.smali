.class public final Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$e;
.super Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$c;
.source "BackupListAdapter.kt"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "e"
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xd
    }
    aMB = {
        0x1,
        0x0,
        0x3
    }
    aMC = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0008\u0086\u0004\u0018\u00002\u00020\u00012\u00020\u0002B\r\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0002\u0010\u0005J\u0010\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u0004H\u0016\u00a8\u0006\t"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter$MenuHolder;",
        "Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter$Holder;",
        "Landroid/view/View$OnClickListener;",
        "itemView",
        "Landroid/view/View;",
        "(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter;Landroid/view/View;)V",
        "onClick",
        "",
        "v",
        "launcher_settings_feature_release"
    }
    k = 0x1
.end annotation


# instance fields
.field final synthetic cau:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;Landroid/view/View;)V
    .locals 1
    .param p2    # Landroid/view/View;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    const-string v0, "itemView"

    invoke-static {p2, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 87
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$e;->cau:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;

    invoke-direct {p0, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$c;-><init>(Landroid/view/View;)V

    .line 90
    sget p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->action_new_backup:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object v0, p0

    check-cast v0, Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 91
    sget p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->action_restore_backup:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1    # Landroid/view/View;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "v"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 95
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    .line 96
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->action_new_backup:I

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$e;->cau:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->adQ()Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$a;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$a;->adS()V

    goto :goto_0

    .line 97
    :cond_0
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->action_restore_backup:I

    if-ne p1, v0, :cond_1

    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$e;->cau:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->adQ()Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$a;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$a;->adR()V

    :cond_1
    :goto_0
    return-void
.end method

.class public final Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$d;
.super Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$c;
.source "BackupListAdapter.kt"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;
.implements Ldef/axn$a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "d"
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
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0008\u0086\u0004\u0018\u00002\u00020\u00012\u00020\u00022\u00020\u00032\u00020\u0004B\r\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0002\u0010\u0007J\u0010\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0014H\u0016J\u0010\u0010\u0015\u001a\u00020\u00122\u0006\u0010\u0016\u001a\u00020\u0006H\u0016J\u0012\u0010\u0017\u001a\u00020\u00182\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u0006H\u0016J\u0008\u0010\u0019\u001a\u00020\u0012H\u0016R\u0016\u0010\u0008\u001a\n \t*\u0004\u0018\u00010\u00060\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\"\u0010\u000c\u001a\u0004\u0018\u00010\u000b2\u0008\u0010\n\u001a\u0004\u0018\u00010\u000b@BX\u0082\u000e\u00a2\u0006\u0008\n\u0000\"\u0004\u0008\r\u0010\u000eR\u0016\u0010\u000f\u001a\n \t*\u0004\u0018\u00010\u00100\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001a"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter$ItemHolder;",
        "Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter$Holder;",
        "Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/backup/MimikkoBackupManager$MetaLoader$Callback;",
        "Landroid/view/View$OnClickListener;",
        "Landroid/view/View$OnLongClickListener;",
        "itemView",
        "Landroid/view/View;",
        "(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter;Landroid/view/View;)V",
        "backupItem",
        "kotlin.jvm.PlatformType",
        "value",
        "Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/backup/MimikkoBackupManager$MetaLoader;",
        "mMetaLoader",
        "setMMetaLoader",
        "(Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/backup/MimikkoBackupManager$MetaLoader;)V",
        "title",
        "Landroid/widget/TextView;",
        "bind",
        "",
        "position",
        "",
        "onClick",
        "v",
        "onLongClick",
        "",
        "onMetaLoaded",
        "launcher_settings_feature_release"
    }
    k = 0x1
.end annotation


# instance fields
.field private final car:Landroid/widget/TextView;

.field private cas:Ldef/axn$a;

.field private final cat:Landroid/view/View;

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

    .line 102
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$d;->cau:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;

    invoke-direct {p0, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$c;-><init>(Landroid/view/View;)V

    const p1, 0x1020016

    .line 105
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$d;->car:Landroid/widget/TextView;

    .line 114
    sget p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->backup_item:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$d;->cat:Landroid/view/View;

    .line 117
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$d;->cat:Landroid/view/View;

    move-object p2, p0

    check-cast p2, Landroid/view/View$OnClickListener;

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 118
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$d;->cat:Landroid/view/View;

    move-object p2, p0

    check-cast p2, Landroid/view/View$OnLongClickListener;

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method private final a(Ldef/axn$a;)V
    .locals 2

    .line 109
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$d;->cas:Ldef/axn$a;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    check-cast v1, Ldef/axn$a$a;

    invoke-virtual {v0, v1}, Ldef/axn$a;->a(Ldef/axn$a$a;)V

    :cond_0
    if-eqz p1, :cond_1

    .line 110
    move-object v0, p0

    check-cast v0, Ldef/axn$a$a;

    invoke-virtual {p1, v0}, Ldef/axn$a;->a(Ldef/axn$a$a;)V

    .line 111
    :cond_1
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$d;->cas:Ldef/axn$a;

    return-void
.end method


# virtual methods
.method public adT()V
    .locals 3

    .line 135
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$d;->cat:Landroid/view/View;

    const-string v1, "backupItem"

    invoke-static {v0, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 136
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$d;->car:Landroid/widget/TextView;

    const-string v1, "title"

    invoke-static {v0, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$d;->cas:Ldef/axn$a;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ldef/axn$a;->ago()Ldef/axm;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ldef/axm;->getName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$d;->cau:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->backup_invalid:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    :goto_0
    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public kn(I)V
    .locals 2

    .line 127
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$d;->cau:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;)Ljava/util/ArrayList;

    move-result-object v0

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/axn$a;

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$d;->a(Ldef/axn$a;)V

    .line 128
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$d;->cas:Ldef/axn$a;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ldef/axn$a;->aeY()V

    .line 129
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$d;->cat:Landroid/view/View;

    const-string v0, "backupItem"

    invoke-static {p1, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 130
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$d;->car:Landroid/widget/TextView;

    const-string v0, "title"

    invoke-static {p1, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$d;->cau:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->backup_loading:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1    # Landroid/view/View;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "v"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 140
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$d;->cau:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->adQ()Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$a;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$d;->getAdapterPosition()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p1, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$a;->km(I)V

    :cond_0
    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 2
    .param p1    # Landroid/view/View;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 144
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$d;->cau:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->adQ()Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$a;

    move-result-object p1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$d;->getAdapterPosition()I

    move-result v1

    sub-int/2addr v1, v0

    invoke-interface {p1, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$a;->kl(I)V

    :cond_0
    return v0
.end method

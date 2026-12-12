.class Lcom/mimikko/user/function/main/a$1;
.super Ljava/lang/Object;
.source "MinePageFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/main/a;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dqR:Lcom/mimikko/user/function/main/a;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/main/a;)V
    .locals 0

    .line 187
    iput-object p1, p0, Lcom/mimikko/user/function/main/a$1;->dqR:Lcom/mimikko/user/function/main/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 190
    iget-object p1, p0, Lcom/mimikko/user/function/main/a$1;->dqR:Lcom/mimikko/user/function/main/a;

    invoke-static {p1}, Lcom/mimikko/user/function/main/a;->a(Lcom/mimikko/user/function/main/a;)Landroid/content/Context;

    move-result-object p1

    const-string v0, "you click SharedCardBtn"

    invoke-static {p1, v0}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    return-void
.end method

.class final Ldef/avu$2;
.super Ljava/lang/Object;
.source "ShowToastUtil.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/avu;->p(Landroid/content/Context;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic bUI:Landroid/content/Context;

.field final synthetic bUJ:I


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 103
    iput-object p1, p0, Ldef/avu$2;->bUI:Landroid/content/Context;

    iput p2, p0, Ldef/avu$2;->bUJ:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 106
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Ldef/avu$2;->bUI:Landroid/content/Context;

    const-class v2, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "showType"

    .line 107
    iget v2, p0, Ldef/avu$2;->bUJ:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 108
    iget-object v1, p0, Ldef/avu$2;->bUI:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    const/4 v0, 0x1

    .line 109
    sput-boolean v0, Ldef/avu;->bUH:Z

    return-void
.end method

.class final Ldef/avu$1;
.super Ljava/lang/Object;
.source "ShowToastUtil.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/avu;->dp(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic bUI:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 90
    iput-object p1, p0, Ldef/avu$1;->bUI:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 93
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Ldef/avu$1;->bUI:Landroid/content/Context;

    const-class v2, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "showType"

    .line 94
    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->b:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/4 v1, 0x1

    .line 95
    sput-boolean v1, Ldef/avu;->bUH:Z

    .line 96
    iget-object v1, p0, Ldef/avu$1;->bUI:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.class Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$1;
.super Ljava/lang/Object;
.source "ResolverEmuiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$1;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 77
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$1;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->c()V

    .line 78
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$1;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 79
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$1;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->handler:Landroid/os/Handler;

    const-wide/16 v1, 0x32

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

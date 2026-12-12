.class public final synthetic Ldef/-$$Lambda$awd$ZGTM3Nf7WD242msICixG5ZoUV9s;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Landroid/app/Activity;

.field private final synthetic f$1:Landroid/app/Dialog;

.field private final synthetic f$2:Lcom/mimikko/mimikkoui/task/ui/b;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Landroid/app/Dialog;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$awd$ZGTM3Nf7WD242msICixG5ZoUV9s;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Ldef/-$$Lambda$awd$ZGTM3Nf7WD242msICixG5ZoUV9s;->f$1:Landroid/app/Dialog;

    iput-object p3, p0, Ldef/-$$Lambda$awd$ZGTM3Nf7WD242msICixG5ZoUV9s;->f$2:Lcom/mimikko/mimikkoui/task/ui/b;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Ldef/-$$Lambda$awd$ZGTM3Nf7WD242msICixG5ZoUV9s;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Ldef/-$$Lambda$awd$ZGTM3Nf7WD242msICixG5ZoUV9s;->f$1:Landroid/app/Dialog;

    iget-object v2, p0, Ldef/-$$Lambda$awd$ZGTM3Nf7WD242msICixG5ZoUV9s;->f$2:Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-static {v0, v1, v2}, Ldef/awd;->lambda$ZGTM3Nf7WD242msICixG5ZoUV9s(Landroid/app/Activity;Landroid/app/Dialog;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method

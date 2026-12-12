.class final Ldef/blp$1;
.super Ljava/lang/Object;
.source "CustomSkinTaskUtils.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/task/ui/d;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/blp;->u(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 51
    iput-object p1, p0, Ldef/blp$1;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNextStep(Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 54
    iget-object p2, p0, Ldef/blp$1;->val$activity:Landroid/app/Activity;

    invoke-static {p2, p1}, Ldef/blp;->s(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method

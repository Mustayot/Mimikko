.class public final synthetic Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$ITzqwhwESg_VMn0oyHJTmcaWqdE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field private final synthetic f$0:Landroid/view/View$OnClickListener;

.field private final synthetic f$1:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View$OnClickListener;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$ITzqwhwESg_VMn0oyHJTmcaWqdE;->f$0:Landroid/view/View$OnClickListener;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$ITzqwhwESg_VMn0oyHJTmcaWqdE;->f$1:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$ITzqwhwESg_VMn0oyHJTmcaWqdE;->f$0:Landroid/view/View$OnClickListener;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$ITzqwhwESg_VMn0oyHJTmcaWqdE;->f$1:Landroid/view/View;

    invoke-static {v0, v1, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->lambda$ITzqwhwESg_VMn0oyHJTmcaWqdE(Landroid/view/View$OnClickListener;Landroid/view/View;Ljava/lang/Object;)V

    return-void
.end method

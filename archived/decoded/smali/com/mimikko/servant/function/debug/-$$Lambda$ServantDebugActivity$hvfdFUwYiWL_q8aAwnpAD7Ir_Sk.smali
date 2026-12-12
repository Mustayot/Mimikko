.class public final synthetic Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$hvfdFUwYiWL_q8aAwnpAD7Ir_Sk;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/servant/function/debug/ServantDebugActivity;

.field private final synthetic f$1:Ljava/util/List;

.field private final synthetic f$2:I

.field private final synthetic f$3:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;Ljava/util/List;ILjava/util/List;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$hvfdFUwYiWL_q8aAwnpAD7Ir_Sk;->f$0:Lcom/mimikko/servant/function/debug/ServantDebugActivity;

    iput-object p2, p0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$hvfdFUwYiWL_q8aAwnpAD7Ir_Sk;->f$1:Ljava/util/List;

    iput p3, p0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$hvfdFUwYiWL_q8aAwnpAD7Ir_Sk;->f$2:I

    iput-object p4, p0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$hvfdFUwYiWL_q8aAwnpAD7Ir_Sk;->f$3:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    iget-object v0, p0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$hvfdFUwYiWL_q8aAwnpAD7Ir_Sk;->f$0:Lcom/mimikko/servant/function/debug/ServantDebugActivity;

    iget-object v1, p0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$hvfdFUwYiWL_q8aAwnpAD7Ir_Sk;->f$1:Ljava/util/List;

    iget v2, p0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$hvfdFUwYiWL_q8aAwnpAD7Ir_Sk;->f$2:I

    iget-object v3, p0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$hvfdFUwYiWL_q8aAwnpAD7Ir_Sk;->f$3:Ljava/util/List;

    move-object v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->lambda$hvfdFUwYiWL_q8aAwnpAD7Ir_Sk(Lcom/mimikko/servant/function/debug/ServantDebugActivity;Ljava/util/List;ILjava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method

.class public final synthetic Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/-$$Lambda$MToolbar$Rx1qiL-LPNyntNoMIngTUIn_gko;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

.field private final synthetic f$1:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar$a;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar$a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/-$$Lambda$MToolbar$Rx1qiL-LPNyntNoMIngTUIn_gko;->f$0:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/-$$Lambda$MToolbar$Rx1qiL-LPNyntNoMIngTUIn_gko;->f$1:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar$a;

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/-$$Lambda$MToolbar$Rx1qiL-LPNyntNoMIngTUIn_gko;->f$0:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/-$$Lambda$MToolbar$Rx1qiL-LPNyntNoMIngTUIn_gko;->f$1:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar$a;

    invoke-static {v0, v1, p1, p2, p3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->lambda$Rx1qiL-LPNyntNoMIngTUIn_gko(Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar$a;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

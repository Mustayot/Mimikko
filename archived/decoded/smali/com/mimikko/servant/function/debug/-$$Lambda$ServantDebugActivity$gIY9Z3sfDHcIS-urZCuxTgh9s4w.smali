.class public final synthetic Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$gIY9Z3sfDHcIS-urZCuxTgh9s4w;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/servant/function/debug/ServantDebugActivity;

.field private final synthetic f$1:I

.field private final synthetic f$2:Ldef/bgh;

.field private final synthetic f$3:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;ILdef/bgh;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$gIY9Z3sfDHcIS-urZCuxTgh9s4w;->f$0:Lcom/mimikko/servant/function/debug/ServantDebugActivity;

    iput p2, p0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$gIY9Z3sfDHcIS-urZCuxTgh9s4w;->f$1:I

    iput-object p3, p0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$gIY9Z3sfDHcIS-urZCuxTgh9s4w;->f$2:Ldef/bgh;

    iput-object p4, p0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$gIY9Z3sfDHcIS-urZCuxTgh9s4w;->f$3:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    iget-object v0, p0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$gIY9Z3sfDHcIS-urZCuxTgh9s4w;->f$0:Lcom/mimikko/servant/function/debug/ServantDebugActivity;

    iget v1, p0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$gIY9Z3sfDHcIS-urZCuxTgh9s4w;->f$1:I

    iget-object v2, p0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$gIY9Z3sfDHcIS-urZCuxTgh9s4w;->f$2:Ldef/bgh;

    iget-object v3, p0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$gIY9Z3sfDHcIS-urZCuxTgh9s4w;->f$3:Ljava/util/List;

    move-object v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->lambda$gIY9Z3sfDHcIS-urZCuxTgh9s4w(Lcom/mimikko/servant/function/debug/ServantDebugActivity;ILdef/bgh;Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method

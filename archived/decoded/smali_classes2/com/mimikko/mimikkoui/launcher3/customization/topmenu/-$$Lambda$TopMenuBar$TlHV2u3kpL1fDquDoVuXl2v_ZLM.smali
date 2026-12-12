.class public final synthetic Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/-$$Lambda$TopMenuBar$TlHV2u3kpL1fDquDoVuXl2v_ZLM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;

.field private final synthetic f$1:Lcom/android/launcher3/CellLayout;

.field private final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;Lcom/android/launcher3/CellLayout;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/-$$Lambda$TopMenuBar$TlHV2u3kpL1fDquDoVuXl2v_ZLM;->f$0:Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/-$$Lambda$TopMenuBar$TlHV2u3kpL1fDquDoVuXl2v_ZLM;->f$1:Lcom/android/launcher3/CellLayout;

    iput-wide p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/-$$Lambda$TopMenuBar$TlHV2u3kpL1fDquDoVuXl2v_ZLM;->f$2:J

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/-$$Lambda$TopMenuBar$TlHV2u3kpL1fDquDoVuXl2v_ZLM;->f$0:Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/-$$Lambda$TopMenuBar$TlHV2u3kpL1fDquDoVuXl2v_ZLM;->f$1:Lcom/android/launcher3/CellLayout;

    iget-wide v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/-$$Lambda$TopMenuBar$TlHV2u3kpL1fDquDoVuXl2v_ZLM;->f$2:J

    move-object v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->lambda$TlHV2u3kpL1fDquDoVuXl2v_ZLM(Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;Lcom/android/launcher3/CellLayout;JLandroid/content/DialogInterface;I)V

    return-void
.end method

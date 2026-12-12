.class public Lcom/mimikko/mimikkoui/fetaure_note/service/NoteDrawerServiceImpl;
.super Ljava/lang/Object;
.source "NoteDrawerServiceImpl.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/ILeftDrawerService;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Landroid/view/ViewGroup;)Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;
    .locals 1

    .line 16
    new-instance v0, Lcom/mimikko/mimikkoui/fetaure_note/b;

    invoke-direct {v0, p1, p2}, Lcom/mimikko/mimikkoui/fetaure_note/b;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;)V

    return-object v0
.end method

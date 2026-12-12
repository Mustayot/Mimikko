.class public Ldef/bbc$a;
.super Landroid/webkit/WebViewClient;
.source "WebViewController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bbc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic cCj:Ldef/bbc;


# direct methods
.method public constructor <init>(Ldef/bbc;)V
    .locals 0

    .line 241
    iput-object p1, p0, Ldef/bbc$a;->cCj:Ldef/bbc;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 1

    .line 245
    iget-object p1, p0, Ldef/bbc$a;->cCj:Ldef/bbc;

    iget-object v0, p0, Ldef/bbc$a;->cCj:Ldef/bbc;

    invoke-static {v0}, Ldef/bbc;->a(Ldef/bbc;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    iput-boolean p2, p1, Ldef/bbc;->cCh:Z

    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 0

    .line 250
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.class Ldev/verlari/relapse/MainActivity$3;
.super Landroid/content/BroadcastReceiver;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/verlari/relapse/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/verlari/relapse/MainActivity;


# direct methods
.method constructor <init>(Ldev/verlari/relapse/MainActivity;)V
    .locals 0

    .line 287
    iput-object p1, p0, Ldev/verlari/relapse/MainActivity$3;->this$0:Ldev/verlari/relapse/MainActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onReceive$0$dev-verlari-relapse-MainActivity$3(Z)V
    .locals 4

    .line 294
    iget-object v0, p0, Ldev/verlari/relapse/MainActivity$3;->this$0:Ldev/verlari/relapse/MainActivity;

    invoke-virtual {v0}, Ldev/verlari/relapse/MainActivity;->probeBlocking()V

    .line 295
    if-eqz p1, :cond_0

    .line 296
    iget-object p1, p0, Ldev/verlari/relapse/MainActivity$3;->this$0:Ldev/verlari/relapse/MainActivity;

    invoke-virtual {p1}, Ldev/verlari/relapse/MainActivity;->pumpLog()V

    .line 298
    :cond_0
    iget-object p1, p0, Ldev/verlari/relapse/MainActivity$3;->this$0:Ldev/verlari/relapse/MainActivity;

    iget-object p1, p1, Ldev/verlari/relapse/MainActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Ldev/verlari/relapse/MainActivity$3;->this$0:Ldev/verlari/relapse/MainActivity;

    new-instance v1, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda31;

    invoke-direct {v1, v0}, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda31;-><init>(Ldev/verlari/relapse/MainActivity;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 301
    iget-object p1, p0, Ldev/verlari/relapse/MainActivity$3;->this$0:Ldev/verlari/relapse/MainActivity;

    iget-object p1, p1, Ldev/verlari/relapse/MainActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Ldev/verlari/relapse/MainActivity$3;->this$0:Ldev/verlari/relapse/MainActivity;

    new-instance v1, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda31;

    invoke-direct {v1, v0}, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda31;-><init>(Ldev/verlari/relapse/MainActivity;)V

    const-wide/16 v2, 0x9c4

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 302
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 290
    const-string p1, "ok"

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    .line 291
    iget-object p2, p0, Ldev/verlari/relapse/MainActivity$3;->this$0:Ldev/verlari/relapse/MainActivity;

    if-eqz p1, :cond_0

    const-string v0, "[ok] root on boot reached uid 0"

    goto :goto_0

    .line 292
    :cond_0
    const-string v0, "[!] root on boot finished without root"

    :goto_0
    if-eqz p1, :cond_1

    iget v1, p2, Ldev/verlari/relapse/MainActivity;->ACCENT:I

    goto :goto_1

    :cond_1
    const v1, -0xd47b5

    .line 291
    :goto_1
    invoke-virtual {p2, v0, v1}, Ldev/verlari/relapse/MainActivity;->log(Ljava/lang/String;I)V

    .line 293
    iget-object p2, p0, Ldev/verlari/relapse/MainActivity$3;->this$0:Ldev/verlari/relapse/MainActivity;

    new-instance v0, Ldev/verlari/relapse/MainActivity$3$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Ldev/verlari/relapse/MainActivity$3$$ExternalSyntheticLambda0;-><init>(Ldev/verlari/relapse/MainActivity$3;Z)V

    invoke-virtual {p2, v0}, Ldev/verlari/relapse/MainActivity;->bgTask(Ljava/lang/Runnable;)V

    .line 303
    return-void
.end method

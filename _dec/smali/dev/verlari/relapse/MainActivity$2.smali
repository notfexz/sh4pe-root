.class Ldev/verlari/relapse/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 264
    iput-object p1, p0, Ldev/verlari/relapse/MainActivity$2;->this$0:Ldev/verlari/relapse/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 267
    iget-object v0, p0, Ldev/verlari/relapse/MainActivity$2;->this$0:Ldev/verlari/relapse/MainActivity;

    iget-boolean v0, v0, Ldev/verlari/relapse/MainActivity;->resumed:Z

    if-nez v0, :cond_0

    .line 268
    return-void

    .line 270
    :cond_0
    iget-object v0, p0, Ldev/verlari/relapse/MainActivity$2;->this$0:Ldev/verlari/relapse/MainActivity;

    iget-boolean v0, v0, Ldev/verlari/relapse/MainActivity;->busy:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Ldev/verlari/relapse/MainActivity$2;->this$0:Ldev/verlari/relapse/MainActivity;

    iget-boolean v0, v0, Ldev/verlari/relapse/MainActivity;->paired:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldev/verlari/relapse/MainActivity$2;->this$0:Ldev/verlari/relapse/MainActivity;

    iget-boolean v0, v0, Ldev/verlari/relapse/MainActivity;->connected:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Ldev/verlari/relapse/MainActivity$2;->this$0:Ldev/verlari/relapse/MainActivity;

    iget-object v0, v0, Ldev/verlari/relapse/MainActivity;->mdns:Ldev/verlari/relapse/Mdns;

    if-eqz v0, :cond_1

    .line 271
    iget-object v0, p0, Ldev/verlari/relapse/MainActivity$2;->this$0:Ldev/verlari/relapse/MainActivity;

    invoke-virtual {v0}, Ldev/verlari/relapse/MainActivity;->autoConnect()V

    .line 273
    :cond_1
    iget-object v0, p0, Ldev/verlari/relapse/MainActivity$2;->this$0:Ldev/verlari/relapse/MainActivity;

    iget-boolean v0, v0, Ldev/verlari/relapse/MainActivity;->busy:Z

    if-nez v0, :cond_2

    .line 274
    iget-object v0, p0, Ldev/verlari/relapse/MainActivity$2;->this$0:Ldev/verlari/relapse/MainActivity;

    invoke-virtual {v0}, Ldev/verlari/relapse/MainActivity;->maybeAutoUpdate()V

    .line 276
    :cond_2
    iget-object v0, p0, Ldev/verlari/relapse/MainActivity$2;->this$0:Ldev/verlari/relapse/MainActivity;

    iget-object v0, v0, Ldev/verlari/relapse/MainActivity;->ui:Landroid/os/Handler;

    const-wide/16 v1, 0x9c4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 277
    return-void
.end method

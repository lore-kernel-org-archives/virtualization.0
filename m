Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801977;
	b=MQPPqaHINIxXphSlq0wyzspJSgWHa/z3s2dhhQjalR7oCESb0wDjYFkkxXckhbNAD3jI
	 frtg7zLwkW760UF95I3ZN9LpUHjjlHDnpUCrxN3xiTLJ5yJ/CFjurv42nm520woC07mTz
	 vZy7+MGkH33lsYGQ33BlHl9iEWcmJQxFnmahAwaIMeA7A/F12WgIB/f6kQ30QoHwddJEA
	 168lsOpSsTH8DIXckDFsId6JmDFxkDMGrva9mdBPLa5AVpnrxWMqpOYdBoOzWIEPGaMgr
	 +ekck1a/WFrmTy8xuJulrjdJEdjMefRpEFo8DO2C0UPzBR7E0G/UyHqCv05hCgYSbcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801977;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nPwWTAjs6Hyr3s8qe6XJXiDx7R3A8wSUUzdkBI461kA=;
	b=Ee356Grykx6imlfAD8PHitYNrfTtricXpWd8+ma7ZcyMjEHLmLo/tlUB4osinz/k/6SC
	 P6bO1GkhJ16KLHwoWj/n1ohSZ9rxu2P364q3snEfJZNepXLgzi97XWJC56SU/705UXPLk
	 w8DPwYZD1OzsgbcD8xCWvkGsZdUQPx/Azi68x/iy+d2l6QB7Z497nURG1itdpSkXb9fPt
	 DPLGIzp2sDZeFegNMOPb5DOVEg2V/N/9c2PMKkpXuHhvCNZeVAc0ovFkYK9rBifPZmeqB
	 kE6j8RtD2eYTpAxxCWStqeHmJYuEOPsEDbacTnGY7OxhRUGwy5eujDeq1jOm3SgZKFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rIyQnis4;
	arc=none smtp.remote-ip=95.215.58.24
Received: from mta1.migadu.com (out-24.mta1.migadu.com [95.215.58.24])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28715606A338
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 07:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28715606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rIyQnis4
X-Envelope-To: virtualization@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=sl2quLZISh5AmZNuxKgH8lQWaGhepYWUYZkEJfMgt+U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796801974; v=1; x=1797406774;
 b=rIyQnis4trWgEMV3/M+vFUT80ylPobjdNAAP+XTMSnt2QQ2lijWwtm6JN+O1r6t9RcNjWgK2
 ix6jNaqjkoGnyjs/iSBLF0YKWIWLvdjhbgts6S8YULN0dfV1Rs07/GJBE00K8l0Bx1AzesL9hcV
 ASP5lRgQMwtI2DDNY27sOml0=
X-Envelope-To: virtualization@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 4b27f78ec0f5d158;
	Wed, 09 Dec 2026 07:39:34 +0000
X-Mizu-Trace-ID: 4b27f78ec0f5d158
X-Migadu-Flow: FLOW_OUT
Date: Wed, 09 Dec 2026 07:39:29 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: k.prabhakarr84@gmail.com
CC: eperezma@redhat.com, jasowang@gmail.com, kvm@vger.kernel.org,
 linux-kernel@vger.kernel.org, mst@redhat.com, netdev@vger.kernel.org,
 syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com,
 virtualization@lists.linux.dev
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v3=5D_vhost=5Ftask=3A_don=27t_wait_?=
 =?US-ASCII?Q?for_frozen_worker_in_vhost=5Ftask=5Fstop=28=29?=
In-Reply-To: <20261209062621.899997-1-K.Prabhakarr84@gmail.com>
Message-ID: <7731AE53-4B9D-48DA-B969-C34EE5BD9393@linux.dev>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 9 December 2026 06:26:21 GMT, Prabhakar Reddy K
<k.prabhakarr84@gmail.com> wrote:
>vhost_task_stop() currently waits for the worker thread to exit by calling
>wait_for_completion(&vtsk->exited). However, vhost_task workers run as
>PF_USER_WORKER threads and call get_signal() when a signal or freeze
>request is pending.
>
>This causes an indefinite hang in the following scenario:
>1. A process holding a vhost_task worker (for example, KVM's
>   kvm-nx-lpage-recovery thread) is frozen via cgroup v1 (__refrigerator),
>   cgroup v2 (do_freezer_trap), or stopped via SIGSTOP (do_signal_stop).
>2. Another unfrozen process closes the last reference to the VM/device and
>   calls vhost_task_stop().
>3. vhost_task_stop() sets VHOST_TASK_FLAGS_STOP and wakes the worker, but
>   get_signal() immediately loops back into the freeze/stop trap without
>   returning to vhost_task_fn().
>4. complete(&vtsk->exited) is never reached, so vhost_task_stop() blocks
>   forever in D state.
>
>Fix this strictly in the signal_pending() slow path by adding
>VHOST_TASK_FLAGS_IN_SIGNAL (serialized under the existing exit_mutex) and
>reference-counting struct vhost_task with refcount_t:
>
>- Initialize vtsk->refcnt to 2 in vhost_task_create() (one reference for
>  vhost_task_stop() and one for vhost_task_fn()), releasing vtsk->task
>  and freeing vtsk via vhost_task_put() only when the last reference is
>  dropped.
>- Before entering get_signal(), vhost_task_fn() acquires exit_mutex. If
>  VHOST_TASK_FLAGS_STOP is already set, it breaks out without entering
>  get_signal(); otherwise it sets VHOST_TASK_FLAGS_IN_SIGNAL and unlocks.
>- When get_signal() returns (after thaw, SIGCONT, or SIGKILL),
>  vhost_task_fn() re-acquires exit_mutex, clears
>  VHOST_TASK_FLAGS_IN_SIGNAL, and checks VHOST_TASK_FLAGS_STOP. If a
>  fatal signal was received and STOP is not set, it marks
>  VHOST_TASK_FLAGS_KILLED and invokes handle_sigkill(). If either fatal
>  or STOP is set, it breaks out, calls complete(&vtsk->exited), drops its
>  reference via vhost_task_put(), and calls do_exit(0) without touching
>  vtsk->data again.
>- In vhost_task_stop(), while holding exit_mutex, check
>  VHOST_TASK_FLAGS_IN_SIGNAL. If set, set VHOST_TASK_FLAGS_STOP, skip
>  wake-up and wait_for_completion(&vtsk->exited), and drop its reference
>  via vhost_task_put() after unlocking exit_mutex.
>
>Keeping a reference on both sides across mutex_unlock(&vtsk->exit_mutex)
>and complete()/wait_for_completion() prevents a use-after-free if the
>worker wakes from get_signal(), contends on exit_mutex, and exits while
>vhost_task_stop() is still finishing __mutex_unlock_slowpath(). The
>!signal_pending() hot path remains completely untouched.
>
>Reported-by: syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com
>Closes: https://syzkaller.appspot.com/bug?extid=f59eab881ec20d423ab0
>Fixes: f9010dbdce91 ("fork, vhost: Use CLONE_THREAD to fix freezer/ps regression")
>Signed-off-by: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
>---
>Changes in v3:
>- Add refcount_t refcnt (initialized to 2) and vhost_task_put() so struct
>  vhost_task stays alive until both vhost_task_stop() and vhost_task_fn()
>  finish mutex_unlock(&vtsk->exit_mutex), fixing a use-after-free in
>  __mutex_unlock_slowpath() when the resuming worker contends on exit_mutex.
>- Verified with KASAN + Lockdep across cgroup v1/v2 freezer, SIGSTOP/SIGCONT,
>  SIGSTOP/SIGKILL, ptrace, multi-CPU unlock contention races, and the syzbot
>  reproducer.
>
>Changes in v2:
>- Avoid locking exit_mutex on the !signal_pending() hot path by tracking
>  VHOST_TASK_FLAGS_IN_SIGNAL strictly around get_signal().
> kernel/vhost_task.c | 68 +++++++++++++++++++++++++++++++++------------
> 1 file changed, 50 insertions(+), 18 deletions(-)
>
>diff --git a/kernel/vhost_task.c b/kernel/vhost_task.c
>index 3717885a5..622de71af 100644
>--- a/kernel/vhost_task.c
>+++ b/kernel/vhost_task.c
>@@ -4,6 +4,7 @@
>  */
> #include <linux/slab.h>
> #include <linux/completion.h>
>+#include <linux/refcount.h>
> #include <linux/sched/task.h>
> #include <linux/sched/vhost_task.h>
> #include <linux/sched/signal.h>
>@@ -11,6 +12,7 @@
> enum vhost_task_flags {
> 	VHOST_TASK_FLAGS_STOP,
> 	VHOST_TASK_FLAGS_KILLED,
>+	VHOST_TASK_FLAGS_IN_SIGNAL,
> };
> 
> struct vhost_task {
>@@ -20,10 +22,19 @@ struct vhost_task {
> 	struct completion exited;
> 	unsigned long flags;
> 	struct task_struct *task;
>-	/* serialize SIGKILL and vhost_task_stop calls */
>+	/* serialize SIGKILL, IN_SIGNAL, and vhost_task_stop calls */

???

IN_SIGNAL isnt a call! its a state. e.g. serialize SIGKILL and
stop, and guard IN_SIGNAL

> 	struct mutex exit_mutex;
>+	refcount_t refcnt;
> };
> 
>+static void vhost_task_put(struct vhost_task *vtsk)
>+{
>+	if (refcount_dec_and_test(&vtsk->refcnt)) {
>+		put_task_struct(vtsk->task);
>+		kfree(vtsk);
>+	}
>+}
>+
> static int vhost_task_fn(void *data)
> {
> 	struct vhost_task *vtsk = data;
>@@ -33,8 +44,33 @@ static int vhost_task_fn(void *data)
> 
> 		if (signal_pending(current)) {
> 			struct ksignal ksig;
>+			bool stopped, fatal;
>+
>+			mutex_lock(&vtsk->exit_mutex);
>+			stopped = test_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags);
>+			if (!stopped)
>+				set_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flags);
>+			mutex_unlock(&vtsk->exit_mutex);
>+			if (stopped)
>+				break;
> 
>-			if (get_signal(&ksig))
>+			fatal = get_signal(&ksig);
>+
>+			mutex_lock(&vtsk->exit_mutex);
>+			clear_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flags);
>+			stopped = test_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags);
>+			if (fatal && !stopped) {
>+				/*
>+				 * If a vhost_task_stop and SIGKILL race, we
>+				 * can ignore the SIGKILL. When the vhost layer
>+				 * has called vhost_task_stop it's already
>+				 * stopped new work and flushed.
>+				 */
>+				set_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags);

You would be wondering why that !stopped matters, its not just
the old race comment any more. If stop already set STOP and
returned, worker is already freed, so handle_sigkill must not
run, or it touches freed data. The changelog says do_exit
without touching data again, but the code does not say why.
Can you put that in a comment, e.g.

		/*
		 * STOP wins over SIGKILL here, and it has to.
		 * stop may already have returned and freed
		 * the worker, so data must not be touched
		 * after this point.
		 */

>+				vtsk->handle_sigkill(vtsk->data);
>+			}
>+			mutex_unlock(&vtsk->exit_mutex);
>+			if (fatal || stopped)
> 				break;
> 		}
> 
>@@ -51,18 +87,8 @@ static int vhost_task_fn(void *data)
> 			schedule();
> 	}
> 
>-	mutex_lock(&vtsk->exit_mutex);
>-	/*
>-	 * If a vhost_task_stop and SIGKILL race, we can ignore the SIGKILL.
>-	 * When the vhost layer has called vhost_task_stop it's already stopped
>-	 * new work and flushed.
>-	 */
>-	if (!test_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags)) {
>-		set_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags);
>-		vtsk->handle_sigkill(vtsk->data);
>-	}
>-	mutex_unlock(&vtsk->exit_mutex);
> 	complete(&vtsk->exited);
>+	vhost_task_put(vtsk);
> 
> 	do_exit(0);
> }
>@@ -88,20 +114,25 @@ EXPORT_SYMBOL_GPL(vhost_task_wake);
>  */
> void vhost_task_stop(struct vhost_task *vtsk)
> {
>+	bool in_signal;
>+
> 	mutex_lock(&vtsk->exit_mutex);
>+	in_signal = test_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flags);
> 	if (!test_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags)) {
> 		set_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags);
>-		vhost_task_wake(vtsk);
>+		if (!in_signal)
>+			vhost_task_wake(vtsk);
> 	}
> 	mutex_unlock(&vtsk->exit_mutex);
> 
> 	/*
> 	 * Make sure vhost_task_fn is no longer accessing the vhost_task before
>-	 * freeing it below.
>+	 * returning, unless it is blocked in get_signal() (e.g. frozen or
>+	 * stopped), in which case it will drop its ref and exit upon resuming.
> 	 */
>-	wait_for_completion(&vtsk->exited);
>-	put_task_struct(vtsk->task);
>-	kfree(vtsk);
>+	if (!in_signal)
>+		wait_for_completion(&vtsk->exited);
>+	vhost_task_put(vtsk);
> }
> EXPORT_SYMBOL_GPL(vhost_task_stop);
> 
>@@ -136,6 +167,7 @@ struct vhost_task *vhost_task_create(bool (*fn)(void *),
> 		return ERR_PTR(-ENOMEM);
> 	init_completion(&vtsk->exited);
> 	mutex_init(&vtsk->exit_mutex);
>+	refcount_set(&vtsk->refcnt, 2);
> 	vtsk->data = arg;
> 	vtsk->fn = fn;
> 	vtsk->handle_sigkill = handle_sigkill;
>

--- Thanks!

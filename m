Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.85
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004218;
	b=svqZ70XEOwkrjs3WWag+1Abf1cG7yiRf4B3rMasQOCvNI0lI7nr7mHWMYBmkPdS7ChsC
	 VvPFdD7PAMQEoXuRDD/nrFZTCp2fVcj1ExPBpA8fHCHDBv4c6gwmmLMBLMGZyAFrhLYTP
	 ex57MfrT/Sa8yvAQTotWu+U2ubPnExVBQnCnqRFgF1N/v7bCndfh4bGzFcHrHP0w+QK0R
	 kGOq3PXR9F9u//TmB/ub+cbUJctNdOgjvVOl+h/cSaU0AJUrpbJT63Ei7wNbh7kDZPpnf
	 yOclAE8wEwTrh2FXNXucRptn+vOH+SLLoEp3S11M1r/DP0QW4BV7G1SorJv4pU6JPoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004218;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=n0yajvXgRn4IP0MHIyMvTr+0NJ2ScwJZxGhXf0wHS+0=;
	b=154447+FWmEECL7iiExFt3WjI+KpKhHaqaLyO1L639V+UOeEJTyU9k0BI7MDj3TSAtIB
	 qbJ4nPyAa9/r2w8nAt4BNkSduVWRFLuhlzVchleuZNyNwut301lnwYuUdHzTrhM4U2fQy
	 DRD6WKp4Cko4Ria/q3dvji7VjNYCmzL9kSVk7LX/fg7eIO3JJFMG1bMjAdhltTwwj7u8X
	 ahDpI8XW23O1+5z2kKU2I9c6825j2VcWn/Els6ZufUNNcMTtK/Kg4NzcDdFh0W/xGFv4j
	 98T6/cYlR29ONTBdpo7e8VGKIWURAYBxrLVdjS68kqApqkyGOJEmYYDRCSTJ+jQXnXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kv0dKnek;
	arc=none smtp.remote-ip=91.218.175.85
Received: from mta0.migadu.com (out-85.mta0.migadu.com [91.218.175.85])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B8AE606A31A
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 15:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B8AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kv0dKnek
X-Envelope-To: virtualization@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=XlbBiZAMSqzKDmTjfeYHlQHQTu4mNlCK974j+OyiqMs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797004215; v=1; x=1797609015;
 b=kv0dKnekWCqSiiS3HyBBDj/GfLRsNw7y6ZUrNNQbLkq0EnkLZ5Hlb0Zdi4baYH19jOK4NQCr
 JjMcnwUbHeLxupW6GUUkb8SwnwkoYKaA5YCcq5lBwGaVkbPRCZn1OMOGZDUQrOZ6Cngk188eztZ
 TzhQ2mKIr3G+EE1LHJnMGMGw=
X-Envelope-To: virtualization@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 99af0f483c3f7c93;
	Fri, 11 Dec 2026 15:50:14 +0000
X-Mizu-Trace-ID: 99af0f483c3f7c93
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 15:50:14 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Prabhakar Reddy K <k.prabhakarr84@gmail.com>,
 "Michael S . Tsirkin" <mst@redhat.com>, Jason Wang <jasowang@gmail.com>,
 =?ISO-8859-1?Q?Eugenio_P=E9rez?= <eperezma@redhat.com>
CC: Jiaming Fan <fan.jiaming@hotmail.com>, kvm@vger.kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Prabhakar Reddy K <K.Prabhakarr84@gmail.com>,
 syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v4=5D_vhost=5Ftask=3A_don=27t_wait_?=
 =?US-ASCII?Q?for_frozen_worker_in_vhost=5Ftask=5Fstop=28=29?=
In-Reply-To: <20261211093639.74817-1-K.Prabhakarr84@gmail.com>
References: <20261211093639.74817-1-K.Prabhakarr84@gmail.com>
Message-ID: <450319E0-E927-4883-A01F-125079C407DF@linux.dev>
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

On 11 December 2026 09:36:39 GMT, Prabhakar Reddy K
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
>reference-counting struct vhost_task with refcount_t (similar to commit
>360395e8dbf9 ("io_uring/sqpoll: don't wait for the thread to exit")):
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
>Suggested-by: Jiaming Fan <fan.jiaming@hotmail.com>

Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>


>Signed-off-by: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
>---
>Changes in v4:
>- Rebase onto latest master (resolving context conflict with
>  resume_user_mode_work()).
>- Clarify exit_mutex comment to describe IN_SIGNAL as a state rather
>  than a call (Bradley Morgan).
>- Update comment in if (fatal && !stopped) to explain that !stopped
>  prevents touching freed vtsk->data after an early vhost_task_stop()
>  return (Bradley Morgan).
>- Add Suggested-by tag for Jiaming Fan and reference commit 360395e8dbf9.
>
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
>index f63ac0052..83748a429 100644
>--- a/kernel/vhost_task.c
>+++ b/kernel/vhost_task.c
>@@ -4,6 +4,7 @@
>  */
> #include <linux/slab.h>
> #include <linux/completion.h>
>+#include <linux/refcount.h>
> #include <linux/sched/task.h>
> #include <linux/sched/vhost_task.h>
> #include <linux/resume_user_mode.h>
>@@ -12,6 +13,7 @@
> enum vhost_task_flags {
> 	VHOST_TASK_FLAGS_STOP,
> 	VHOST_TASK_FLAGS_KILLED,
>+	VHOST_TASK_FLAGS_IN_SIGNAL,
> };
> 
> struct vhost_task {
>@@ -21,10 +23,19 @@ struct vhost_task {
> 	struct completion exited;
> 	unsigned long flags;
> 	struct task_struct *task;
>-	/* serialize SIGKILL and vhost_task_stop calls */
>+	/* serialize SIGKILL and vhost_task_stop, and guard IN_SIGNAL */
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
>@@ -42,8 +53,33 @@ static int vhost_task_fn(void *data)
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
>+				 * STOP wins over SIGKILL here, and it has to.
>+				 * vhost_task_stop() may already have returned
>+				 * and the caller may have freed vtsk->data, so
>+				 * it must not be touched after this point.
>+				 */
>+				set_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags);
>+				vtsk->handle_sigkill(vtsk->data);
>+			}
>+			mutex_unlock(&vtsk->exit_mutex);
>+			if (fatal || stopped)
> 				break;
> 		}
> 
>@@ -60,18 +96,8 @@ static int vhost_task_fn(void *data)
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
>@@ -97,20 +123,25 @@ EXPORT_SYMBOL_GPL(vhost_task_wake);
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
>@@ -145,6 +176,7 @@ struct vhost_task *vhost_task_create(bool (*fn)(void *),
> 		return ERR_PTR(-ENOMEM);
> 	init_completion(&vtsk->exited);
> 	mutex_init(&vtsk->exit_mutex);
>+	refcount_set(&vtsk->refcnt, 2);
> 	vtsk->data = arg;
> 	vtsk->fn = fn;
> 	vtsk->handle_sigkill = handle_sigkill;
>
>base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
>

--- Thanks!

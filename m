Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268052;
	b=THw0cNhAdz3qVAPWWPnFgW7VUnKMLZTjRDA0+YRyScA3vrf7j8pA1NgjnRc5d79taGMX
	 MGsqi31qWmk0oG1MTO021l9p4VgKPO1VOnGCpaj5tTA/UvC6bdQo7HE/QMd9TgzsOvLqL
	 QUGtWGrX3Dvb16CKEMRW8CA/7Kb5mK9Y68ypgFVLeZ8JHSWwassZUOXgCED6/R4RL0Gxl
	 YAWndDAx+wh5UVx9K7sMEEKMXwqPfrkuwnA67cA0eBpIEF87zSG4cjU+QPsLk8ugg7wuy
	 jq35u5eHmFmCGGAZm9SgBsJVFIZ1ckUXDwSNIZ0ZFZH8uyLwR4DoUH3qygi2dx40qbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268052;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5rAz6c47M7Vp2z5WZ4qsVv0AEbKKlpycWle7Iel3iZE=;
	b=OMxjkPdJZJmQj9+BQTVneWBpZ9CNMuVedMjoLVD+nE9u6dOqNHhpp32CMzK5UgyTzFX4
	 GHz8xIBs1rBwY5bZfYqoh95ORpRrWo4iv+x4jhpRuRnceZp3rOoFGgXxnYgC3aDMRYaH2
	 l2fMtA58k+U7mSbPSw1l7PVCLhPntYq7SPh8O1B4rb5E+xx8FlNnq/tb7INZ3Vk+KGLNA
	 Yu+mn0KBCiXDmmL45CGk3sCs0XkK5qSkHbdiFKHjMQWroNcYXv5F5xANTUFNR+E1nrAUF
	 gQHPgWF9OnUIYnYI9wnAD5kRMDN6mRS7C6UHtUpFbZTb+DkOZk/qqbq/uMHeiJdSepg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWnxxCqJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FED1606A684
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 17:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWnxxCqJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAD921F01565;
	Mon, 14 Dec 2026 17:07:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268052;
	bh=5rAz6c47M7Vp2z5WZ4qsVv0AEbKKlpycWle7Iel3iZE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dWnxxCqJsBs6lUPJBBj9aVkCBlnNqy9oBj2uMzq/7ghuwobyM3fGC4FWmpey27A4L
	 oI792zE7+a83kbFmbITMwRYL+cT1667ulnO0sH3tWgDcyKEYTXjb8Cd3B4CYd09a0Q
	 yKOhZRAszxv6XXBv+/h+o1iDUBmWspKlcjLyZOD5i+xA9PetTx0G/a6B+YEFIh29y4
	 O8gf04sh1nH8e0DqgQ8rhxuHpOmhmJ+fcnD7ZlmHrq/5rUWEQmsnvInvzMICswJcgv
	 yOI2QHuIiTttbmwE6t8fx4NBrnH52KYtFMhZ9OtuTR0Y1NA2iqiZUWn1uU7Hk4Nr/r
	 drNrFMWFNvP7A==
Message-ID: <sashiko-outbox-269114@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/1] drm/qxl: ping the host from a delayed work while
 release fences are pending
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5NzY2FyIE1lZ8OtYSBMw7NwZXo=?= <megia.oscar@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261214165241.150150-2-megia.oscar@gmail.com>
References: <20261214165241.150150-1-megia.oscar@gmail.com>
 <20261214165241.150150-2-megia.oscar@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 17:07:31 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] drm/qxl: premature cancel_delayed_work_sync() in
  qxl_drm_freeze()
- [High] drm/qxl: missing fence_ping_work cancel in qxl_pci_remove() and
  shutdown
- [High] drm/qxl: wrong release_count stop condition in
  qxl_fence_ping_work()
- [High] drm/qxl: mod_delayed_work() in qxl_release_ping_queue() starves
  host pings
- [Medium] drm/qxl: premature fence_ping_work teardown in
  qxl_device_fini()
- [Medium] drm/qxl: double destroy_workqueue() in qxl_device_fini() on
  probe failure
- [Medium] drm/qxl: fence_ping_wq lacks WQ_MEM_RECLAIM and gc_work uses
  system_percpu_wq
- [Medium] drm/qxl: unconditional qxl_io_notify_oom() VM exit in
  qxl_fence_wait()
- [Low] drm/qxl: inaccurate wait_event_timeout() locking claim in
  qxl_fence_wait()
--

commit 267810b44ac48368c6176fbb9d43b03fb1a72ef6
Author: =C3=93scar Meg=C3=ADa L=C3=B3pez <megia.oscar@gmail.com>

drm/qxl: ping the host from a delayed work while release fences are pending

This commit adds a per-device delayed work on a dedicated ordered workqueue
to periodically issue QXL_IO_NOTIFY_OOM and queue garbage collection while
QXL releases remain pending, and moves the one-shot qxl_io_notify_oom() call
out of the wait_event_timeout() condition in qxl_fence_wait().

> diff --git a/drivers/gpu/drm/qxl/qxl_drv.c b/drivers/gpu/drm/qxl/qxl_drv.c
> index 97df9d3d69573..f1df6ae41ea8e 100644
> --- a/drivers/gpu/drm/qxl/qxl_drv.c
> +++ b/drivers/gpu/drm/qxl/qxl_drv.c
> @@ -181,6 +181,8 @@ static int qxl_drm_freeze(struct drm_device *dev)
>  	struct qxl_device *qdev =3D to_qxl(dev);
>  	int ret;
> =20
> +	cancel_delayed_work_sync(&qdev->fence_ping_work);
> +
>  	ret =3D drm_mode_config_helper_suspend(dev);
>  	if (ret)
>  		return ret;

[Severity: High]
Can fence_ping_work be re-armed right after this cancellation and fire while
the device is suspended or resetting?

drm_fb_helper_set_suspend_unlocked() only cancels fb_helper->damage_work
inside drm_mode_config_helper_suspend(), and fence_ping_wq is allocated
without WQ_FREEZABLE:

CPU0                              kworker
qxl_drm_freeze()
  cancel_delayed_work_sync(...)
                                  drm_fb_helper_damage_work()
                                    ...
                                      qxl_release_fence_buffer_objects()
                                        qxl_release_ping_queue()
  drm_mode_config_helper_suspend()
  ...
qxl_pm_suspend()
  pci_disable_device()
  pci_set_power_state(..., PCI_D3hot)
                                  qxl_fence_ping_work()
                                    qxl_io_notify_oom()  <-- I/O in D3hot

Because the workqueue is non-freezable, a re-armed work item can issue outb=
()
to a disabled PCI I/O BAR or race with qxl_io_reset() on resume.

Canceling here also disables periodic host pings right before qxl_surf_evic=
t()
and qxl_vram_evict() wait on pending fences during suspend on an unattended
VM.  In addition, if drm_mode_config_helper_suspend() returns an error,
fence_ping_work stays canceled on the still-active device until a new fenced
command is submitted.  Moving cancel_delayed_work_sync(&qdev->fence_ping_wo=
rk)
(followed by flush_work(&qdev->gc_work)) after the eviction and ring-drain
loops, just before pci_save_state(), avoids all three issues.

[ ... ]

> diff --git a/drivers/gpu/drm/qxl/qxl_kms.c b/drivers/gpu/drm/qxl/qxl_kms.c
> index 461b7ab9ad5ca..a6431c4b56c95 100644
> --- a/drivers/gpu/drm/qxl/qxl_kms.c
> +++ b/drivers/gpu/drm/qxl/qxl_kms.c

[ ... ]

> @@ -289,6 +291,10 @@ void qxl_device_fini(struct qxl_device *qdev)
>  	if (!qdev->gc_work.func)
>  		return;
> =20
> +	cancel_delayed_work_sync(&qdev->fence_ping_work);
> +	if (qdev->fence_ping_wq)
> +		destroy_workqueue(qdev->fence_ping_wq);

[Severity: Medium]
Does tearing down fence_ping_work and fence_ping_wq at the top of
qxl_device_fini() leave the remaining teardown waits without periodic host
pings?

Immediately below, qxl_device_fini() issues a single qxl_io_notify_oom(),
waits on qdev->release_event, and calls qxl_surf_evict() and qxl_vram_evict=
(),
which wait on BO fences via qxl_fence_wait().  On an unattended VM where a
single kick does not drain all releases, those waits can time out or stall.
Moving the cancellation and destroy_workqueue() (followed by
flush_work(&qdev->gc_work)) after qxl_vram_evict() keeps pinging active unt=
il
teardown waits finish.

[Severity: Medium]
Can qdev->fence_ping_wq be double-destroyed if qxl_pci_probe() fails after
qxl_device_init()?

qxl_pci_probe() allocates qdev with devm_drm_dev_alloc().  If
qxl_modeset_init() or drm_dev_register() fails, qxl_pci_probe() calls
qxl_device_fini() directly, and devres then runs drm_dev_put() ->
qxl_drm_release() -> qxl_device_fini() a second time.  Because neither
qdev->fence_ping_wq nor qdev->gc_work.func is cleared, the second call pass=
es
the freed workqueue to destroy_workqueue(), causing a use-after-free and
double free.  Clearing qdev->fence_ping_wq after destroying it (and guarding
qxl_device_fini() against re-entry) avoids this.

> diff --git a/drivers/gpu/drm/qxl/qxl_release.c b/drivers/gpu/drm/qxl/qxl_=
release.c
> index 06979d0e8a9f0..a21f696bf87bd 100644
> --- a/drivers/gpu/drm/qxl/qxl_release.c
> +++ b/drivers/gpu/drm/qxl/qxl_release.c

[ ... ]

> @@ -56,6 +57,51 @@ static const char *qxl_get_timeline_name(struct dma_fe=
nce *fence)
>  	return "release";
>  }

[ ... ]

> +static void qxl_release_ping_queue(struct qxl_device *qdev)
> +{
> +	struct workqueue_struct *wq =3D qdev->fence_ping_wq ?: system_dfl_wq;
> +
> +	mod_delayed_work(wq, &qdev->fence_ping_work,
> +					msecs_to_jiffies(100));
> +}

[Severity: High]
Doesn't mod_delayed_work() starve fence_ping_work whenever fenced commands
arrive faster than 10 Hz?

qxl_release_fence_buffer_objects() calls qxl_release_ping_queue() on every
fenced drawing, cursor, or DRM_IOCTL_QXL_EXECBUFFER submission.  Unlike
queue_delayed_work(), mod_delayed_work() cancels the pending timer and push=
es
its 100 ms deadline forward on every call, so continuous console or desktop
output on an unattended VM keeps resetting the timer indefinitely and never
pings the host, while also adding per-command timer lock churn.  Using
queue_delayed_work() preserves the earliest 100 ms deadline.

> +
> +static void qxl_fence_ping_work(struct work_struct *work)
> +{
> +	struct qxl_device *qdev =3D container_of(to_delayed_work(work),
> +			   struct qxl_device, fence_ping_work);
> +
> +	if (!atomic_read(&qdev->release_count))
> +		return;

[Severity: High]
Can qdev->release_count reliably tell qxl_fence_ping_work() when to stop?

First, qxl_hw_surface_alloc() allocates a QXL_SURFACE_CMD_CREATE release th=
at
increments release_count and stays unreleased for the entire lifetime of the
surface, so any idle VM with a live surface keeps fence_ping_work issuing
QXL_IO_NOTIFY_OOM at 10 Hz forever.

Second, qxl_alloc_surface_release_reserved() for QXL_SURFACE_CMD_DESTROY
allocates a release without incrementing release_count, while
qxl_release_free() unconditionally decrements it.  Each surface create and
destroy cycle drifts release_count by -1: once it sits at -N, the worker lo=
ops
forever when idle (since -N !=3D 0) and exits early when N real fenced rele=
ases
are pending (since -N + N =3D=3D 0), defeating the hang fix.  Tracking acti=
ve
fenced releases with a separate counter incremented when a fence is
initialized and decremented when it signals or is freed avoids both issues.

[ ... ]

> +	qxl_io_notify_oom(qdev);
> +	qxl_queue_garbage_collect(qdev, false);
> +
> +	qxl_release_ping_queue(qdev);
> +}

[Severity: High]
Can qxl_fence_ping_work() keep issuing QXL_IO_NOTIFY_OOM and reading
release_ring MMIO after PCI device removal or during shutdown?

Neither qxl_pci_remove() nor qxl_pci_shutdown() cancels fence_ping_work, and
qxl_fence_ping_work() does not guard hardware access with
drm_dev_enter()/drm_dev_exit().  After PCI unbind or hot-unplug while any
/dev/dri/card* fd stays open (deferring qxl_drm_release() ->
qxl_device_fini()), or during shutdown/kexec where qxl_device_fini() never
runs, any live surface or pending release keeps this worker writing outb() =
to
released I/O ports every 100 ms.  Canceling fence_ping_work in
qxl_pci_remove() and qxl_pci_shutdown() and guarding hardware accesses with
drm_dev_enter()/drm_dev_exit() prevents post-remove I/O.

> +
> +void qxl_release_ping_init(struct qxl_device *qdev)
> +{
> +	qdev->fence_ping_wq =3D alloc_ordered_workqueue("qxl-fence-ping", 0);
> +	INIT_DELAYED_WORK(&qdev->fence_ping_work, qxl_fence_ping_work);
> +}

[Severity: Medium]
Should fence_ping_wq be allocated with WQ_MEM_RECLAIM, and does it actually
isolate fence signaling from system workqueue saturation?

qxl_fence_ping_work() sits on the dma_fence signaling path needed to unblock
TTM buffer eviction during memory reclaim (unlike ttm_device_init(), which
passes WQ_MEM_RECLAIM).  Without WQ_MEM_RECLAIM (and with a system_dfl_wq
fallback that also lacks it), worker creation can deadlock against memory
reclaim waiting on QXL fences.

In addition, qxl_fence_ping_work() delegates release-ring draining and
dma_fence_signal() to qxl_queue_garbage_collect(), which schedules gc_work =
on
system_percpu_wq, so saturating system workqueues still starves fence
completion even while fence_ping_wq keeps firing.

[ ... ]

> @@ -65,10 +111,17 @@ static long qxl_fence_wait(struct dma_fence *fence, =
bool intr,
>  	qdev =3D container_of(fence->extern_lock, struct qxl_device,
>  			    release_lock);
> =20
> +	/*
> +	 * Notify the host before waiting, outside any lock: the condition
> +	 * is evaluated under the release_event waitqueue lock with
> +	 * interrupts disabled, and an outb to a wedged host must not happen
> +	 * there.
> +	 */

[Severity: Low]
Is this locking explanation accurate, both here and in the commit message?

wait_event_timeout() evaluates its condition unlocked on the fast path, and
inside ___wait_event() evaluates it only after prepare_to_wait_event() has
already called spin_unlock_irqrestore(&wq_head->lock, flags).  The condition
is never evaluated under the waitqueue spinlock or with interrupts disabled.

> +	qxl_io_notify_oom(qdev);
> +
>  	if (!wait_event_timeout(qdev->release_event,
> -				(dma_fence_is_signaled(fence) ||
> -				 (qxl_io_notify_oom(qdev), 0)),
> -				timeout))
> +							dma_fence_is_signaled(fence),
> +							timeout))
>  		return 0;

[Severity: Medium]
Does calling qxl_io_notify_oom() unconditionally here regress the fast path
for already-signaled fences?

dma_fence_wait_timeout() invokes ops->wait directly without checking
dma_fence_is_signaled() first.  Previously, the logical OR in
wait_event_timeout() short-circuited when the fence was already signaled,
whereas this change forces an outb() VM exit and host OOM handling on every
wait.  Checking dma_fence_is_signaled(fence) before qxl_io_notify_oom()
preserves the zero-VM-exit fast path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214165241.1501=
50-1-megia.oscar@gmail.com?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564854;
	b=mI24MTv6FiLmlIFkRvVWUse0WGJRROLL5jFKr+dT/i2juEhPEfc2KYhTUGgZilKZiZGk
	 wqlh5Kk7HL4H3bDUna0KJ13kOMUKd7HZ3lLgsNe+HAftP1bMo1o+Z3yna0EHgNJTkF9YC
	 FKTDSEpOH0XDcurLv/o8HYlL+5Hcr3jd4GmJEsOcI68Ui+x5nrRckXPB6xUR3OGg+XkG/
	 /a94AsiX+qA97d6+LAzs2wnMN7VE4kccGQe4IxWgnkYs954B40du2ZD3jE8yhPOAr9DKR
	 7IjIdIyRSL4FEs3XxAn33StBuO6RKMZBMIxaHK/q3SHCugwjBn1iyAogqOAxjH6Eaqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564854;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ie6nHQFe/MdSFBk02vWQJ14p+H80juYQdNyauBldsaE=;
	b=M7C1YTn/vdETFv2yh8Q3UNSu/vefXC9eF1/K6dBrbf14n2aPfpvZSMNkhjBdtPbv7FXw
	 jQaNZvE4Y7BvQ8EiRcEt1iWBvGXouVqr3HuVzFBChhM8EAAOYFKFyLjhnaOK70Bc3gD5V
	 MMFjpeEFnZO+JV60t8AOO4EGZ6Ah8Vy/MIfyDUZtnTSxK0vS/pC1ILR0srtDhjHhLhhqw
	 4D2pHkqpFe2psPg/IWHOb7DQ4JZ4bxPT8iUmR/wgMe/5ulkSUi2jmzLZBPq8wci6GfX7P
	 eOGxifco5KS23ioWZN5uStQ/UrKGoknkVnXUFdAekGH8wyg+21+xxrt8VkdL8vDdUIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6MIAotJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10873606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 17:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6MIAotJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 614C91F000D9;
	Tue, 29 Dec 2026 17:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798564853;
	bh=ie6nHQFe/MdSFBk02vWQJ14p+H80juYQdNyauBldsaE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E6MIAotJpndgEhLxUUNFUNfLNCzY+GcadPN1/Eht2Gw0HHaW8kVihGcu+vxAIFjWR
	 lg+4xqcmdSEGssmJtsVdUeWLGBd3C/siwty2bL1y5KhRTKZSeYv8QXaSE1A2y2Jh54
	 tEGbJ+hrrgdEJ389xRQokJVwu6/LLGMtZoU/9lsVX73R2GqqC5B3n7BDJme570k1/v
	 26Gl7HTR3n3hMt3gO+alY6BKXGi22T6wcInZ+Jw7zhyZF1Ne2A6/KSVXVOz0YZb9Fr
	 pafZqsXev37OyRuOaPhhk/io1gII90187KMoI64kutaZ0IVf59g8H9pWCuwsAZ1RVk
	 qEMuJTwGa7kmQ==
Message-ID: <sashiko-outbox-291910@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] drm/virtio: stop the queues before deleting them on
 suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229170049.3268035-3-wahidzk0091@gmail.com>
References: <20261229170049.3268035-1-wahidzk0091@gmail.com>
 <20261229170049.3268035-3-wahidzk0091@gmail.com>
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
Date: Tue, 29 Dec 2026 17:20:52 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/virtio: virtgpu_freeze() stops ctrlq before flushing
  obj_free_work
- [Medium] drm/virtio: unlocked ctrlq.vq and cursorq.vq updates race
  with readers
- [Medium] drm/virtio: synchronize_rcu() runs after
  virtio_reset_device() in freeze
- [Medium] drm/virtio: extra qlock acquisitions in
  virtio_gpu_queue_has_room() wait loop
- [Low] drm/virtio: virtio_gpu_wait_queue() left non-static with stale
  prototype
--

commit 23dd06487b63f739978898e89843bd45782e096f
Author: Wahid Khan <wahidzk0091@gmail.com>

drm/virtio: stop the queues before deleting them on suspend

This commit stops the cursor and control virtqueues under qlock once they
drain during virtgpu_freeze(), flushes the dequeue and object-free workers
before deleting the virtqueues, and restarts the queues in
virtgpu_restore().  It also guards unlocked virtqueue kicks with RCU and
checks queue space under qlock while waiting.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virti=
o/virtgpu_drv.c
> index edd287e03e837..1b5ca5e3ce16e 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_drv.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
> @@ -219,19 +219,32 @@ static int virtgpu_freeze(struct virtio_device *vde=
v)
[ ... ]
> -	error =3D virtio_gpu_wait_queue(&vgdev->cursorq, vgdev->cursorq.vq->num=
_max);
> +	error =3D virtio_gpu_stop_queue(&vgdev->ctrlq);
>  	if (error) {
> -		DRM_ERROR("cursorq wait failed: %d\n", error);
> +		DRM_ERROR("ctrlq wait failed: %d\n", error);
>  		goto err_resume;
>  	}
> =20
>  	virtio_reset_device(vdev);
> +
> +	/* Kicks are sent without the queue lock, wait for any still running. */
> +	synchronize_rcu();

[Severity: Medium]
Should synchronize_rcu() run before virtio_reset_device(vdev)?

virtio_gpu_notify() and virtio_gpu_queue_cursor() call virtqueue_notify(vq)
under rcu_read_lock() after dropping qlock.  If a thread is preempted betwe=
en
spin_unlock() and virtqueue_notify(), virtio_gpu_stop_queue() can complete
and virtio_reset_device() can reset the device while that kick is still
pending.

virtio_reset_device() requires that no virtqueue_notify() or virtqueue_kick=
()
is in progress once it is invoked, so moving synchronize_rcu() ahead of it
drains in-flight kicks before reset while still keeping them out of
del_vqs().

> +
> +	/*
> +	 * The queues are stopped and the device cannot interrupt any more. Wait
> +	 * for workers which may still be using a virtqueue before deleting
> +	 * them, obj_free_work last as the ctrl dequeue work can schedule it.
> +	 */
> +	flush_work(&vgdev->ctrlq.dequeue_work);
> +	flush_work(&vgdev->cursorq.dequeue_work);
> +	flush_work(&vgdev->obj_free_work);

[Severity: High]
Does stopping ctrlq before flushing obj_free_work silently drop resource
unref commands on normal S3 suspend?

virtio_gpu_dequeue_ctrl_func() drops ctrlq.qlock and wakes ctrlq.ack_queue
before scheduling obj_free_work:

CPU0 (virtgpu_freeze)             CPU1 (ctrlq.dequeue_work)
virtio_gpu_stop_queue(&ctrlq)
                                  reclaim_vbufs() (num_free =3D=3D num_max)
                                  spin_unlock(&ctrlq.qlock)
                                  wake_up(&ctrlq.ack_queue)
  spin_lock(&ctrlq.qlock)
  ctrlq.stopped =3D true
  spin_unlock(&ctrlq.qlock)
                                  virtio_gpu_array_put_free_delayed()
                                    schedule_work(&obj_free_work)
virtio_reset_device(vdev)
flush_work(&obj_free_work)
  virtio_gpu_cmd_unref_resource()
    ctrlq.stopped -> -ENODEV      <-- host never receives unref
    virtio_gpu_cleanup_object()

When obj_free_work drops the final GEM reference, virtio_gpu_queue_ctrl_sgs=
()
fails with -ENODEV because ctrlq.stopped is already set, and
virtio_gpu_cmd_unref_resource() immediately runs virtio_gpu_cleanup_object(=
).
That frees guest shmem pages, host_visible_mm BAR offsets, and resource_ida
handles without sending VIRTIO_GPU_CMD_RESOURCE_UNREF (or
VIRTIO_GPU_CMD_RESOURCE_UNMAP_BLOB for mapped VRAM blobs) to the host.

Because normal S3 suspend does not run virtio_gpu_object_restore_all() on
resume, the host keeps those resources and later guest allocations can reuse
BAR offsets and resource IDs that the host still references.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.h b/drivers/gpu/drm/virti=
o/virtgpu_drv.h
> index 7ff4ba6de92c6..0d8120c7205b5 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_drv.h
> +++ b/drivers/gpu/drm/virtio/virtgpu_drv.h
[ ... ]
> @@ -465,6 +467,8 @@ void virtio_gpu_dequeue_cursor_func(struct work_struc=
t *work);
>  void virtio_gpu_panic_notify(struct virtio_gpu_device *vgdev);
>  void virtio_gpu_notify(struct virtio_gpu_device *vgdev);
>  int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int nu=
m_elem);
> +int virtio_gpu_stop_queue(struct virtio_gpu_queue *vgvq);
> +void virtio_gpu_start_queue(struct virtio_gpu_queue *vgvq);

[Severity: Low]
Can virtio_gpu_wait_queue() be made static and this prototype removed?
virtio_gpu_stop_queue() in virtgpu_vq.c is now its only caller.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio=
/virtgpu_vq.c
> index 219fa859204d2..dca1d9826bea2 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_vq.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_vq.c
[ ... ]
> +/* The virtqueue can be deleted and replaced while a caller sleeps. */
> +static bool virtio_gpu_queue_has_room(struct virtio_gpu_queue *vgvq,
> +				      unsigned int num_elem)
> +{
> +	bool ret;
> +
> +	spin_lock(&vgvq->qlock);
> +	ret =3D vgvq->stopped || vgvq->vq->num_free >=3D num_elem;
> +	spin_unlock(&vgvq->qlock);
> +
> +	return ret;
> +}

[Severity: Medium]
Does taking vgvq->qlock inside virtio_gpu_queue_has_room() add lock
contention when ctrlq or cursorq is saturated?

Previously, wait_event() in virtio_gpu_queue_ctrl_sgs() and
virtio_gpu_queue_cursor() checked vq->num_free without acquiring qlock.  Now
wait_event() calls virtio_gpu_queue_has_room() multiple times per sleep and
wakeup cycle, adding at least three extra qlock acquisitions before
re-acquiring qlock at again:/retry: (plus two per insufficient wakeup).

Because wait_event() adds non-exclusive waiters and
virtio_gpu_dequeue_ctrl_func() wakes all of them at once, multi-threaded
workloads that saturate the queue will contend on ctrlq.qlock with dequeue
reclamation and virtio_gpu_notify().  Using prepare_to_wait() before droppi=
ng
the already-held qlock (or RCU-protected pointer inspection) would avoid the
extra lock round-trips.

[ ... ]

> @@ -466,10 +510,10 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_=
gpu_device *vgdev,
>  				     int outcnt,
>  				     int incnt)
>  {
> -	struct virtqueue *vq =3D vgdev->ctrlq.vq;
> +	struct virtqueue *vq;
>  	int ret, idx;
> =20
> -	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
> +	if (!vgdev->ctrlq.vq || !drm_dev_enter(vgdev->ddev, &idx)) {
>  		virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
>  		return -ENODEV;
>  	}
[ ... ]
> @@ -621,18 +674,26 @@ void virtio_gpu_panic_notify(struct virtio_gpu_devi=
ce *vgdev)
> =20
>  void virtio_gpu_notify(struct virtio_gpu_device *vgdev)
>  {
> +	struct virtqueue *vq;
>  	bool notify;
> =20
> -	if (!vgdev->ctrlq.vq || !atomic_read(&vgdev->pending_commands))
> +	if (!atomic_read(&vgdev->pending_commands))
>  		return;
> =20
>  	spin_lock(&vgdev->ctrlq.qlock);
> +	vq =3D vgdev->ctrlq.vq;
> +	if (!vq || vgdev->ctrlq.stopped) {
> +		spin_unlock(&vgdev->ctrlq.qlock);
> +		return;
> +	}

[Severity: Medium]
Do these reads of ctrlq.vq (and the matching check in
virtio_gpu_queue_cursor()) have a data race with virtgpu_freeze() and
virtio_gpu_find_vqs()?

virtgpu_freeze() clears ctrlq.vq and cursorq.vq without holding qlock, and
virtio_gpu_find_vqs() writes the new pointers on resume without qlock, while
non-freezable workers such as delayed_fput_work can call
virtio_gpu_queue_ctrl_sgs() and virtio_gpu_notify() concurrently.  On
weakly-ordered architectures, the unlocked !vgdev->ctrlq.vq pre-check has no
acquire barrier pairing with virtio_gpu_start_queue(), so a concurrent call=
er
after resume can observe a stale NULL and spuriously drop a valid command
with -ENODEV.

Updating .vq under qlock and removing the redundant unlocked pre-checks in
virtio_gpu_queue_ctrl_sgs() and virtio_gpu_queue_cursor() would close both
the data race and the ordering gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229170049.3268=
035-1-wahidzk0091@gmail.com?part=3D2

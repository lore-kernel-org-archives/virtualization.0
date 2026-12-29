Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537343;
	b=GWdDHwXOBiOhnonfNHCsgl6xpcLRYdzUsqtpU1ZDPIIO7vPcHL7rQNYAiGiJxCqGlEZV
	 hEb1F7/9EFASUkLqgkKhFhbS5j6d8TVNH7LpcjTgE488cOe6Zeh1zabQtkqpNUDO9jT0r
	 9f+GC2g4jTYsTV2DIkf4+xxT1IXOmSJEFRvNMSHkaw1Y3LMXazu+4DHzhzSuO5WSYlmHm
	 4Lm71W1AanFA4+nObXLHvS/+WW/Zlk3DsP7G+Nr0+aLfUUYWy3walbWeVmzZGYkUmwmWR
	 3cwgkawx/CXi/BeBmZdiMYihGs50RsD4rH7i+cdrD6GB9d/TZgshx+sJvIQuBpdju2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537343;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dEuGRGW4ww00v/maXaLibG+pUDNYmuLgKY4zGNmc1lg=;
	b=WNZahYGwj4BgmiL3TFMmAu9AV5yevSlK6FbqGQLffWpVZhxDqJDu8ma8TdBaAEVmd7n2
	 nNfy6sxqlBow5FEgE1gIvcKwMfkVdUMHRt2u5StHS7aq4piRSfr++++5GSy9959DyliIt
	 vQZ0QrcB2kECbTGwVAKjQ7ueBkhXjk8nfLf85DrXNnmQU5H+BUVKZxX398Wi/9685a/b9
	 Df0Ltl+gpufrJoRWv4cbLdxJeAPe/aON7wWH29tlm0SxmZrIpay0O+Zw6zu5eBS9nJrZ6
	 2lPhDf3gYJwMWpwMEiZWNYFyD33G5kmGOxfPFts2W6mDcyQ0ITfo+/Vt1vl5txHl5Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtRi1mid;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0094606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 09:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtRi1mid
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 258381F000D9;
	Tue, 29 Dec 2026 09:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798537343;
	bh=dEuGRGW4ww00v/maXaLibG+pUDNYmuLgKY4zGNmc1lg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AtRi1mid6EUPTzoeNwWwx5irZHGS1hFhFTVltjLoW946tuih2WnOjZJ9nUtwvgDbs
	 fG5Rvu39ezozFCSr1aevebkRqJ8n2dUmxycibRLFCPm3yjJ0iBng79426Rsl1Dxi4d
	 fJ90p+jZc5sUnc1A9ywxy8QQf4APz14lPP6hVf8mCI+tUDiJ/4YF6sYgg5IOnBx5S8
	 juesQpsW7r/gTgXshgMS8M6ZGhhiYB7liSuFBjsSIXZlsd0C7YU5BqEjNGOlVlDM6H
	 lDQ3/pqOdaHhoDsd+hBeThZYzMjwgFH6RYAeUCYRfo7/1McYuCykBA6oDENrV9MUxP
	 M79u4W15GVgMg==
Message-ID: <sashiko-outbox-291332@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/virtio: don't use freed virtqueues after a
 failed resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229092616.2927058-1-wahidzk0091@gmail.com>
References: <20261229084509.2891465-1-wahidzk0091@gmail.com>
 <20261229092616.2927058-1-wahidzk0091@gmail.com>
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
Date: Tue, 29 Dec 2026 09:42:22 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] drm/virtio: permanent D-state hang in virtio_gpu_vram_mmap() on
  NULL vq
- [High] drm/virtio: permanent D-state hang in virtgpu_virtio_get_uuid()
  on NULL vq
- [Medium] drm/virtio: early return in virtgpu_freeze() breaks
  hibernation state machine
- [Medium] drm/virtio: unsynchronized vq clearing in virtgpu_freeze()
  races queue/notify
- [Medium] drm/virtio: unbind after failed resume leaks suspend_state
  and drm_device
- [Medium] drm/virtio: guest/host state desync after dropping commands
  on NULL vq
- [Medium] drm/virtio: virtio_gpu_cmd_get_capset() poisons cap_cache on
  NULL vq
- [Medium] drm/virtio: drop path races with obj_restore_lock destroy in
  deinit
- [Medium] drm/virtio: missing DMA CPU sync and flag reset in
  virtio_gpu_drop_vbuf()
- [Low] drm/virtio: leak of vbuf and objs in
  virtio_gpu_panic_queue_ctrl_sgs()
--

commit aa78f7935403ef23a6f283182ab46a13bb4b1b06
Author: Wahid Khan <wahidzk0091@gmail.com>

drm/virtio: don't use freed virtqueues after a failed resume

This patch clears ctrlq.vq and cursorq.vq in virtgpu_freeze() before
deleting the virtqueues, and checks for NULL virtqueues in command
queuing, notification, suspend, and teardown paths.  It also adds
virtio_gpu_drop_vbuf() to signal fences and release objects for commands
that cannot be queued.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virti=
o/virtgpu_drv.c
> index 52c174f9bff7f..5a1d7dcde76a5 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_drv.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
> @@ -199,6 +199,10 @@ static int virtgpu_freeze(struct virtio_device *vdev)
>  	struct virtio_gpu_device *vgdev =3D dev->dev_private;
>  	int error;
> =20
> +	/* A failed resume left nothing to suspend and no virtqueues. */
> +	if (!vgdev->ctrlq.vq)
> +		return 0;

[Severity: Medium]
Can this early return leave host resources out of sync with
vgdev->hibernated across suspend and hibernation?

If hibernation freeze unrefs host objects via
virtio_gpu_object_unref_all() and resume fails, PM_POST_HIBERNATION in
virtio_gpu_pm_notifier() still clears vgdev->hibernated.  A later S3
suspend/resume then recovers the virtqueues, skips
virtio_gpu_object_restore_all(), and commits scanouts referencing
unreffed host resources.

In the other direction, after a failed S3 resume, a later hibernation
freeze returns early without unreffing host objects, so thaw calls
virtio_gpu_object_restore_all() and re-creates resource IDs that still
exist on the host.

[ ... ]

> @@ -226,6 +230,9 @@ static int virtgpu_freeze(struct virtio_device *vdev)
>  	}
> =20
>  	virtio_reset_device(vdev);
> +	/* Commands must fail until virtgpu_restore() finds new ones. */
> +	vgdev->ctrlq.vq =3D NULL;
> +	vgdev->cursorq.vq =3D NULL;
>  	vdev->config->del_vqs(vdev);
> =20
>  	return 0;

[Severity: Medium]
Can clearing ctrlq.vq and cursorq.vq without holding qlock or flushing
the workqueues after virtio_reset_device() race with in-flight workers?

virtgpu_freeze() flushes obj_free_work and the dequeue workers before
virtio_gpu_wait_queue(), so completions arriving during the wait can
re-schedule them:

CPU0                                  CPU1 (kworker)
virtgpu_freeze()
  virtio_gpu_wait_queue()
                                      virtio_gpu_dequeue_ctrl_func()
                                        wake_up(&ctrlq.ack_queue)
                                        schedule_work(&obj_free_work)
  virtio_reset_device(vdev)
                                      obj_free_work
                                        ... -> virtio_gpu_notify()
                                          if (!vgdev->ctrlq.vq ...)
  vgdev->ctrlq.vq =3D NULL
  vdev->config->del_vqs(vdev)
                                          virtqueue_kick_prepare(
                                            vgdev->ctrlq.vq)
                                            <-- NULL dereference

virtio_gpu_notify() and virtio_gpu_panic_notify() re-read vgdev->ctrlq.vq
without re-checking it after the initial test, and
virtio_gpu_queue_ctrl_sgs(), virtio_gpu_queue_cursor(), and the dequeue
workers can similarly dereference a NULL or freed virtqueue.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_kms.c b/drivers/gpu/drm/virti=
o/virtgpu_kms.c
> index 1d4d3bf46a202..368b45779d0af 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_kms.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_kms.c
> @@ -352,8 +352,11 @@ void virtio_gpu_deinit(struct drm_device *dev)
>  	flush_work(&vgdev->cursorq.dequeue_work);
>  	flush_work(&vgdev->config_changed_work);
>  	virtio_reset_device(vgdev->vdev);
> -	virtio_gpu_reclaim_vbufs(vgdev);
> -	vgdev->vdev->config->del_vqs(vgdev->vdev);
> +	/* There are no virtqueues left after a failed resume. */
> +	if (vgdev->ctrlq.vq) {
> +		virtio_gpu_reclaim_vbufs(vgdev);
> +		vgdev->vdev->config->del_vqs(vgdev->vdev);
> +	}
>  	mutex_destroy(&vgdev->obj_restore_lock);
>  }

[Severity: Medium]
Does unbinding the driver after a failed resume leak
dev->mode_config.suspend_state and the entire drm_device?

drm_mode_config_helper_suspend() stores a duplicated state in
dev->mode_config.suspend_state, and drm_atomic_commit_init() takes a
drm_dev_get(dev) reference on it that is normally only released by
drm_mode_config_helper_resume().  When resume fails and
virtio_gpu_remove() later unbinds the device, that self-reference keeps
dev->ref above zero so drm_dev_release() and virtio_gpu_release() never
run.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio=
/virtgpu_vq.c
> index d99fb9e326e81..3dd657c703a6f 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_vq.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_vq.c
> @@ -397,6 +397,9 @@ static int virtio_gpu_panic_queue_ctrl_sgs(struct vir=
tio_gpu_device *vgdev,
>  	if (vgdev->has_indirect)
>  		elemcnt =3D 1;
> =20
> +	if (!vq)
> +		return -ENODEV;
> +
>  	if (vq->num_free < elemcnt)
>  		return -ENOMEM;

[Severity: Low]
Does returning -ENODEV here leak vbuf and, for dumb framebuffers,
vbuf->objs and its GEM reference?

Neither virtio_gpu_panic_update_dumb_bo() nor
virtio_gpu_panic_cmd_resource_flush() cleans up on a failed queue call,
so triggering drm_panic via debugfs under CONFIG_DRM_PANIC_DEBUG after a
failed resume leaks the slab entry and scanout BO reference.  Checking
!vgdev->ctrlq.vq before allocating in virtio_panic_flush() would avoid
this.

[ ... ]

> @@ -425,6 +428,30 @@ int virtio_gpu_wait_queue(struct virtio_gpu_queue *v=
gvq, unsigned int num_elem)
>  	return 0;
>  }
> =20
> +/*
> + * A command which cannot be queued still has to give up its objects and
> + * signal its fence, which would otherwise never happen.
> + */
> +static void virtio_gpu_drop_vbuf(struct virtio_gpu_device *vgdev,
> +				 struct virtio_gpu_vbuffer *vbuf,
> +				 struct virtio_gpu_fence *fence)
> +{
> +	if (fence) {
> +		dma_fence_set_error(&fence->f, -ENODEV);
> +		dma_fence_signal(&fence->f);
> +		if (fence->e) {
> +			drm_send_event(vgdev->ddev, &fence->e->base);
> +			fence->e =3D NULL;
> +		}
> +	}
> +	if (vbuf->objs) {
> +		if (fence)
> +			virtio_gpu_array_unlock_resv(vbuf->objs);
> +		virtio_gpu_array_put_free(vbuf->objs);
> +	}
> +	free_vbuf(vgdev, vbuf);
> +}

[Severity: Medium]
Should virtio_gpu_drop_vbuf() also sync the sgtable back to the CPU and
clear bo->from_host_pending when vbuf->sync_for_cpu is set?

virtio_gpu_cmd_transfer_from_host_3d() calls
dma_sync_sgtable_for_device() and sets vbuf->sync_for_cpu and
bo->from_host_pending before queuing.  Dropping the vbuf without
performing the matching dma_sync_sgtable_for_cpu() and
smp_store_release(&bo->from_host_pending, false) before unlocking leaves
DMA ownership with the device and causes later transfer-to-host ioctls
to wait unnecessarily on unrelated write fences after recovery.

> @@ -436,10 +463,8 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_g=
pu_device *vgdev,
>  	struct virtqueue *vq =3D vgdev->ctrlq.vq;
>  	int ret, idx;
> =20
> -	if (!drm_dev_enter(vgdev->ddev, &idx)) {
> -		if (fence && vbuf->objs)
> -			virtio_gpu_array_unlock_resv(vbuf->objs);
> -		free_vbuf(vgdev, vbuf);
> +	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
> +		virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
>  		return -ENODEV;
>  	}

[Severity: High]
Can dropping VIRTIO_GPU_CMD_RESOURCE_MAP_BLOB here cause a permanent
D-state hang in virtio_gpu_vram_mmap()?

virtio_gpu_cmd_map() ignores the -ENODEV return and returns 0, leaving
vram->map_state in STATE_INITIALIZING because
virtio_gpu_cmd_resource_map_cb() never runs.  When an unprivileged
render-node client then calls mmap() on the blob, virtio_gpu_vram_mmap()
sleeps forever in uninterruptible wait_event() while holding
mm->mmap_lock, which also blocks freeze_processes() on a later suspend.

Note that propagating -ENODEV from virtio_gpu_cmd_map() would also need
to reconcile objs ownership, as virtio_gpu_drop_vbuf() already frees
vbuf->objs while virtio_gpu_vram_map() calls virtio_gpu_array_put_free()
on error.

[Severity: High]
Does dropping VIRTIO_GPU_CMD_RESOURCE_ASSIGN_UUID here cause a permanent
D-state hang in virtgpu_virtio_get_uuid()?

Unlike its resp_buf allocation failure path,
virtio_gpu_cmd_resource_assign_uuid() discards -ENODEV and returns 0
without setting bo->uuid_state to STATE_ERR or waking vgdev->resp_wq.
A subsequent virtio_dma_buf_get_uuid() call on an exported BO then
blocks forever in uninterruptible wait_event(), even after a later
resume, and prevents freeze_processes() on the next suspend.

[Severity: Medium]
Can dropping VIRTIO_GPU_CMD_GET_CAPSET here permanently poison
vgdev->cap_cache?

virtio_gpu_cmd_get_capset() adds the new entry with is_valid =3D=3D 0 to
vgdev->cap_cache before queuing the command, then discards -ENODEV and
leaves it linked.  Even after a later resume restores the virtqueues,
every future DRM_IOCTL_VIRTGPU_GET_CAPS call for that capset matches the
stale entry, stalls for 5 seconds in wait_event_timeout(), and fails
with -EBUSY until driver unbind.

[Severity: Medium]
Does silently dropping commands while dev->unplugged remains false leave
guest and host protocol state permanently out of sync after a later
resume?

Creation wrappers such as virtio_gpu_cmd_create_resource() and
virtio_gpu_create_context_locked() ignore -ENODEV and still set
bo->created or vfpriv->context_created, exposing ghost resources and
contexts that do not exist on the host.  Conversely,
virtio_gpu_cmd_unref_resource() and virtio_gpu_driver_postclose()
recycle host_visible_mm nodes, resource IDs, and ctx_id values when
their destroy commands are dropped, causing collisions with live host
objects after recovery.

In addition, virtio_device_restore_priv() sets VIRTIO_CONFIG_S_FAILED on
the failed restore, which virtio_device_freeze() and
virtio_device_restore_priv() preserve across the subsequent
suspend/resume cycle.

[ ... ]

> @@ -459,10 +484,8 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_g=
pu_device *vgdev,
>  		 * synchronize_srcu() wait in drm_dev_unplug().
>  		 */
>  		if (vgdev->vqs_released) {
> -			if (fence && vbuf->objs)
> -				virtio_gpu_array_unlock_resv(vbuf->objs);
> -			free_vbuf(vgdev, vbuf);
>  			drm_dev_exit(idx);
> +			virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
>  			return -ENODEV;
>  		}
>  		goto again;

[Severity: Medium]
Can calling virtio_gpu_drop_vbuf() after drm_dev_exit(idx) race with
mutex_destroy(&vgdev->obj_restore_lock) in virtio_gpu_deinit()?

If userspace closed the BO handle while the command was waiting on a full
ctrlq, dropping the last GEM reference in virtio_gpu_drop_vbuf() locks
vgdev->obj_restore_lock after unplug teardown has already destroyed it:

CPU0                                  CPU1
virtio_gpu_queue_ctrl_sgs()
  if (vgdev->vqs_released)
    drm_dev_exit(idx)
                                      virtio_gpu_remove()
                                        drm_dev_unplug(dev)
                                        virtio_gpu_deinit(dev)
                                          mutex_destroy(
                                            &vgdev->obj_restore_lock)
    virtio_gpu_drop_vbuf()
      virtio_gpu_array_put_free()
        ... -> virtio_gpu_remove_from_restore_list()
          mutex_lock(&vgdev->obj_restore_lock)  <-- destroyed mutex

Under CONFIG_DEBUG_MUTEXES this triggers DEBUG_LOCKS_WARN_ON().  Moving
mutex_destroy(&vgdev->obj_restore_lock) to virtio_gpu_release() or using
drmm_mutex_init() would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229092616.2927=
058-1-wahidzk0091@gmail.com?part=3D1

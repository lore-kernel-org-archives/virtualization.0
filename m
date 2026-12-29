Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798578441;
	b=NwOCnrJ3yW99E/q/AZMY1RFpkfqvhMfJQxl7UkD0KNu8sfyrknG0OcCEsH8m0Yh+syep
	 4PBS3+dTGPLnMptKdcEHS3vg1Ex94yHeVs2Ny4CKb428nUGsvP+i+qFVynEXJQ8X/1+dL
	 g72j9yISLDGV68ehNEl4ZtJ6tj5KYDjGXY4sJkFnwrKSMQW48dY58lI8A6mq/eFUlypPw
	 Zp1o5Q99W/+rDQeaY61MZ9Tjgcb1K5lWTXRjnzS/BoDotsganbb3fLqNht2gjSLCwcJMS
	 Y0eioDDcwUiYKJj86x2fqUpaYjf9ogXwdOsZvAwPDXmAFvGyPbXg3sS3NFqxDbyWTiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798578441;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Kra2cgHDI9kCn7MvoJEhGXr1Ub0jhKYRxG6rcTqR2ZA=;
	b=KkHmvDYefG/VPC/S6dZ0600QfVex86HrJzsGhzGhP2DuTQzKnqDnTXlJ/+zIgx1m/JVU
	 YqOccW7HgYeP1lpnFdB/HgCbPUi4iLhW6w0vNosnZQUu/zBnCw4+fpF4N4Zf1AFxzUnYT
	 hLvpBNTLFkSOLtzHyMUy1tyTAmF5VTfxXhMpW6PzF174X+dyQT9WHRn4eCuBbdwpm/vpq
	 ZOUkzznb+KAoZXlbJYlm7PcxBUGdBNX6815d2T+JtuRcXtwcFZmbs6nizU5GEStcYvsKA
	 T0+LA+fUHoqveZIbDSQvFXfyS46yOElwisP1n0VxDBW7bYXjwmYzmoF6nSJgx99Dpdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ay2thApa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D147606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 21:07:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ay2thApa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 102EF1F000D9;
	Tue, 29 Dec 2026 21:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798578440;
	bh=Kra2cgHDI9kCn7MvoJEhGXr1Ub0jhKYRxG6rcTqR2ZA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ay2thAparjKLW5w8gRKJFfLHpjj2bxQ963DNrfSCK6BvbGBN1S91wGjWwtXXR8sUm
	 l38KTesXeQbQQbQOyLAiBJHXsGNKpXPxp+8GbN048I4kDfrgzzWCXMetKRu16P/QyT
	 toW6BpkFmO7MdFLDVJzHmTqon2Spddah7n3EZUmBOO8MmJ4jv5a/mo8TUhWlmqZMAv
	 s7eMRx086UZ/rGQh/mgLDoO9UwL3a6Vpre4qEj2RkLESV6yB2rONDc3LsIoSbZbxq1
	 i4bIAf+X4hPy+dKoMqO6Mv0PLHC91KjEtZHPvV5Lh1OJ0JOumkXibo+eiX6E4rE0f8
	 k+L5NRQ1e0HHw==
Message-ID: <sashiko-outbox-292092@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/4] drm/virtio: don't use freed virtqueues after a
 failed resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229205106.3376485-2-wahidzk0091@gmail.com>
References: <20261229205106.3376485-1-wahidzk0091@gmail.com>
 <20261229205106.3376485-2-wahidzk0091@gmail.com>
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
Date: Tue, 29 Dec 2026 21:07:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/virtio: drm_dev_exit() before virtio_gpu_drop_vbuf()
  races with deinit
--

commit 6b6a11d53d17a5a5b9e287735ff91fbfa675e317
Author: Wahid Khan <wahidzk0091@gmail.com>

drm/virtio: don't use freed virtqueues after a failed resume

This commit clears ctrlq.vq and cursorq.vq when virtgpu_freeze() deletes
them, drops commands queued while the virtqueues are gone, and completes
their fences, object references, and response waiters with errors.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio=
/virtgpu_vq.c
> index d99fb9e326e81..5e260a24c7d51 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_vq.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_vq.c

[ ... ]

> @@ -459,10 +494,8 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_g=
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
Can calling drm_dev_exit() before virtio_gpu_drop_vbuf() race with
virtio_gpu_deinit() and cause a use-after-free on vgdev->ctrlq.vq?

If another thread closes the GEM handle while CPU0 sleeps in wait_event(),
vbuf->objs holds the last reference on the object.  Once CPU0 calls
drm_dev_exit(), virtio_gpu_deinit() frees the virtqueues without clearing
vgdev->ctrlq.vq or vgdev->pending_commands and destroys
vgdev->obj_restore_lock:

CPU0 (ioctl on full ctrlq)        CPU1 (unbind / hot-unplug)
virtio_gpu_queue_ctrl_sgs()
  drm_dev_enter()
  wait_event(ack_queue, ...)
                                  virtio_gpu_remove()
                                    virtio_gpu_release_vqs()
                                      vgdev->vqs_released =3D true
                                      wake_up_all(ack_queue)
                                    drm_dev_unplug()
                                      synchronize_srcu()
  drm_dev_exit(idx)
                                    virtio_gpu_deinit()
                                      del_vqs()  /* ctrlq.vq freed */
                                      mutex_destroy(&obj_restore_lock)
  virtio_gpu_drop_vbuf()
    virtio_gpu_array_put_free()
      drm_gem_object_put()
        virtio_gpu_free_object()
          mutex_lock(&obj_restore_lock)  <-- destroyed mutex
          virtio_gpu_notify()
            virtqueue_kick_prepare(ctrlq.vq)  <-- use-after-free

When vgdev->pending_commands is non-zero (for example from an earlier
virtio_gpu_resource_create_ioctl(), which queues without notifying),
virtio_gpu_notify() sees the dangling ctrlq.vq and passes it to
virtqueue_kick_prepare() and virtqueue_notify().

Calling virtio_gpu_drop_vbuf() before drm_dev_exit(idx) would keep
virtio_gpu_deinit() from tearing down the virtqueues and obj_restore_lock
until the drop finishes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229205106.3376=
485-1-wahidzk0091@gmail.com?part=3D1

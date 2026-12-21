Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866627;
	b=WSuRAxCmO7ueUb7uqG//sfslkNR6jyYyz4s3WfAAVYdnZxrDnRYuCND3VKv3p3oNX9Ol
	 SoYjI2tWY9Igf3yxW5H0RRveIeOsf09MiIk8/z3XQVugNalCASd4xqpLwFhit/6A/E/9T
	 kHpikgbgx+dEbikfHaZUUK4hj9A0XYMOoxJYvum66owDL0ZzNssIu5Le1KmvZJiSsSmhl
	 Gn0G2QKGpurFMIBrbmnIsCLjfFQHDxD0DEU0YzCWamZts4ANGHmzBSv04PF07GwptKYsE
	 PFNc7rIKP/ScXsC6rVV3ICUHRFYPVwSgbDNnHBO5YGM8zYi4yQJ6Pr05Eam0Pex7rTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866627;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+jZ8xEoeyAkBU7Oo6oqLzB7UbsKFcPFJFKl7I5e78xE=;
	b=4yhboKLGQaQPfQJ7ql+cEFsYNUAOAaLZJ3GwTaSldT1+h4lY/KaRrxI1VhuerL/ZCZk6
	 tkwd2MciwXgNbkm6o7u+W/eaW4n+pCLAxPhsLrRp1zJ5EI+Kbm/0I67Lf7Uw/IQkwl3Je
	 bdYJU3F6PFUbUin5IPsusV/9jihWO2rFBTBFiGnndACl/xeG4RW73EBB/7+epmmHx8V2R
	 hwojxTduJzcfAbqEjuiyV+ocrNW7cV8kH58dTf0YDJgHUoECzPSMbEUwmoP8j6tkKKRdh
	 5DP/lq0iCVGkV2HMpJUF8Xf30jv4keSPl1B+bfSmvFgwkHW/Ru8SR/wudSK3tCYLLSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0e8iDSi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0825606A31A
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 15:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0e8iDSi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A7E91F000D9;
	Mon, 21 Dec 2026 15:23:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797866627;
	bh=+jZ8xEoeyAkBU7Oo6oqLzB7UbsKFcPFJFKl7I5e78xE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h0e8iDSi6WS7prhm66wYgHumUZCymUBO0Fxg0DmWcBX2Ypw7E/woMYBBcnIWw7+TS
	 lYc3xuQuNXEGkZdxoyvRLKJTOvObTAIFUoxqZgdoKXuTiGsloM6JBf57mDBaqCzEi5
	 2lTKI1HZpPwrDiBjWBnHELHd4RC2Z6I7ZrTAhKS/q4bzz/A0uWbnBz6venj6hTaOjr
	 AScNghEpDknfkXnEKpL02ltzhi0x438cSrTsFfEVhgd0+6L0wxuGzgTg4Id2Ipxvuc
	 JIvdoGMl3rhKokHPgoNmp4YCzg3VklTr646fDuCbQv5WCSy3H/OakDCdPMnepYtNZu
	 S1dMbTnPgwVxA==
Message-ID: <sashiko-outbox-281884@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/virtio: Hold reservation lock in vram_mmap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dorinda Bassey" <dbassey@redhat.com>, dri-devel@lists.freedesktop.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261221150245.3362462-1-dbassey@redhat.com>
References: <20261221150245.3362462-1-dbassey@redhat.com>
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
Date: Mon, 21 Dec 2026 15:23:46 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/virtio: holding dma_resv_lock across failed deferred map
  hangs forever
- [Medium] drm/virtio: virtio_gpu_vram_mmap() holds dma_resv_lock()
  across IPC/remap
- [Low] drm/virtio: dead error check on dma_resv_lock() in
  virtio_gpu_vram_mmap()
--

commit 84abc066fe08afe30c85b91d868ef34769bd51c7
Author: Dorinda Bassey <dbassey@redhat.com>

drm/virtio: Hold reservation lock in vram_mmap

This commit acquires obj->resv in virtio_gpu_vram_mmap() around
virtio_gpu_vram_map_deferred(), the wait for mapping completion, and
io_remap_pfn_range().

> diff --git a/drivers/gpu/drm/virtio/virtgpu_vram.c b/drivers/gpu/drm/virt=
io/virtgpu_vram.c
> index 01241ce4d07cd..3067c7ea5b680 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_vram.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_vram.c
> @@ -45,14 +45,20 @@ static int virtio_gpu_vram_mmap(struct drm_gem_object=
 *obj,
>  	if (!(bo->blob_flags & VIRTGPU_BLOB_FLAG_USE_MAPPABLE))
>  		return -EINVAL;
> =20
> +	ret =3D dma_resv_lock(obj->resv, NULL);
> +	if (ret)
> +		return ret;

[Severity: Low]
Should this use dma_resv_lock_interruptible(obj->resv, NULL) instead of
dma_resv_lock()?  With a NULL ww_acquire_ctx, dma_resv_lock() waits
uninterruptibly and always returns 0, making the error check unreachable de=
ad
code and preventing signals from interrupting a contended mmap().

> =20
>  	virtio_gpu_vram_map_deferred(vram);
> =20
>  	if (vram->map_state =3D=3D STATE_INITIALIZING)
>  		virtio_gpu_notify(vgdev);
> =20
>  	wait_event(vgdev->resp_wq, vram->map_state !=3D STATE_INITIALIZING);

[Severity: High]
Can holding obj->resv across virtio_gpu_vram_map_deferred() and wait_event()
permanently deadlock other processes sharing this buffer?

An unprivileged user can create a deferred-mapping blob larger than
host_visible_region.len because verify_blob() does not bound its size.  On
mmap(), virtio_gpu_vram_map_deferred() discards the error without updating
vram->map_state, leaving wait_event() stuck forever with obj->resv held.

Any other process or KMS commit sharing the BO (such as
virtio_gpu_prepare_imported_obj()) then blocks forever in dma_resv_lock().
Device unplug hits the same hang because virtio_gpu_cmd_map() ignores -ENOD=
EV
and virtio_gpu_release_vqs() never wakes vgdev->resp_wq.

[ ... ]

>  	ret =3D io_remap_pfn_range(vma, vma->vm_start,
>  				 (vram->vram_node.start >> PAGE_SHIFT) + vma->vm_pgoff,
>  				 vm_size, vma->vm_page_prot);
> +
> +	dma_resv_unlock(obj->resv);
>  	return ret;

[Severity: Medium]
Does holding obj->resv across virtio_gpu_vram_map_deferred(), the host
mapping wait, and io_remap_pfn_range() introduce avoidable lock contention?

virtio_gpu_vram_map_deferred() unconditionally takes the global map_lock ev=
en
for already-mapped BOs, and wait_event() blocks on a host round-trip.
Concurrent virtio_gpu_execbuffer_ioctl(), virtio_gpu_resource_flush(), and
partial mmaps on the same BO then stall behind host IPC and PTE population.

Conversely, because virtio_gpu_vram_mmap() runs under write mm->mmap_lock,
contending on obj->resv with a holder sleeping on vgdev->ctrlq.ack_queue
stalls page faults across the whole process.  Deferring PTE population to a
.fault handler and skipping map_lock on mapped BOs would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221150245.3362=
462-1-dbassey@redhat.com?part=3D1

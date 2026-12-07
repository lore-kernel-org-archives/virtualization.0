Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627649;
	b=FHpSsrbUMpvyNyXydnFM3ZCOdgGQG5haT6fwLRfN+ifjMPwlk0jKcN4UsKl2LAS5pIDQ
	 TzlWRH2UkIokCrcxaYHwL2ZcUYjc+5ODVoGr6PIJ44+D3b27+I+lFyq+cnDuBltqeIaBT
	 K9ub6Ft7ekPk4exORiUw6vdPXc5Aj05MJq2UqIa7ZurK8jpZ8a4kQeSTZd8NHZIDNsbYq
	 7qneusb2RpmQ/HpNU8iN4UvRd5szHIa+qy+0ZhbFZINSezllABk1zAKIUCC3+flCPMX29
	 P5whpwWPU6GcrvJMSyWoee7GvbTYHgBZM1xIw6jvBogCSu0kJ9RkhrFKWNsEulEVz9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627649;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nOqr+PZW4uKkRSfPKrzfae40nZm5fGFavNl9TZmnZyg=;
	b=1jmvG7oJ4H8EVNPG5fgDQmiX0T/U6oM9G+roP6F44Np2iZPPITKceJKi1/m42CzXOwLt
	 XZ6+YYfoQGLA/Oj4ILzoYBSI26Pkt4zcof/7hXWnIWel5hKE6XLVfv040+r+lvsELnYk8
	 R5sAAffja1hUtU2IgYsSlixJs73+1w6u66aL+AZqze0Az4B6juoybTiSsH/jwi2jKRq6B
	 6fF255G65Q2JHT3HAHEUJLORhw/pCyfvRbmSha0M+6dt/IpuLwKotO4biBBqL24hePErD
	 cK9XmHfmUjB5HsImEi0JT66h4OETmVJ7+5Wg+0HBDA4jHsR2w8P8eefUpJJfeoGEaYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2382Snd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C423606A31F
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 07:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2382Snd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B1151F0093B;
	Mon,  7 Dec 2026 07:14:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796627648;
	bh=nOqr+PZW4uKkRSfPKrzfae40nZm5fGFavNl9TZmnZyg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d2382SndAAWTdW7VGZmRhYwwkNByQiFUimJ0SMC9iM6Rd9fK0dZEgUP2JyYCcPUck
	 nQRRhKb/HyD3qZrryLOrUpSHgwvLfNlvRpIxO/wMGrCOWhf1zDHPKpBcEmiUN2oBHQ
	 xSU1j5aQaHMpAUcR+GYfWww584T16Yk9d3fXraEMZ/+r4ptCD2jnn4uj1TnxfvwUBi
	 2L+0zfHVNBfW5ZPp97ds6jqh/HmUKl5BKKDli1FFP//cW3FLI+SBFiL6Ojd8yfbMhB
	 JZoL9/0CaW50v52axBdu2lT3Xai+499SNKeXo1SHJy2ZofD9JzzlaiDEd70AUd6FgI
	 MC06hFqspaEaA==
Message-ID: <sashiko-outbox-253459@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/virtio: release vbuf->objs on control queue
 submission failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261207065318.514-3-luob87709@gmail.com>
References: <20261207065318.514-1-luob87709@gmail.com>
 <20261207065318.514-3-luob87709@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:14:07 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/virtio: missing Fixes trailer for commit a46991b334f6
--

commit 47fda7044f0a37b55cf4727dda04e875433bfea2
Author: Bin Luo <luob87709@gmail.com>

> drm/virtio: release vbuf->objs on control queue submission failure
>
> Callers of virtio_gpu_queue_ctrl_buffer() and
> virtio_gpu_queue_fenced_ctrl_buffer() that attach a GEM object array to
> vbuf->objs transfer ownership of that reference array to the submission
> path and do not free vbuf->objs on error.
>
> When virtio_gpu_queue_ctrl_sgs() aborts because drm_dev_enter() fails or
> vgdev->vqs_released is set during device unplug, it unlocks the
> reservation objects (if fenced) and calls free_vbuf(), but never calls
> virtio_gpu_array_put_free(vbuf->objs).  Similarly, when vmalloc_to_sgt()
> fails in virtio_gpu_queue_fenced_ctrl_buffer(), both vbuf and vbuf->objs
> are leaked.
>
> Under concurrent userspace submissions (such as
> DRM_IOCTL_VIRTGPU_TRANSFER_TO_HOST) during PCI unbind, leaking
> vbuf->objs pins the GEM objects past device removal and triggers:
>
>   Memory manager not clean during takedown.
>   WARNING: drivers/gpu/drm/drm_mm.c:965 at drm_mm_takedown+0x40/0x60
>   Call Trace:
>    drm_managed_release+0x155/0x450
>    drm_dev_put.part.0+0x94/0xe0
>    virtio_dev_remove+0xbf/0x1f0
>
> Fix this by saving vbuf->objs before freeing vbuf and releasing it with
> virtio_gpu_array_put_free() (after drm_dev_exit() where applicable) on
> all three error paths, and freeing vbuf in the !sgt error path.
>
> Found and reproduced on v7.4-rc4 in QEMU KVM under concurrent
> DRM_IOCTL_VIRTGPU_TRANSFER_TO_HOST traffic and PCI driver unbind/bind
> (46/46 cycles triggered drm_mm_takedown() before the fix; 0/119 cycles
> after).
>
> Fixes: b1df3a2b24a9 ("drm/virtio: add drm_driver.release callback.")
> Fixes: e1218b8c0cc1 ("drm/virtio: Use vmalloc for command buffer allocati=
ons.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>

[Severity: Low]
The vgdev->vqs_released abort path in virtio_gpu_queue_ctrl_sgs() was
introduced separately without releasing vbuf->objs.  Should this also
include:

  Fixes: a46991b334f6 ("drm/virtio: abort virtqueue wait on device removal =
to avoid hung task")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207065318.514-=
1-luob87709@gmail.com?part=3D2

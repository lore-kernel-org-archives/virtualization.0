Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076811;
	b=i+YzNu8bClxWOmW/iyaFxgr5f7jTZhpQbctJ3Bw1lxH+teOURu8eEfiFV1NhQm00JCRn
	 rj+yhygDUgwJU74FqrXjRnlALUVUT0BjCVdCgAXuHnB7qKEDHVKejd+BMUwZUTNAT+XKw
	 vSdeWDMflfA7b9wEDxC1AdDlxEzWoxkndftgjD+rBbyDStOLEVhHmLVEp90dNH/tEAFCc
	 VqMRQzm70K0e83+KVPEp+s7XmpFEbWBc5kcH2y2xuaRGSZbrIfrb2qIz3zcOW9M5sCBlF
	 yfE3Bap8LebIrZkBYgm+O1Qn/rIeGv1BWbTvDPTNJi28+9FGBWQd132dL+BFOYFh5Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076811;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=grSNpIrDNl7XpwFEnhHRTYt29XGut/YefRgcNaqhoBI=;
	b=hcJvs8NoVBIZcCImgcDPEL/mQyH54y5K15usAty65FuALNVTaaapGgJz6EgOhdIM6vH8
	 zaoedxfukYa9qIrz3QQG8JQckR2pcWeyBtah7go5As4xTAMXC8jsluS0YSuDg6JhFKSmn
	 tvrV6IOGVzjq5a6BDbFsHW+suAAXe+aLzMCjiG25yzyeAP4Cbvr0rXKW/XCjzWHyFnFAr
	 xihsvVdWgeOinYqX71r2bZDckaQHrZ5WWlDLzysD1nKL6WWr7zxCTwBcUrdAnZoqGuLZP
	 S9SyHd1cXP4PohhUTmhfpDJaoOiwhnQr1VmwthoW75UTmm4abXlH/lRq7CTdgmKJ2yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rh83is8Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2639D606A31A
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 01:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rh83is8Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 870C31F000D9;
	Thu, 24 Dec 2026 01:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798076810;
	bh=grSNpIrDNl7XpwFEnhHRTYt29XGut/YefRgcNaqhoBI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rh83is8YhpA3AL0kzPFLDuDxbd+zmZhnYlLiq13MphrQy/pUASRsU1J0CnrE1D2m8
	 kBWjgAu2t4LQsB4kzMFQkx+9bUOLzCZiVE9JlfhfRSmPz/+V1SseMH0gL59ycrLfvU
	 yC2gPBjslrRqYlEiyepcXJPgRrfMv6Q1lpkFpLHzqOSV1xb2PSViJwYXHIC9NDi+ul
	 vOX3qsk7F0aSGgIqjXRNK66mKB/V4UNXCxaQtXeivTDpXeKQkBhZTbFLxMsGwmGXS4
	 2alh8Swt6i4sQ/WqIYk0O441ORaJsZPPb8HoE1Rl7O3IRboKgL/+L+v8Vws42TwQJ1
	 vb2aMfxfWhOFw==
Message-ID: <sashiko-outbox-286735@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] drm/virtio: Fix silent error in
 vram_map_deferred()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dorinda Bassey" <dbassey@redhat.com>, dri-devel@lists.freedesktop.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261224013529.3536069-1-dbassey@redhat.com>
References: <20261224013529.3536069-1-dbassey@redhat.com>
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
Date: Thu, 24 Dec 2026 01:46:50 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/virtio: sticky STATE_ERR in
  virtio_gpu_vram_map_deferred() breaks retries
- [Medium] drm/virtio: virtio_gpu_vram_map_deferred() writes map_state
  unlocked
- [Medium] drm/virtio: virtio_gpu_vram_map_deferred() leaves map_state
  stale on retry
- [Low] drm/virtio: missing Fixes trailer for commit 4c26e162947f
--

commit 4cd39231bad043ff33d54481fade18f09203e9af
Author: Dorinda Bassey <dbassey@redhat.com>

> drm/virtio: Fix silent error in vram_map_deferred()
>
> virtio_gpu_vram_map_deferred() discards the return value
> from virtio_gpu_vram_map(). If the map fails (e.g. blob
> larger than host_visible_region), map_state stays at
> STATE_INITIALIZING and the subsequent wait_event() in
> virtio_gpu_vram_mmap() hangs forever in uninterruptible
> sleep.
>
> Set map_state to STATE_ERR on failure so callers detect
> the error immediately.
>
> Signed-off-by: Dorinda Bassey <dbassey@redhat.com>

[Severity: Low]
This fixes a bug introduced when deferred mapping was added.  Should this
include:

  Fixes: 4c26e162947f ("drm/virtio: Extend blob UAPI with deferred-mapping =
hinting")

> diff --git a/drivers/gpu/drm/virtio/virtgpu_vram.c b/drivers/gpu/drm/virt=
io/virtgpu_vram.c
> index 01241ce4d07cd..20bba087e8f5f 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_vram.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_vram.c
> @@ -245,11 +245,16 @@ int virtio_gpu_vram_create(struct virtio_gpu_device=
 *vgdev,
> =20
>  void virtio_gpu_vram_map_deferred(struct virtio_gpu_object_vram *vram)
>  {
> +	int ret;
> +
>  	if (!(vram->base.blob_flags & VIRTGPU_BLOB_FLAG_USE_MAPPABLE))
>  		return;
> =20
>  	mutex_lock(&map_lock);
> -	if (!drm_mm_node_allocated(&vram->vram_node))
> -		virtio_gpu_vram_map(&vram->base);
> +	if (!drm_mm_node_allocated(&vram->vram_node)) {
> +		ret =3D virtio_gpu_vram_map(&vram->base);
> +		if (ret)
> +			vram->map_state =3D STATE_ERR;
> +	}

[Severity: Medium]
Can leaving vram->map_state set to STATE_ERR break mmap() retries after a
transient -ENOSPC from drm_mm_insert_node()?

When virtio_gpu_vram_map() fails, vram->vram_node stays unallocated.  A
retry allocates vram_node, takes a GEM reference, and queues the map
command, but virtio_gpu_vram_mmap() still sees STATE_ERR and returns
-EINVAL, pinning the aperture space and reference until another kick.

Converting ret to STATE_ERR also collapses -ENOSPC and -ENOMEM into
-EINVAL instead of propagating the error like virtio_gpu_vram_create().
Returning ret from virtio_gpu_vram_map_deferred() and checking it in
virtio_gpu_vram_mmap() avoids modifying map_state on failure.

[Severity: Medium]
Should this write to vram->map_state take vgdev->host_visible_lock?

struct virtio_gpu_device documents host_visible_lock as protecting
map_state, and virtio_gpu_cmd_resource_map_cb() updates it under that
lock.  Two threads racing on mmap() of the same BO when mapping fails
trigger a data race on vram->map_state:

CPU0                                 CPU1
virtio_gpu_vram_mmap()
  virtio_gpu_vram_map_deferred()
    mutex_lock(&map_lock)
    virtio_gpu_vram_map() -> -ENOSPC
    vram->map_state =3D STATE_ERR
    mutex_unlock(&map_lock)
                                     virtio_gpu_vram_mmap()
                                       virtio_gpu_vram_map_deferred()
                                         mutex_lock(&map_lock)
                                         virtio_gpu_vram_map() -> -ENOSPC
  if (vram->map_state =3D=3D ...)            vram->map_state =3D STATE_ERR
                                           <-- data race

Commit "drm/virtio: Hold reservation lock in vram_mmap" later serializes
concurrent virtio_gpu_vram_mmap() calls on the same BO, though
virtio_gpu_vram_map_deferred() still omits host_visible_lock.

[Severity: Medium]
Does a successful retry of virtio_gpu_vram_map() leave vram->map_state
stuck at STATE_ERR?

When ret is 0 after an earlier failure, vram->map_state is not reset to
STATE_INITIALIZING, so virtio_gpu_vram_mmap() skips virtio_gpu_notify()
and returns -EINVAL.  Further mmap() calls see vram->vram_node allocated
and keep failing until another kick completes the queued map command.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224013529.3536=
069-1-dbassey@redhat.com?part=3D1

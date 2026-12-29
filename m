Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564533;
	b=iatdrpe3CBMbmJ+6QULS6iWx+nFkg742S1gR3ykg2EI2M98wGi1i9SxyudwAhiAqRjqW
	 kVTNQhmw77ubocZqKd+wXBoeof6INYCK9M95U2W5xcmg4oOSYgKGsM07l24N81Vuxd+ZC
	 P9qXut17MD5LvrTCHpQvZ7Smc8CUjM7qXngKjD2OqZCQSujSZxmBrCtXZt3gQ9AFrqoZB
	 iy8iyIa38huro4evuWyEW4Zu2bbxdFbDI1GbFqUzlib+z3pV58RlWQ5DNY/wwXPESubkb
	 mKEkoVZXI3lShlRqI/7g9A1ZlgGCrGUXy5KpaauWV/RVEpoSAcbR1cCMVGy4D28Xs4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564533;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G03tIItQuZYMirp6qsF1ftE1Jw1vQP1nXynehG05tXg=;
	b=JerNkDCmlsFlQymmkQHPee3n7vtfhzhCWrmAeE8DM2DXwUrqtx9XymN8V26HqrvYl23p
	 harrNJwUWhDjj0BEJ1B5YJTvY6WzDUVdc2PuZPTC4jz+to8jpDMBy7w9kwePOq+8hV/Ne
	 gShdoI4ltvEVPaqDS36cL96lxitCYkx+u5OS2HbbptnwFRopPAOG0Pqf8FnzznWsVR3dG
	 KjJPvngq1pkIzsefHkOjX8/NLe/siWVXOj11uCWw4XsaZm0IFFf8PkXd30nOwJsWpNexs
	 SnTeYch00KLQbr39AyMfINlxNL2UhNRsxoQ2OVrFB8iCuvB9pDZo2+ihx37PlEtllqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9ibzIis;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE68606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 17:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9ibzIis
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBD541F000DA;
	Tue, 29 Dec 2026 17:15:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798564533;
	bh=G03tIItQuZYMirp6qsF1ftE1Jw1vQP1nXynehG05tXg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b9ibzIis9v2ATQ/U/1H4XVEFPhrHcDK4Byfhr6TVS3E/83qPHbUPuKdJtIXac4qNS
	 oBQ3abAWp7mdOh3h8qIrWT0WqJNRxqsDdQUHU0Rnc3CqgzsNRRlxdE112moV2YPrry
	 TSWt8FDWAIVTX2cNKTfC7lKhR3rEuhBzMS7yNFyAYC+qN19xaDafTh8OJw5HHflaHb
	 bagaSm81frhx5J79NMvDA5aj1mJ/5FlWnU/njXFG7zHH8PEenRzYh/eC1Wxt1BwBF/
	 8DrXrgYjDFs5olRErkw4OQXlqiqWUbU80VAjOt8klxXvHhkJq32e55HshltyLXz5sn
	 StoEjeF3XdRhg==
Message-ID: <sashiko-outbox-291906@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] drm/virtio: fail ioctls with -ENODEV after a failed
 resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229170049.3268035-5-wahidzk0091@gmail.com>
References: <20261229170049.3268035-1-wahidzk0091@gmail.com>
 <20261229170049.3268035-5-wahidzk0091@gmail.com>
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
Date: Tue, 29 Dec 2026 17:15:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/virtio: missing ctrlq.vq check in
  virtio_gpu_gem_object_open()
- [Medium] drm/virtio: KMS ioctls report success after dropping commands
  without ctrlq.vq
--

commit a82f589de9121bf181b8da4295362e57458cd21c
Author: Wahid Khan <wahidzk0091@gmail.com>

drm/virtio: fail ioctls with -ENODEV after a failed resume

This commit adds !vgdev->ctrlq.vq checks returning -ENODEV to virtio-gpu
resource creation, transfer, context init, prime import, and execbuffer
ioctls so userspace sees an error when a failed resume leaves no
virtqueues.

> Return -ENODEV from the ioctls which create resources or contexts, submit
> commands or transfer data, so that userspace can tell that the device is
> gone.

[Severity: Medium]
Should KMS modesetting ioctls also return -ENODEV when vgdev->ctrlq.vq is
NULL?

virtio_gpu_plane_atomic_check() and virtio_gpu_plane_prepare_fb() do not
check vgdev->ctrlq.vq, so active-framebuffer commits such as
DRM_IOCTL_MODE_ATOMIC still run virtio_gpu_primary_plane_update(),
dropping transfer, scanout, and flush commands while returning 0.

For imported buffers, virtio_gpu_prepare_imported_obj() also calls
virtio_gpu_object_attach(), marking bo->attached true even though the
attach command is dropped.

Checking !vgdev->ctrlq.vq for active framebuffers in
virtio_gpu_plane_atomic_check() would return -ENODEV while preserving
disabling commits from drm_atomic_helper_shutdown() during unbind.

[ ... ]

> diff --git a/drivers/gpu/drm/virtio/virtgpu_prime.c b/drivers/gpu/drm/vir=
tio/virtgpu_prime.c
> index a47783b47dcc8..2ad06a0e95e4d 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_prime.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_prime.c
> @@ -349,6 +349,9 @@ struct drm_gem_object *virtgpu_gem_prime_import(struc=
t drm_device *dev,
>  		}
>  	}
> =20
> +	if (!vgdev->ctrlq.vq)
> +		return ERR_PTR(-ENODEV);
> +
>  	if (!vgdev->has_resource_blob || vgdev->has_virgl_3d)
>  		return drm_gem_prime_import(dev, buf);
> =20

[Severity: Medium]
Can self-exported dma-bufs bypass this check and still queue dropped
commands via virtio_gpu_gem_object_open()?

The self-import fast path right above returns obj before checking
vgdev->ctrlq.vq, and drm_gem_handle_create_tail() then calls
virtio_gpu_gem_object_open() (which is also reached by DRM_IOCTL_GEM_OPEN
and DRM_IOCTL_MODE_GETFB).

On a virgl 3D device without ctrlq.vq, virtio_gpu_gem_object_open() calls
virtio_gpu_create_context() when !vgdev->has_context_init and queues
context create and attach commands that are dropped, marking
vfpriv->context_created true for a nonexistent host context and returning 0.

Checking !vgdev->ctrlq.vq in virtio_gpu_gem_object_open() and returning
-ENODEV lets drm_gem_handle_create_tail() unwind cleanly for all three
ioctls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229170049.3268=
035-1-wahidzk0091@gmail.com?part=3D4

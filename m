Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574362;
	b=eudn0f05c27CROtrQ8skqW+J1RFIuc6UXt1pgVM0zw6544KEOHWO2jmMGun3j3uRubP+
	 TnpBuAvxEZDHVuLmjdHubPADb/bcCeNsliXatCGrYE87QOEofZlVLx4S0klYsNrUelYWX
	 8Ida18hjspS4sttdhnLyphGWGJXjk5PhDGYvTfPZuVUm0EFjoDmjuuyuGCnRWdZSYMlX+
	 0Z/bZy6jRb4XVLNtH6McugIjl5CbqtCZopGeWTiAHCKnn4fO2nJplZYNmezK27nDLPS1+
	 7LL9ECKvWyyYhk2oUxljiEoI3LpP50A2UQIs4n1bwE5eM8eQYSWio67QOGfLZW2A+5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574362;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4R6SpqiZEftd/5bsKt9qW9CGv5P4Pfh4duTnqq4wxac=;
	b=pggvOdaRskZIkqL14fmcEls/4gMlSDoRUx0yF7ic2PAT+Adl1ZLDktrnIf8zoqzf6wBJ
	 O9TGpFPw7mLS2Zps7ovAzdc6kqH3qvOIMofSj9FZbqthzfR7A0Ff0DoFJ02nuLzdNJFww
	 Q7AiqE2wuEUQpyqZEgkZSrd+gHjHL2LJZEPmdhMxI51mtEHd7GZMEOqxKyWJxDqZcfgmV
	 NNouoIsN+hvrygJ1y/UhnLS4PXniC4sPMyg9PpbltCBfj1wAHX0bStvNGaYxTh3AT47Up
	 eS7mAkju1YD1OuYBA5LGLtIaDegXtlwvyNyuKGf6YAJ+UdB+aancBKY5UdUmgPKZnHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEgW9ZVa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 947F1606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 19:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEgW9ZVa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED3921F000D9;
	Tue, 29 Dec 2026 19:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798574362;
	bh=4R6SpqiZEftd/5bsKt9qW9CGv5P4Pfh4duTnqq4wxac=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MEgW9ZVajFtNDfh59I3JnYs6d5cTwGchH1t1HhNTevISgz3YnGhAIV7F501D0q596
	 9cRb/6dCPKfMavMsqTc2qg3YVVNMMgzgjmL9zxKFJ6ElGvest2aKmC83s6HTuSUwfz
	 mt6+hEOUtc0r2QdNZBttQXsQ7jVbjpugavW/WVS1dEkBPuC8KXrk3YxdSR4t1naBnv
	 kXdUiM6DF2QOFfaRWhKIko/F97mpa53g104cmM2slxs6+AFJGg+J09UY6oF97+abJB
	 96IOdJfp8/t1yvc72r4t5PDYwruyPrKlTD0XbTEkua8t+OfdkFauXp3fG5udrB5VUf
	 iVpIJcASsApfA==
Message-ID: <sashiko-outbox-292039@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/4] drm/virtio: don't use freed virtqueues after a
 failed resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229194259.3341229-2-wahidzk0091@gmail.com>
References: <20261229194259.3341229-1-wahidzk0091@gmail.com>
 <20261229194259.3341229-2-wahidzk0091@gmail.com>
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
Date: Tue, 29 Dec 2026 19:59:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/virtio: virtio_gpu_cmd_get_capset() leaves invalid
  cap_cache entry
--

commit a62ad787988775b03ea67bf6ab3e353512230c6a
Author: Wahid Khan <wahidzk0091@gmail.com>

drm/virtio: don't use freed virtqueues after a failed resume

This commit clears ctrlq.vq and cursorq.vq in virtgpu_freeze() and checks
them in the command queuing, notification, panic, and teardown paths so
commands are dropped cleanly instead of touching freed virtqueues after a
failed resume.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio=
/virtgpu_vq.c
> index d99fb9e326e81..9899b91db3af0 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_vq.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_vq.c

[ ... ]

> @@ -1073,6 +1106,10 @@ int virtio_gpu_cmd_get_capset(struct virtio_gpu_de=
vice *vgdev,
>  	if (version > vgdev->capsets[idx].max_version)
>  		return -EINVAL;
> =20
> +	/* The entry for a dropped command would never become valid. */
> +	if (!vgdev->ctrlq.vq)
> +		return -ENODEV;
> +
>  	cache_ent =3D kzalloc_obj(*cache_ent);
>  	if (!cache_ent)
>  		return -ENOMEM;

[Severity: Medium]
Can virtio_gpu_cmd_get_capset() still leave an invalid entry in
vgdev->cap_cache?

CPU0                                    CPU1
virtio_gpu_cmd_get_capset()
  if (!vgdev->ctrlq.vq) // non-NULL
  list_add_tail(&cache_ent->head, ...)
                                        virtgpu_freeze()
                                          vgdev->ctrlq.vq =3D NULL
  virtio_gpu_queue_ctrl_buffer()
    -> -ENODEV (ignored)  <-- cache_ent stays invalid

Because virtio_gpu_cmd_get_capset() inserts cache_ent with is_valid =3D=3D 0
and ignores the -ENODEV return from virtio_gpu_queue_ctrl_buffer(), the
entry stays invalid even after a successful suspend and resume.

Every subsequent DRM_IOCTL_VIRTGPU_GET_CAPS for that capset ID and version
then hits the cached entry in virtio_gpu_get_caps_ioctl(), sleeps for 5
seconds in wait_event_timeout(), and fails with -EBUSY.

The same happens after device unplug, where drm_dev_unplug() drops the
command while vgdev->ctrlq.vq is still non-NULL.  Handling a non-zero
return from virtio_gpu_queue_ctrl_buffer() rather than relying only on the
early unlocked check would cover both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229194259.3341=
229-1-wahidzk0091@gmail.com?part=3D1

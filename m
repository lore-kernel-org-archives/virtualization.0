Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479146;
	b=4YWVMtWYggPRM8KFWY+LH/1YMVX3YmhP4MdnJXRF/9+VtI0FKW1gd0DpUYIwIGTPPuLS
	 FBqGLPAwItoHdRr7iLyKEkUX+zySW8XxC1FJ+JRKzMGKRZR0ejaMkr4ruHbYMMJhAguWl
	 UACYOQzsTktPojNJz+cscZcoqQONSTZC0lsbMLBHevG6eEZZGM4XL4PP5YpfPg/qxY80W
	 6XausoTfIt1E4iK7L80iASTuuFu1W7SV6rFti3lb1rs3/kUMEcqmu7+gxYNhMpImxGMSd
	 7evGG+0ykE/Eq15H0GU1QK9KbyLyCX9evtsiqZIGbsTA8DIWn9X7XqXA1q8RG/mDmnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479146;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oVaNjdK2HH+9caMs1L85QAWgwagtd+Qs6z46IQsby7w=;
	b=bUCyeCGY4OUfuCkTyveqDA6gyHQe3h2/o2YGDB9U3QNBh0GbAN14+GPvCcnOKipPPaS4
	 K5kRB9iQ5X99wnYITpcNadyHlXdrX/WM72UOzope8DC5+EHZ8gUicTioI4+jIfAQFXHtU
	 SgfzmtrB25Dvp9YQDcy9X32qU3Rt/QLsn6Nh16MLOSXI6swHzh1u0NG2GBQ+4rOz1rcL8
	 9Tc4JEnvVH2zQmdkRDD/9j22VzTQ6v9IY2+H16JOYafVpcKTAClWNac1NmouuVeG7sm6K
	 zRXBFjvTmBDiDHm59d9Dq6IRqraTypXHRwprgb4612JjYwsiQUlBBvFx4WtBycBxtrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iy6KGFTU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 972CB606A31F
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 17:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iy6KGFTU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D4411F000D9;
	Mon, 28 Dec 2026 17:32:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798479146;
	bh=oVaNjdK2HH+9caMs1L85QAWgwagtd+Qs6z46IQsby7w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iy6KGFTUvsPnfiDpllRwRnXkAjCZ+pGs7U1UeFrK194D/2cXg+9Yq6i+0lmfRibA0
	 pHDirLODbfO2IrZMtxLSzWFDGmXkgRWjRyKkB4drAsd1/3vsC2KIR9tfIv49N3/2H/
	 dr45ffv1uJg4S2mfg5ef1+UFF2Vrr6R2zCau+lLwYlzvfPmskrJRu4AYYpuC/Aren3
	 brlCId2rHvbducW40AJ+vrss2zeDuzmt/y282YW+UpxaOvmyA5X5M2/WRFRPlGe/GG
	 bTOf4Cdglfx4kiLZUKfFezDtLxdYfyGUkqnZa2JR5aI5BC+G4eLmGWBsIuXgNA7zVw
	 t/UbI8Ta0ysYg==
Message-ID: <sashiko-outbox-290671@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ALSA: virtio: skip PCM-less entries in
 virtsnd_pcm_build_devs()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weiming Shi" <bestswngs@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261228172556.1463887-5-bestswngs@gmail.com>
References: <20261228172556.1463887-5-bestswngs@gmail.com>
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
Date: Mon, 28 Dec 2026 17:32:25 +0000

> virtsnd_chmap_parse_cfg() calls virtsnd_pcm_find_or_create() for each
> channel map's hda_fn_nid. When a device reports at least one PCM
> substream on one functional group node ID and a channel map on another
> node ID without PCM substreams, snd->pcm_list contains a virtio_pcm
> entry with zero substreams.
>=20
> The first loop of virtsnd_pcm_build_devs() skips entries with no
> substreams and leaves vpcm->pcm NULL, but the final loop lacks that
> check and passes vpcm->pcm to snd_pcm_set_managed_buffer_all(), causing
> a NULL pointer dereference in preallocate_pages_for_all() during
> virtsnd_probe():
>=20
>   KASAN: null-ptr-deref in range [0x00000000000000d0-0x00000000000000d7]
>   RIP: 0010:snd_pcm_set_managed_buffer_all (sound/core/pcm_memory.c:404)
>   Call Trace:
>    virtsnd_pcm_build_devs (sound/virtio/virtio_pcm.c:489)
>    virtsnd_probe (sound/virtio/virtio_card.c:244)
>    virtio_dev_probe (drivers/virtio/virtio.c:349)
>    really_probe (drivers/base/dd.c:637 drivers/base/dd.c:715)
>=20
> Skip entries with a NULL vpcm->pcm in the final loop of
> virtsnd_pcm_build_devs(), matching virtsnd_chmap_build_devs().
>=20
> Found with an LLM-assisted code review and reproduced in QEMU; fix and
> changelog drafted with AI assistance and build-tested.
>=20
> Fixes: 29b96bf50ba9 ("ALSA: virtio: build PCM devices and substream hardw=
are descriptors")
> Cc: stable@vger.kernel.org
> Reported-by: <co+705c4b84e2357b9d@bugs.sh>
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228172556.1463=
887-5-bestswngs@gmail.com?part=3D1

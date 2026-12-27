Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798392229;
	b=MQgo1Cbvh5BqgVhcqxoszlXo1Zy4dWgE8iWaAoRiBSLbSSWys3vciN1lSrW4+NsfNJrq
	 5lmkfOFdHg+2G4D9SMjvZcgBF5jERIt3ywDYGrMZnxaQ+dlLwSVfL1G5KUDXCkOLtSo0P
	 1h8BIfiLApUzgMl/mVU8G1oKgSGygtX3jo2JkP2dwHap5hmuo/RaVPMYFzcYPF+byCtCL
	 +r5g5TzzbUj/WQbPBvO2y4grNI94ZfeT0HCyjoypAeMT8p+KTr2RTXVrEVJhTVBsinkeJ
	 GZOsffISZXgktis9ayaMANjT6WFfDrArdNcbNICkl9tl5zCMMwBvplgb8F9XMpdYV9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798392229;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QklsOcyD1Wnq1vKYikjnkOqoTKESCBFbHuw4ChxVTqY=;
	b=GqEQvPmzU2MGfwEcEzZowHzz86ej44qQkz5n4v38LhjTYbBTBHeds3T47uA1qzlf+BuD
	 +Ju+nZ9lUS7YYsZ0wcYlqBlTvX5DkMwvhHpuiUzgPPrU4H280GucYns8Fo89NBZOaNhvX
	 WyHFwn7H/sBmrQf096J03sgwdhapB3zyU7gYZgE35YfiLK+O92cc05vP9aHsNrCxtMQSH
	 z5rgk4Ktq9u0sps66EznB9qXQflRcZaeHj3y04Xbdpjz5Q27aylzEExlgHftS5Rieck/S
	 Jrlfr99EowjF82sUmScPlHjhThOw57EsnX9l8U7JGjpJtRdVUoV1/V40UjQN6AlKyQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6ljB6Ut;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D49606A31A;
	Sun, 27 Dec 2026 17:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6ljB6Ut
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5A0D1F000D9;
	Sun, 27 Dec 2026 17:23:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798392228;
	bh=QklsOcyD1Wnq1vKYikjnkOqoTKESCBFbHuw4ChxVTqY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l6ljB6Utk++flbAwlFJKH6I0uZQvPCake8/o1KpXhIJ/34qSlVH54ziP5gkDI3OUj
	 yCCcJK50r2aJ3oW3tDGULb/j58QCXjhmZHR9gJTDBkOE3dUI1wH2VvmrYqTbUy2qRl
	 /+E3tDlDXn4i2LKcr0V60GxKzHItnCFBqX5qmgowlZV9CRAH/V7XAhHW4fe6Wo63qB
	 k2tWzbhuXGgxlfaYCJem8FgkPCj2gWCw3aaAryAuQ++Q4Nz41wTZK8e5lgm0Pqmmsr
	 Ex0VVhRNHlq513Z+TBGB/4hufOSBNzs5V0YBNW+aW2P3kpKGGDLwu/rzs7Lg8HkdHF
	 StE4fmiQ3vBaA==
Message-ID: <sashiko-outbox-289699@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: virtio: skip PCM-less entries in
 virtsnd_pcm_build_devs()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weiming Shi" <bestswngs@gmail.com>
Cc: virtualization@lists.linux.dev, linux-sound@vger.kernel.org, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261227171446.1873479-3-bestswngs@gmail.com>
References: <20261227171446.1873479-3-bestswngs@gmail.com>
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
Date: Sun, 27 Dec 2026 17:23:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ALSA: virtio: malformed Signed-off-by trailer missing closing
  angle bracket
--

commit f2ad3db9e16c268d435d51e87b34bec71df177f5
Author: Weiming Shi <bestswngs@gmail.com>

> ALSA: virtio: skip PCM-less entries in virtsnd_pcm_build_devs()
>
> virtsnd_chmap_parse_cfg() calls virtsnd_pcm_find_or_create() for each
> channel map's hda_fn_nid. When a device reports at least one PCM
> substream on one functional group node ID and a channel map on another
> node ID without PCM substreams, snd->pcm_list contains a virtio_pcm
> entry with zero substreams.
>
> The first loop of virtsnd_pcm_build_devs() skips entries with no
> substreams and leaves vpcm->pcm NULL, but the final loop lacks that
> check and passes vpcm->pcm to snd_pcm_set_managed_buffer_all(), causing
> a NULL pointer dereference in preallocate_pages_for_all() during
> virtsnd_probe():
>
>   KASAN: null-ptr-deref in range [0x00000000000000d0-0x00000000000000d7]
>   RIP: 0010:snd_pcm_set_managed_buffer_all (sound/core/pcm_memory.c:404)
>   Call Trace:
>    virtsnd_pcm_build_devs (sound/virtio/virtio_pcm.c:489)
>    virtsnd_probe (sound/virtio/virtio_card.c:244)
>    virtio_dev_probe (drivers/virtio/virtio.c:349)
>    really_probe (drivers/base/dd.c:637 drivers/base/dd.c:715)
>
> Skip entries with a NULL vpcm->pcm in the final loop of
> virtsnd_pcm_build_devs(), matching virtsnd_chmap_build_devs().
>
> Found with an LLM-assisted code review and reproduced in QEMU; fix and
> changelog drafted with AI assistance and build-tested.
>
> Fixes: 29b96bf50ba9 ("ALSA: virtio: build PCM devices and substream hardw=
are descriptors")
> Cc: stable@vger.kernel.org
> Reported-by: <co+705c4b84e2357b9d@bugs.sh>
> Signed-off-by: Weiming Shi <bestswngs@gmail.com

[Severity: High]
The Signed-off-by trailer is missing the closing '>' on the email address,
which fails Developer Certificate of Origin trailer validation.  It should
be:

  Signed-off-by: Weiming Shi <bestswngs@gmail.com>

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227171446.1873=
479-3-bestswngs@gmail.com?part=3D1

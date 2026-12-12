Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084160;
	b=33e29R3W2UafxquA9ClHpwVs1wyM7hZ6GzP3GQ0IRRnYmeVqRPRtE1gc8bY6odJG1qou
	 NzevUgfJQ50siIjL5c54vt7WD/wvKZvxSqW/L1JSyH53aveRQH1WhbRn7DXAia+RnA5Y+
	 V7327JZ0ouc0vITR5MZa8EY+SqPNAcCbUYAKqtNTF81qO9mtNPGXnBOwg8NZqMksove9E
	 aeN3M/VrAv4qwtHOLkHcJZ9kM2EBmSFMOA1E0fUckctRtJahl/NMTiqQ5Mfr1gpufFYcl
	 uRBtnGgSHJDfkGG8A2PgSscfaOqdh7PUTnaMJ4vwgbTe6qC4Jy+z7YmUyO/2lU5LJkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084160;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aQP5l56GlM753I2zb63D6uEtP5cT6htD9vKCtCgHSoc=;
	b=a6ynGVO1gAynGqU+XsR5EfO53OrJELsuZdTk4hVgkUx3lfonhfbOmVIPB0OctRBuUazX
	 tHZtQE1OQZfZkLkDbE3s4/JNReiqMljTfl6AQm9dPLpREEYT74RYrydJjCQD+jC4KJgoo
	 cjixwc0EJ8eYBpySTO3e5oJaLgcj9bFnU1+NnkTE4NBDkYWtzZ2zL9hZ2t0hhyMvBYQUH
	 wC8xttwoV0x6o6XVe7MNoQww7u9Pw/fPUMXWK+ywhZ3HTwhc0wm2YURTpyeXNPZgRMvbD
	 Ws2QRBm7J0LjqQaaSx50aqQA9X8p/0gQNl87GVi83QajGqFldnYwqVtWcsikwws7HiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AiLj3qD6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DC9606A32F;
	Sat, 12 Dec 2026 14:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AiLj3qD6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20AE61F00936;
	Sat, 12 Dec 2026 14:02:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084160;
	bh=aQP5l56GlM753I2zb63D6uEtP5cT6htD9vKCtCgHSoc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AiLj3qD6s2nd3qTWYWld48WlHHufg2jIFxFsdvxYnil9ZQK8v5VlkjBxqOk8PfLr8
	 8OJOdfcvmfTu1hbp4EVlN2FJP142wxjG0pqb09zVIqv2fS1mBeRzlQxKFmkunHA2/q
	 haVSGM0dQdGFy4YAFZ2LxNhfmJa0btzENtT2m2a7AYFLopDZNwNwLIghFE+S5d4FVt
	 YajC2zY8m0KTzyD+B9ofHU2GsGZlYdXXJC0Gto1LPQMRsK3dtU/E1J7nmYmk4VspgX
	 ii2aE2XJmsBUyFnMwPiP+oZKWcpiuJPszCtMWvSktR/k8e1PB/Zo49Qxif21b8Cqqx
	 JymA1ewJodWhA==
Message-ID: <sashiko-outbox-265623@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v35 12/16] docs: describe virtio-sound capture options
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>, linux-sound@vger.kernel.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261212-fix-virtio-snd-recovery-final-v35-12-01f61ec0cdbd@gmail.com>
References: <20261212-fix-virtio-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com>
 <20261212-fix-virtio-snd-recovery-final-v35-12-01f61ec0cdbd@gmail.com>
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
Date: Sat, 12 Dec 2026 14:02:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] docs: virtio-snd capture buffers wrongly described as MMU
  vmalloc-backed
--

commit 7dba3eab16ee4c8d51e8b3bc82079961f8201c06
Author: Joonho Lee <mynameisjune111@gmail.com>

docs: describe virtio-sound capture options

This commit documents the virtio-snd capture module parameters and
request-owned capture buffer behavior in kernel-parameters.txt and
alsa-configuration.rst.

> diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/s=
ound/alsa-configuration.rst
> index 6a0af5423e409..6b8f9da24171a 100644
> --- a/Documentation/sound/alsa-configuration.rst
> +++ b/Documentation/sound/alsa-configuration.rst
> @@ -2537,6 +2537,31 @@ midi_devs

[ ... ]

> +On MMU systems, the request buffers are vmalloc-backed and page-rounded
> +individually. Allocator rounding can make total additional memory exceed=
 the
> +ALSA ring size, especially with small periods. The request buffers remain
> +allocated from hw_params until hw_free.

[Severity: Low]
Is this description of capture request buffers accurate?

In sound/virtio/virtio_pcm_msg.c, virtsnd_pcm_msg_alloc() uses
request-owned capture buffers regardless of CONFIG_MMU and allocates
direct-mapped pages with alloc_page() into msg->capture_pages rather than
using vmalloc.

virtsnd_pcm_capture_copy() also relies on those pages having no vmalloc
alias; vzalloc() is only used for playback shadow buffers when CONFIG_MMU
is disabled.  The commit message repeats the same wording.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-fix-virtio=
-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com?part=3D12

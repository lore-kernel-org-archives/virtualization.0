Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083728;
	b=ZU+7/7avD87198niKHTSBqAkrK+1VrYLgI+l1yM7bNEofhVeCIHPKniCI0x3JpEgbm6D
	 8bb49EOFLt0w28BLEhvEYysj7b/YHeUIEG1BNe/CnPfw4GH96+6fOUWb53K/ZxuM9/aiQ
	 gdvx9NRrwHVfpZtzXx4y58I9uvYEVOHdSbZPtNmOuO5O+NNigw+FKqvhZNC3ZlO3anS/A
	 rm8BaPdEKxx9kYSPPmpakYvnPwn0jnX8Kc40j3jtp2T9gelowSJfJy1458gD/RzfD9nye
	 Zj3QJuvmjgvAA/MiyEmjSU3nscUH/oVAxiMwiKRHZQCNJrySoCaSNMIk5ewp6nwCXCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083728;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=011iWu/9hmToype768ULrDpMzOsr/G9tR6ZTP3xdWXc=;
	b=G6TbZ75ZMf/VhsUfl6sbyds96vobomPkT23P5wQ9ZkuzHPqd+Rkuu72wZh0S80Xutq8v
	 mfn1/oO/nc4lEUgh4M+novK1pKWmFg8o6/BrSGDmMUmHc3uhLUU87Pq9EnuVkIvEa83GV
	 NWIdxuM7oS3WTU4H2z43YtSciokoAebrLoS9EjMLGgTO0Xb3fPFUkyxDpYKOt4NxNstj/
	 wIuAAhG9LLY0Ve6yMQZ2SHmxDJUKBi3X/bw11dlHPode/2uLMw6/lg4bc0b4Qe6DsxwUL
	 FlvxlQClOKQzKYGGXHXNdYE8fJxtZsfd0CtyNGpRfX75/4OCT62gqDdltuTg8X825qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHmeOtPf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4448D606A31D;
	Sat, 12 Dec 2026 13:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHmeOtPf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 971531F00936;
	Sat, 12 Dec 2026 13:55:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797083727;
	bh=011iWu/9hmToype768ULrDpMzOsr/G9tR6ZTP3xdWXc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lHmeOtPfMi561pKgwJYStwUBrNz7tsRruccwcIfmKWdob8n+FSoWkx9JslTpKp117
	 k4WaLbaONmMSCsxDpVrx0prK0X3QLOV63sAkZKE21b5eiC+dGG7KubmXCIEdHIWuzD
	 O/LVgThTN0cZ0sliYvYejYOCPWq33MlpXZZJZ/1GS6VZLd1vY6UMQc3jZ6odkrmOX7
	 P4zAve8gDqTtOh4QKxn8gKT9s+6Os5Dw+ovNOt7uqRNJ/Y614Gn5tGSCPKAZ4GoLFN
	 91m67045TFlsYZHxBpHReLoG8cV4RAlIPzwWMyuRtJcRAwmSPh+6EsWDvIDCKQ6ENU
	 hnimXUIqJVR3Q==
Message-ID: <sashiko-outbox-265614@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v35 09/16] ALSA: virtio: bound control message timeouts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>, linux-sound@vger.kernel.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261212-fix-virtio-snd-recovery-final-v35-9-01f61ec0cdbd@gmail.com>
References: <20261212-fix-virtio-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com>
 <20261212-fix-virtio-snd-recovery-final-v35-9-01f61ec0cdbd@gmail.com>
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
Date: Sat, 12 Dec 2026 13:55:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: virtio: virtsnd_control_timeout() yields infinite wait
  on 32-bit HZ=3D1000
--

commit 9e1d9cafa99b4075a3169a0b42f6a7fbbd35c204
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: virtio: bound control message timeouts

This commit adds virtsnd_control_timeout() to clamp virtsnd_msg_timeout_ms =
to
[1, INT_MAX] before converting it with msecs_to_jiffies(), and updates
virtsnd_ctl_msg_send() to store the timeout and wait result in unsigned long
and long.

> diff --git a/sound/virtio/virtio_card.h b/sound/virtio/virtio_card.h
> index a733fa684c863..a91dbb926e2b6 100644
> --- a/sound/virtio/virtio_card.h
> +++ b/sound/virtio/virtio_card.h
> @@ -86,6 +86,14 @@ struct virtio_snd {
>  /* Message completion timeout in milliseconds (module parameter). */
>  extern u32 virtsnd_msg_timeout_ms;
> =20
> +/* msecs_to_jiffies() interprets values above INT_MAX as infinite. */
> +static inline unsigned long virtsnd_control_timeout(void)
> +{
> +	return msecs_to_jiffies(clamp_t(u32, READ_ONCE(virtsnd_msg_timeout_ms),
> +				       1, INT_MAX));
> +}

[Severity: Medium]
Can virtsnd_control_timeout() return MAX_SCHEDULE_TIMEOUT on 32-bit kernels
with HZ =3D=3D 1000?

When msg_timeout_ms is INT_MAX or larger, msecs_to_jiffies(INT_MAX) returns
0x7fffffffUL at HZ =3D=3D 1000, which equals MAX_SCHEDULE_TIMEOUT on 32-bit=
 and
makes schedule_timeout() wait forever without a timer.  This regresses valu=
es
above INT_MAX, which previously mapped to the finite MAX_JIFFY_OFFSET.

Values in (MAX_JIFFY_OFFSET, INT_MAX - 1] on 32-bit HZ =3D=3D 1000 also exc=
eed
MAX_JIFFY_OFFSET, which can wrap negative in calc_wheel_index() when
base->clk lags jiffies and expire immediately.  Capping the converted timeo=
ut
at MAX_JIFFY_OFFSET avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-fix-virtio=
-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com?part=3D9

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797817344;
	b=WZp9u+MlecM5X1cXhu1b8f9DQbdH2yQPhXLxVqcwouPQhLy3ij8W+/TsnduD28c67WwZ
	 b1I2RYP5Ca1008wO0ZVqCswh0vELnC4N6TqfM2faKRQo81Voq8+/w3bFAGC4+SF9s9L1X
	 lWJP/l1qvr5Eu8F6y0aukg9mAyqjF6jL0GiA3VrZ6jNu5oxeWcEZAb0RCFBTpJtXvN+Ct
	 C4wCr3Wl6PVmLORJCCehsOVJqNa1rFzZxaeW181Gw6kfz5zZyuzeEqLtpp4BxJvjtsveQ
	 j6Im8502FLOspWfRgr8ywwot7Crhn2nBuBL8Fz8SnKQgcvIkMex50RM6Ycm7puhA3CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797817344;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/vu7nVbDckiBsd7WDU5kTaz6KNfieov3ZqTk6uxlL1w=;
	b=fBkXeqV0+i0pc8GUsDJBLsWU3QCC5azgbV90aJoZDzpJbz0KWh/r5EX9GJxzn8tQS7p6
	 h8qCfXryxLtDiwK5raI0E3rI3mzSbvuhihDGI2yXgKMLZGUYRvr59y4TrPNkz2Ld8rZDL
	 vEgQXlClTUK2JUFQESZlHK7q3teooUo/wbu31LHYAjYZX8JQOdjNHV8+GUrEqc6IpRQAD
	 NOt1Njpe9rG5a/3w6dxV5u0IzlA0V7yJ7gsLM9KQBhtew4jp6h4t6ioQqgdKL3jXc4DIY
	 /C5YCX9Tt9vmg+ceU0JbALMzANaR19B4IBVxxRTdTruCnblzETbZfbiK9pqdWLLJcjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M4zQn0I7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 444F9606A31A;
	Mon, 21 Dec 2026 01:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M4zQn0I7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8EA21F000D9;
	Mon, 21 Dec 2026 01:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797817343;
	bh=/vu7nVbDckiBsd7WDU5kTaz6KNfieov3ZqTk6uxlL1w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M4zQn0I7dXHvoJx/qBBj3y3saKSHXivKU6ztTqFePcXr6rDgrSqQsNY0gkk+PVfRO
	 vlbhYJaCh9tFw3lXbw7RZ5bRcQiEEs0d4B+i28/tijGZsVVmQKRihgKOEfx+OAbn3i
	 xhB340qOJq67rtorM5MTLLPEAtNyzMPfCbX3bV3rAa6cZ/z5ph9Gb9ZwSrHyizuGkX
	 mn0o1eZ93vJw7i9N27msUMtgTqmZdozU0iPHKQdHYAUy+GKUMvlsVx754VdlqxI5Vx
	 S2GczEdkLgmu3dXF1B6ium7QnbINU7YGw35U0/7OwiPgHYoibWz7v4njTBgcjmtras
	 KZHfKnHENQZ9A==
Message-ID: <sashiko-outbox-280838@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v36 11/16] ALSA: virtio: validate PCM transfer bounds
 and retain MMU pages
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>
Cc: linux-sound@vger.kernel.org, virtualization@lists.linux.dev, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261221-fix-virtio-snd-recovery-final-v36-11-7d78a4654466@gmail.com>
References: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
 <20261221-fix-virtio-snd-recovery-final-v36-11-7d78a4654466@gmail.com>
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
Date: Mon, 21 Dec 2026 01:42:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: virtio: undisclosed virtsnd_pcm_msg_complete() and
  pb_ack() changes
--

commit acc060dbd8f0022ac9dfc901a0ca6f4600dba7f8
Author: Joonho Lee <mynameisjune111@gmail.com>

> ALSA: virtio: validate PCM transfer bounds and retain MMU pages
>
> Validate the fixed descriptor geometry, the application pointer delta
> and the available buffer before publishing a transfer. On MMU systems
> hold references to the ring pages until the messages are freed. The
> NOMMU path keeps the original allocation model until the ring ownership
> change later in this series.
>
> OpenAI Codex assisted with the implementation and commit message.
>
> Fixes: f40a28679e0b ("ALSA: virtio: handling control and I/O messages for=
 the PCM device")
> Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>

[Severity: Low]
Should the commit message also describe the behavioral changes in
virtsnd_pcm_msg_complete() and virtsnd_pcm_pb_ack()?

virtsnd_pcm_msg_complete() now gates capture completions on vss->prepared,
vss->xfer_xrun and stopped short responses, and validates written_bytes and
VIRTIO_SND_S_OK status.  It also stops clearing vss->xfer_xrun on completion
and wakes vss->msg_empty unconditionally when vss->msg_count reaches zero.

virtsnd_pcm_pb_ack() also adds non-xrun -EBADFD returns for min_align
misalignment and validation failures in SNDRV_PCM_STATE_PAUSED, while
virtsnd_pcm_cp_ack() remains unvalidated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-fix-virtio=
-snd-recovery-final-v36-0-7d78a4654466@gmail.com?part=3D11

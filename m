Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556067;
	b=sFW57WwWWpFg62WtQO+HYNGD4wCBsjxK9kg1ZSm/zDsnxeLVyPa1OuyBW9qH/qpcLs4T
	 RgkeqvFHWTYHQRt7jOAiFne3N6HqowK1IJUJmseicMip2SGSifmTOWEZcrVuC6FbVf4Xy
	 v5x98T1o9TBHFmAlcq2GQpUX7zqP8eEN0FRtHX6lTgkNLxyf6HetY4oUzWrflNk4jIUkj
	 7qjIMRIjBNEAhr+eR0mOS2c/7HkjwcUj2Lx5waE+MjuFTZqjlClzRfZzP1TDCvNhptqmd
	 CQds9at0oPzoPcBmByr945REU8t9WN8NEJcxM8EvY9/83SkbHa2UP8daDcgLP2jKzGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556067;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=82i+UILeZE2VDxpbrmzZAQkJU6EvfYNIS4C5zNbmq2I=;
	b=ANZUnTDLw4Exe4RI3CT7Mp+fpVAaZgq/ZiyoDW/0K99LaMlHhNN/eR5P+GQF1IQL5dHg
	 td2ieyxhUsbYRdEPXB6KAoJotW8EgqUevAEL9F+vqqOqxxMfuAlViy61QSNR4ifX58m83
	 bxVY3Vo3uoW5BcBdYtyDsTwVu6aPurqTsn1EHwo/YTLA3hMdvRH4ME6ZLqvv0O8Bi7zKW
	 ju/okLsQyMY5TDfN4LUvWiOkHxkSYFxiWCMMWowt7ureNy8oSG3JCNJi4TXMVJ05sJ1LG
	 o+BEAOfd/Ggi2RvQ+0Z+RkqwU9HfE44atEX53j1OSsNOQBdKAilCyq9UC6bdV3KwAWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQMlH2Wu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E23606A31F;
	Tue, 29 Dec 2026 14:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQMlH2Wu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 537171F000D9;
	Tue, 29 Dec 2026 14:54:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798556067;
	bh=82i+UILeZE2VDxpbrmzZAQkJU6EvfYNIS4C5zNbmq2I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MQMlH2WuAUx8sO1SJVW0pwN3AFECr3wU7vZ+fLEoG0ge9Fm4VxAXCAdaY61q+CQNu
	 TSoRCiD6OejRJgnZQHsqW6auNfKA51IITooSGjQwMuh+5lqVl/Ix2T0pBGd3oPYIfU
	 MUcdayBVVW+aYDD7A4MOByDQj7XWLEq9DB+6tOXFvhi5Z+p25HqHKhWW1LxWv3o/to
	 R7ZekhUHHv1UQ1+DkDBUqX7Uew0H/6yXhzo8lchx42iQXYaZHdHF4dEmxl0VbleFMU
	 7Vf2lNq45PFJ92ow0+028pIHmUThcyEX3z7GPOFdTiRWXiT1C8wvy43DFWFxE3/yyc
	 sn0sfXUSBnMpw==
Message-ID: <sashiko-outbox-291662@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] virtio_net: fix out-of-bounds send queue index for
 XDP
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5ZtZXIgTWV0ZSBLYXlh?= <omermetekaya0@gmail.com>
Cc: virtualization@lists.linux.dev, bpf@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261228145343.299794-1-omermetekaya0@gmail.com>
References: <20261228145343.299794-1-omermetekaya0@gmail.com>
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
Date: Tue, 29 Dec 2026 14:54:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] virtio_net: OOB queue index and unlocked TX in
  virtnet_xdp_get_sq() with RSS
--

commit 54676ce3150b3fe8250ffd3104be676fd23da0ab
Author: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

virtio_net: fix out-of-bounds send queue index for XDP

This commit changes virtnet_xdp_get_sq() and virtnet_xdp_put_sq() to check
v->xdp_queue_pairs instead of v->curr_queue_pairs > nr_cpu_ids when choosing
between dedicated lockless XDP send queues and locked shared send queues.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 5eef2c3159638..69dc55b4e2636 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

[ ... ]

> @@ -1603,7 +1603,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_in=
fo *vi,
>  	typeof(vi) v =3D (vi);                                            \
>  	unsigned int qp;                                                \
>  									\
> -	if (v->curr_queue_pairs > nr_cpu_ids) {                         \
> +	if (v->xdp_queue_pairs) {                                       \
>  		qp =3D v->curr_queue_pairs - v->xdp_queue_pairs;          \
>  		qp +=3D cpu;                                              \
>  		txq =3D netdev_get_tx_queue(v->dev, qp);                  \
> @@ -1621,7 +1621,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_in=
fo *vi,
>  	typeof(vi) v =3D (vi);                                            \
>  									\
>  	txq =3D netdev_get_tx_queue(v->dev, (q) - v->sq);                 \
> -	if (v->curr_queue_pairs > nr_cpu_ids)                           \
> +	if (v->xdp_queue_pairs)                                         \
>  		__netif_tx_release(txq);                                \
>  	else                                                            \
>  		__netif_tx_unlock(txq);                                 \

[Severity: High]
Can this regression underflow qp or access active regular TX queues without
the TX lock when VIRTIO_NET_F_RSS is negotiated without VIRTIO_NET_F_MQ?

With VIRTIO_NET_F_RSS and without VIRTIO_NET_F_MQ, virtnet_probe() reads
max_queue_pairs > 1 and sets vi->curr_queue_pairs <=3D num_online_cpus().
On XDP attach, virtnet_xdp_set() calls virtnet_set_queues() to add
nr_cpu_ids queues, which returns 0 without updating vi->curr_queue_pairs:

drivers/net/virtio_net.c:virtnet_set_queues() {
    ...
	if (!vi->has_cvq || !virtio_has_feature(vi->vdev, VIRTIO_NET_F_MQ))
		return 0;
    ...
}

virtnet_xdp_set() then sets vi->xdp_queue_pairs =3D nr_cpu_ids while
vi->curr_queue_pairs remains <=3D num_online_cpus().  Previously,
v->curr_queue_pairs > nr_cpu_ids was false and XDP took the locked shared
queue branch.

Testing v->xdp_queue_pairs now enters the unlocked branch instead.  When
num_online_cpus() < nr_cpu_ids, v->curr_queue_pairs - v->xdp_queue_pairs
underflows unsigned int qp and indexes dev->_tx and vi->sq out of bounds.

When num_online_cpus() =3D=3D nr_cpu_ids, qp selects active regular TX queu=
es
without taking __netif_tx_lock(), racing with start_xmit() on sq->vq and
sq->sg.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228145343.2997=
94-1-omermetekaya0@gmail.com?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812061;
	b=hGNeut/f6XZdynMy9Bk+Wp4kuO2ts5WtWrU2p2P5svBnFozW9Nw9MdGPR4yQSZlxTJkP
	 QdvUmKT+ggvp35HSpqpp/mXrpr+dTicxrJmQsGu8TQIYIJnuZVSkziW4ZTbIzw02Pud9l
	 UF9aaSBhwLbPxonjbVrePGYfHnX5bLHeC+AgyBBZffVK9tssijh2tyyb82L6afQCHL9DQ
	 AKTeRU6K5tX/+yj1XK/3DhrxCnjIxQMgKXqMEfpKH7S6tQNe11DI28nCvUDesz+ZpxsSQ
	 5QaEzNpAImuVUb53dLk5Ft38MwK6Gr7vOsNfNi61ci+iHvkJ0A86WNNS5aJOaMI8iCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812061;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+eFmhSYfLqWPq0HONM1ETKC7vcbY/vPwFjO9C+C6Cdk=;
	b=ZamZYuWcEKSzlsToQcwAquvzEeS+TdpkfYQfKuArrVpWgbfXL/3eijCdVXoG6Cj9yD47
	 TsJxpkA1bpVR60cCXEZodgKv/G5ChoJswKvRm8wC7KpBZWsVLAcdtVX/q3uKd+HuB2674
	 5QIAeH2YhWDRNoKzlg7ngijPWaXDU4R+wsI7Y/qavV8cj4iM1BxUyacf4SkYXRKR0wM5B
	 cjAwX1Y3EnVJUnwoEYyIjzIuqWL6A0l2vkrHq/OxlDqF7Igqa82rzIOd5Pqw0P3yAazzR
	 3gFrtHiavTb3eJRRCch7CFxYrJvqswagbOCvusUREn56FC/dy/orhsF+G10BZcQeC9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPwL7jUO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 467E0606A31F
	for <virtualization@lists.linux.dev>; Fri,  1 Jan 2027 14:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPwL7jUO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78A5E1F000C4;
	Fri,  1 Jan 2027 14:01:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798812060;
	bh=+eFmhSYfLqWPq0HONM1ETKC7vcbY/vPwFjO9C+C6Cdk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hPwL7jUOMlAKA4bCOY1kOffqDecPE0FjMvmVEWJWvvvvS7zlyS7nXciUMPWMqws/A
	 bF2Hma0RfisZowDsEKiJz3UUEe2ZYbeore3FGoASqhuseTG8YdBNDnyEYeDaxBRfqO
	 yeQGtb8UrpsIvBNBeS7itQKJ8wiOtbhspwTJBfEUvh32XI29CJe61sKkveg88YxIwL
	 L5sr/WQ5Q2YbUINNdylChZlueBgr/NICxM4K0vSUbmtMKX7PEsUnD++Mv7ovBD7eQG
	 dh98kuX5SxSIWgOXJeg8bNKWQNJ3b8/Rk0xmZsflNcT3J+VdPuBdhzS9/pSQv+c/FB
	 tXkFzcZSt1v6Q==
Message-ID: <sashiko-outbox-294745@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] vsock/virtio: trim consumed offset bytes in
 read_skb()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia Jia" <physicalmtea@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20270101134009.45637-1-physicalmtea@gmail.com>
References: <20270101134009.45637-1-physicalmtea@gmail.com>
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
Date: Fri, 01 Jan 2027 14:01:00 +0000

> A partial SOCK_STREAM read advances VIRTIO_VSOCK_SKB_CB(skb)->offset
> without changing skb->data or skb->len. If the socket is then added to
> a sockmap with an SK_SKB verdict program, a later data packet triggers
> virtio_transport_read_skb(). It passes the full skb to
> sk_psock_verdict_recv(), which ignores the vsock offset. With SK_PASS,
> a 100-byte packet with 40 bytes already read is delivered as 100 bytes
> instead of the remaining 60.
>=20
> Commit a463f55c791b ("vsock/virtio: account only unread bytes in
> read_skb()") fixed rx_bytes accounting for this case. The skb passed
> to recv_actor() still contains the consumed prefix.
>=20
> Trim the consumed prefix before calling recv_actor(). The prefix can
> extend into page fragments, so skb_pull() is not sufficient. pskb_pull()
> may allocate memory to linearize bytes that are about to be discarded.
> Trim both linear data and page fragments in place, including zerocopy
> skbs.
>=20
> Fixes: 0df7cd3c13e4 ("vsock/virtio/vhost: read data from non-linear skb")
> Link: https://lore.kernel.org/all/179172875205.434549.8636973340087490564=
@kernel.org/
> Signed-off-by: Jia Jia <physicalmtea@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101134009.4563=
7-1-physicalmtea@gmail.com?part=3D1

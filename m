Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798811825;
	b=K+LgRWMY0nZNuNpxyt8ovb5i7btLw9BgejkCRYLcN+OhCQdK9JNKIEa1+qmtNdTXggvP
	 1r55u5Av9/flX+Q5GTeWfLUEQ7HzmIOLI2Dcv4Tma7ajrtwUWrx2eD8TDRQ08hPy6Il8y
	 CCapgOBOfUcv3gO3HPFfQ6wU0HEVHl/bHb+UwCTywiZ7P4nHaFC0ezBgZIn+kmwcGlnCW
	 ZrTYkE1lBR+7yomhONupWFcVtY+BJE5AGG4R6jm6UYG3dizw0bqipyzk5760gEJdavX5x
	 T8PXZeCdajV12Lt6yP4VnmxB0zDk6TYO4C3kuemYJRePxH6lX+MtxBgNqvMvIN/Qk9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798811825;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HWhv6fEW4jwJPtdEfhTtN0l1OY+XrMfSzxoECNR+Qes=;
	b=bKhtgYA1DGjHWg5aE+7F9FGvz6Irs5iJuXio9GFe68wGOJecUu/+XsRaoQaNy51U1WgN
	 JEt9SIpeOf95pkQnzuepfkKsSy1iGUV3gjoIkJ+NHaTb+HGBW/s9KgXzV/rlcl37YXlz1
	 qaCzvy/fbnyqH3qeY4UI1NwgQfS7X64qby6TH85RXehYfSFKh0lCacijGps9HTfxLEIYO
	 8zS7Td//ABIzO5+PkuUOEqCSElVGKZ9/iassAJJULUA8D/+jneX5nf5jO5LJECWMROLdu
	 LD1hlTMNBp4rJxmedk1+P9Y+aPQt/WiGwVZZjFzmBH3bumY+FLtfxK9JNrhKQkY/6aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wwkdp5lf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 722B7606A31F
	for <virtualization@lists.linux.dev>; Fri,  1 Jan 2027 13:57:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wwkdp5lf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED14A1F000CA;
	Fri,  1 Jan 2027 13:57:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798811825;
	bh=HWhv6fEW4jwJPtdEfhTtN0l1OY+XrMfSzxoECNR+Qes=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wwkdp5lfAg4NiC4y/heyOztbqah2nAh5mEOrlQEEPo7fJmDfeMTsMMZNJ8798HA9+
	 v3Hg9Vn+lrh9jHrKDLyo6MO/Eu0ACuReIbH5xwNBd2ypDBTviNvo6++5lG/VwTgsEx
	 06UjGn03dgHaZ1a77wwO8s/pymx77GqIxfSCDa/lHCUiBshfc8+ymA+v8bMtgo8mxC
	 X/C06Qj3yiY7GAtD6vah0Vq6VkuPhrlefBGcxtfLS9jN/MxTdPtkCml6lQqB1Zk6t9
	 UTOaGMyunsafKMBzuegeTmXVcgy+AGFNNKTjmaBNVnF2H+AysN3npQNzeYPyileyJ8
	 m+UrUekf6ZUKg==
Message-ID: <sashiko-outbox-294739@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] vsock/virtio: set socket owner on collapsed RX skbs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia Jia" <physicalmtea@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20270101133921.45540-1-physicalmtea@gmail.com>
References: <20270101133921.45540-1-physicalmtea@gmail.com>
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
Date: Fri, 01 Jan 2027 13:57:04 +0000

> virtio_transport_recv_pkt() attaches every received skb to the target
> socket with skb_set_owner_sk_safe() before queuing it on vvs->rx_queue.
> When virtio_transport_collapse_rx_queue() merges small queued skbs into
> a freshly allocated linear skb, however, it leaves new_skb->sk as NULL.
>=20
> When the socket is attached to a BPF sockmap/sockhash with an SK_SKB
> verdict program, sk_psock_verdict_data_ready() invokes
> virtio_transport_read_skb(), which dequeues the collapsed skb and passes
> it directly to sk_psock_verdict_recv(). The BPF program runs before
> sk_psock_verdict_apply() calls skb_set_owner_r(), so skb->sk must already
> be set by the transport.
>=20
> bpf_convert_ctx_access() turns reads of ctx->family into instructions
> that dereference skb->sk without a NULL check. A verdict program reading
> this field on a collapsed skb therefore causes a kernel NULL pointer
> [ ... ]
> skb_set_owner_sk_safe() so collapsed skbs preserve the same ownership
> invariant as non-collapsed skbs on vvs->rx_queue.
>=20
> Fixes: 2a12c05aef21 ("vsock/virtio: collapse receive queue under memory p=
ressure")
> Signed-off-by: Jia Jia <physicalmtea@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101133921.4554=
0-1-physicalmtea@gmail.com?part=3D1

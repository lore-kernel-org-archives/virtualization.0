Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322417;
	b=Ugv5fdG0ilddcfjv90drTKxrzzd8OtuKlGHMiZ4JvgMIFNYhH6ZVXO3N9hjz8lFJQ/vc
	 Rm72XhWKU1vSBiqv70dJC9df7wuCRSRQYbAl9TntSqwC3+GYlfTLfp9YlK+UuVN/m73oi
	 DK3N6QXNpva2FEysC1aAKZtMtLbUkmdp4FmNEuOZU2YHgWDS9ETE0gon0Yi3Kjm+C561a
	 TX+w1UK+uPdjo5jBfGRsWkYZDULnSKnbc5L8/p3LnGbwfNGIGDHdzetIOpPP5g05c69iK
	 vJkua853ANsTP2Ts0Hp8s39UUR2ihA78EtR3a+RAz0NFM+lZA6Q1JS7JHG5u9xRowdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322417;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ja9+ww0TgkNSnCMwUL42Qgyner4yrWk1ITmtKlEZLPQ=;
	b=gjZ9LoGhv9qQlvY67XA3Q79//KV26n4bX/khHRqteduwwdK7GLPybmOkm0k1JIVbXlNE
	 gxQsHRkgcC27R+tqkhYlknEzp9v2HmL/wVbDuzVuytdPbFNgEmN/BGjrhOPe5f7W91UU9
	 ib8BIg4mhCBmc8XBV6AMRQUtmYslhU5pJsEiiIAJHGyK0Wwg9HB0tVqW4F8C5iLeepUBX
	 cC3st8mcgC/ZkGJxCVNx+3sWkj4sh38al9hgoOp3yCKXXc+kguFku2hG6wQs/8pt7nxGe
	 TD2kGKXcW3b+jVQIY+2/S3FF0hmZpMTdHeJK+WtSasCY/irwyse04etE6OK4D9p0yDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsteLCGm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A23EA606A683;
	Thu,  3 Dec 2026 18:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsteLCGm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BCFB1F00923;
	Thu,  3 Dec 2026 18:26:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796322417;
	bh=ja9+ww0TgkNSnCMwUL42Qgyner4yrWk1ITmtKlEZLPQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HsteLCGmlNZOShf5kDYDsoHKCNS/yzC/pxo5rgjLzq8rdNyMqZasofP3OldQleejq
	 5uTeBfnAODhCUq5nr168Sjk7v8Yet4e8SKh+URxgv6RwWKoj4DSxiIbzvysVFExpnx
	 TmcCsfkb5jmNyMbRqkoCGWfJZhHSFaYyf+/3CGmRmseBfRnSpiFZ+V9++6tcq3L9gR
	 Hh9Eyc976qNVwzkLYYR1vLfQtEkRRgFZUrzOGHMh4myCTa47Vy1kn82JYR9VnFI6Xz
	 2f62LnVD6mJm/Qj1VRHF5yLfIAfdCnCaCkhQlRd8UkA910ry3Z39e1+kZ5TZ3lbJTP
	 YYDXTghgkePUg==
Message-ID: <sashiko-outbox-248383@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] vsock/virtio: wait for EOM before reporting
 SEQPACKET readable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261202181307.73934-1-bugs@stellman-greene.com>
References: <20261202181307.73934-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 18:26:56 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] vsock/virtio: wakeup mismatch for SOCK_SEQPACKET in
  vsock_data_ready()
--

commit 4cf63f25637b2c89719d5209aa6314e30eb8d4ba
Author: Andrew Stellman <astellman@stellman-greene.com>

vsock/virtio: wait for EOM before reporting SEQPACKET readable

This commit updates virtio_transport_notify_poll_in() to check
virtio_transport_seqpacket_has_data() instead of comparing queued bytes
against target for SOCK_SEQPACKET sockets.

> diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virt=
io_transport_common.c
> index 1e762a480df49..d659986bb48b0 100644
> --- a/net/vmw_vsock/virtio_transport_common.c
> +++ b/net/vmw_vsock/virtio_transport_common.c
> @@ -1107,7 +1107,11 @@ virtio_transport_notify_poll_in(struct vsock_sock =
*vsk,
>  				size_t target,
>  				bool *data_ready_now)
>  {
> -	*data_ready_now =3D vsock_stream_has_data(vsk) >=3D target;
> +	/* A SEQPACKET message is readable only after its EOM packet arrives. */
> +	if (sk_vsock(vsk)->sk_type =3D=3D SOCK_SEQPACKET)
> +		*data_ready_now =3D virtio_transport_seqpacket_has_data(vsk) !=3D 0;
> +	else
> +		*data_ready_now =3D vsock_stream_has_data(vsk) >=3D target;
> =20
>  	return 0;
>  }

[Severity: Medium]
Should vsock_data_ready() also check for a completed message on
SOCK_SEQPACKET sockets instead of comparing vsock_stream_has_data(vsk)
against sk->sk_rcvlowat?

When virtio_transport_recv_connected() enqueues a VIRTIO_VSOCK_OP_RW
packet, it wakes waiters through vsock_data_ready():

net/vmw_vsock/af_vsock.c:vsock_data_ready() {
	struct vsock_sock *vsk =3D vsock_sk(sk);

	if (vsock_stream_has_data(vsk) >=3D sk->sk_rcvlowat ||
	    sock_flag(sk, SOCK_DONE))
		sk->sk_data_ready(sk);
}

Leaving vsock_data_ready() on the byte-count and sk_rcvlowat check while
virtio_transport_notify_poll_in() checks completed messages puts the wait
and wakeup conditions out of sync.  If userspace raises SO_RCVLOWAT (or a
0-byte EOM message arrives with the default sk_rcvlowat of 1), a complete
message smaller than sk_rcvlowat makes virtio_transport_notify_poll_in()
report readable, but vsock_data_ready() does not call sk_data_ready(),
leaving threads blocked in poll(), epoll_wait(), or recv().  Conversely,
each non-EOM fragment of a multi-packet message exceeds the default
sk_rcvlowat of 1 and triggers sk_data_ready() (and SIGIO for O_ASYNC
sockets) even though poll and recv() still see no completed message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202181307.7393=
4-1-bugs@stellman-greene.com?part=3D1

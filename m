Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584545;
	b=C+4dGXTKKG7Crfjtd4mJ4QKBcP/JVe+H/LB33eq0sp8b8MyTfEcm4g5SXGJf7A4o4tYU
	 hX4+9N3S+87SK+TVMXJBf/PGsQuLA+k+9unOD4srWju7TwA9SKd+UPjn4TaEyCMIBk+uc
	 xjKeUMZ8etTr9A7T+c8LgzTO91xMRX4/Yl5zWQp8rlfqqfJXG0XlH4fSnntg4LceLOKFC
	 EHobLryH4cGGcMdaz+ZWRbNW4/hZfOcUHlt7t+97F9wJxYTABl3hWzX3iStTniFo9Z63Z
	 i41sW4hlF03j9yZg83umstCN/TwJjpa2QWRpXb36NKGllVnp5dv4h06SS6w1L63PABg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584545;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=++3jc56ttI9sTl1ayI32aVcyfP6iGK1nijYt0QQAcOg=;
	b=gU5r0emKJA29DE7V9NWQccxaQOPZoE+aPTlK4BNZuEFKwHCW8MtvmaSizfGbeaylvlWA
	 bvjxxXT+NGoh+V4MvGzkR8sUm+kEYRpxIGBntniaLNvQvaQF1Rmvz2mjDJhKVwOrUJW0K
	 s8Z2AffL8ouBvNYsr/qYdtWrBuhaVkFlntm1k3jrOAOZOaaCx2O9+33KD9PNzj0TMmXwL
	 odKMiJr0TDMxqS+bhSVxdGqW/182ynOQ0wQbMsOtojTOTpOWn1ya2FY9sZIwaprpIsYOU
	 bRwBjxVNXB82RfL3eK83Njs4V09KOzsBjTfTxvujgmF5315/25iPSq8gADzn0X/oDlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ma82ez1h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D05606A31F;
	Sun,  6 Dec 2026 19:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ma82ez1h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 116581F0092B;
	Sun,  6 Dec 2026 19:15:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796584545;
	bh=++3jc56ttI9sTl1ayI32aVcyfP6iGK1nijYt0QQAcOg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ma82ez1hp/AMdVeSkSWkdLxGyYpAytIx4kewpPVoSWULH3o3PQMe83mFn0YB80t5S
	 DAEvy5D/KTGyI0bmcPnXqnnAkzMMqxj7Dg5o2oUPTTgVrrRR/exEYkC/0oT9K1pWCW
	 sjzewLgmvmNWeRY+0vK+5xjgeHluKMSCkn/IWsqIteQCYjivP9bBwUF3UKQDTVlUBZ
	 BiF5THRAcSRPXoe5l//1wfumGzaT8KhpLcNOZJ3/D947OOSa1erNRPGt7X4sVgd+zB
	 aWh+/v+poZNDSMxp7RgMG9RUMWdQImk5n1/aAFz+cNSG2khLSvbNkis/yscliJgi4G
	 l8/X1o8BbF/fw==
Message-ID: <sashiko-outbox-252763@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3] vsock: wait for EOM before reporting SEQPACKET
 readable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261205191532.24016-1-bugs@stellman-greene.com>
References: <20261205191532.24016-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:15:44 +0000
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
- [Medium] vsock: vsock_data_ready() misses wakeups for 0-byte SEQPACKET
  EOM messages
--

commit 106a183aabbee899c69c3b97218d21d217c3c87e
Author: Andrew Stellman <astellman@stellman-greene.com>

vsock: wait for EOM before reporting SEQPACKET readable

This commit changes virtio_transport_notify_poll_in() to check for a
complete message via virtio_transport_seqpacket_has_data() for
SOCK_SEQPACKET, and restricts the SO_RCVLOWAT check in vsock_data_ready()
to SOCK_STREAM sockets.

> diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
> index 1d7d53542724f..8f3daee52d45a 100644
> --- a/net/vmw_vsock/af_vsock.c
> +++ b/net/vmw_vsock/af_vsock.c
> @@ -1118,8 +1118,12 @@ EXPORT_SYMBOL_GPL(vsock_stream_has_space);
>  void vsock_data_ready(struct sock *sk)
>  {
>  	struct vsock_sock *vsk =3D vsock_sk(sk);
> +	int target =3D 1;
> =20
> -	if (vsock_stream_has_data(vsk) >=3D sk->sk_rcvlowat ||
> +	if (sk->sk_type =3D=3D SOCK_STREAM)
> +		target =3D sk->sk_rcvlowat;
> +
> +	if (vsock_stream_has_data(vsk) >=3D target ||
>  	    sock_flag(sk, SOCK_DONE))
>  		sk->sk_data_ready(sk);
>  }

[Severity: Medium]
Can vsock_data_ready() miss wakeups for a zero-length SOCK_SEQPACKET
message?

A peer such as a guest over vhost-vsock can send a zero-length
VIRTIO_VSOCK_OP_RW packet with VIRTIO_VSOCK_SEQ_EOM on an empty receive
queue.  virtio_transport_recv_enqueue() queues the skb and increments
vvs->msg_count while leaving vvs->rx_bytes at 0.

virtio_transport_notify_poll_in() now reports readable because
vvs->msg_count is non-zero, while vsock_stream_has_data() returns 0.
vsock_data_ready() then skips sk->sk_data_ready(sk), leaving blocked
poll/epoll waiters asleep until another packet or disconnect arrives.

Also checking vsock_connectible_has_data(vsk) > 0 for SOCK_SEQPACKET in
vsock_data_ready() would wake waiters on zero-length EOM messages while
keeping per-fragment callbacks for packets that carry data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205191532.2401=
6-1-bugs@stellman-greene.com?part=3D1

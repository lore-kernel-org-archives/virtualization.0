Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798872561;
	b=iUmjXoB1+bKpec0daBbVgGJim5OZk8qjUSQykNE79fTANYOCVJSk5yy8wv/v3P2fSRn3
	 /cdzDSh+jbgKfFX/ourEsaYIacf1dmkgoLI9MR15gsUyMTiFxP7Wau4GuY7T1uAgBtMkL
	 EFPCOqOu1hnYVBMHWY4xoQANkA+gp3WH2FNe/h4s8bcCqxROoKVGP4XIMwTPeDAtOAycT
	 jzMOfxtQlTUz6yuOU9JjQhC0WqYWLoCsL5YezIKQedUmIc3qLQNG3uSAjZ+oEPp0MpEPQ
	 GrF5jpAIIgphsUgZ5VpZ8kmqv4XS/b00QxoPUCgYZ4AUshPjHOnKpBkvOQn6w+aQAFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798872561;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9BK8o0YSgqJu+ty721q3K4jiGVl83XlGrzpx7uyDIqo=;
	b=exKaf4jqh1yONqZXdhrPCvhwUXTUWk5I2R819EOEU0glbaVGAgf8Ue+RH0bFoKfkUZ5r
	 uzSARvH+W4nsgtURAicIL4lDYV/d1oaPAa8BODEa9sBRGhu0rpKt1h2TXkh4Hw1IzRfz2
	 BRCfu3BVSh4MV6srKc9yeF862JoQQ/H7j+DAq56QhOQc8Orxoc6vYKQdrivEYx46nl/tF
	 bFMk9PChv+wEJknqYKQiXbMLgoJxOwJHnNaeYWoRZvDLpALF46rKetbhWbrd/L2joXhDj
	 3Par9BXpNih0X+FIGZ9lXLTgxtcDt9uxU+m3AgsDYdS0fDfyoCecxPULjMb7tUZVpAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUn+7iT4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56CCD606A31F;
	Sat,  2 Jan 2027 06:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUn+7iT4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B63411F000C4;
	Sat,  2 Jan 2027 06:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798872560;
	bh=9BK8o0YSgqJu+ty721q3K4jiGVl83XlGrzpx7uyDIqo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kUn+7iT490uFUXu0WPoEdn4tnoYFYAqBu3XVTTZQdiWx7jbm+//Dt/HfeNYu45dkg
	 7SojHAuQ6Leu/4uiYOisdh3jw68TXRIgkyS2t0uQT1V4AIkObmhcQKt8TldcpO2izk
	 32B4QCtz8ETg3g2R9+nIhYFmmcp9zeszL0ytpLQYx/FDqnAsMpw2muWEQ5X158n1Tj
	 sR8vgjLwTK/pY8yrJ9dL/bWrlYn8T5xY91jc4+ZKWu7bVBWlPoySEE5cnKKWDh8ufm
	 h//eCD/M7Q7yaDRHSFsunQlDD4oq71zmMYqaIkY0iM8RCpuq9pbvVwQ2tz5Itu9erE
	 Yt3kWMoHVP5QA==
Message-ID: <sashiko-outbox-295225@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] vsock/virtio: don't wait for more data than the
 peer can send
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rahul Kumar Rai" <learn.rahul.rai@gmail.com>
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20270101-gift-53-0101-121718-v1-1-3484b5297c75@gmail.com>
References: <20270101-gift-53-0101-121718-v1-1-3484b5297c75@gmail.com>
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
Date: Sat, 02 Jan 2027 06:49:20 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] vsock/virtio: blocking recv() hangs for non-multiple
  SO_RCVLOWAT > window
- [High] vsock/virtio: partial SKB read deadlocks poll() and send()
- [Medium] vsock/virtio: missing sk_data_ready() wakeup when TX window
  shrinks
- [Medium] vsock/virtio: untrusted peer buf_alloc bypasses SO_RCVLOWAT
  readiness
- [Medium] vsock/virtio: unconditional tx_lock in
  virtio_transport_is_readable() hot path
--

commit caf4c4b68b29d39f311a4a6a04c073ef52311193
Author: Rahul Kumar Rai <learn.rahul.rai@gmail.com>

vsock/virtio: don't wait for more data than the peer can send

This commit adds virtio_transport_is_readable() to cap the readability
threshold to the effective TX window, and uses it in
virtio_transport_notify_poll_in() and virtio_transport_recv_connected().

> diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virt=
io_transport_common.c
> index bd2d43ff12138..9e0aa6abc9e2e 100644
> --- a/net/vmw_vsock/virtio_transport_common.c
> +++ b/net/vmw_vsock/virtio_transport_common.c
> @@ -974,6 +974,22 @@ static u32 virtio_transport_tx_buf_size(struct virti=
o_vsock_sock *vvs)
>  	return min(vvs->peer_buf_alloc, vvs->buf_alloc);
>  }
> =20
> +/* The peer may have a smaller buffer and stop before SO_RCVLOWAT is rea=
ched.
> + * Don't wait for more than it can send without a credit update.
> + */
> +static bool virtio_transport_is_readable(struct vsock_sock *vsk, size_t =
target)
> +{
> +	struct virtio_vsock_sock *vvs =3D vsk->trans;
> +	s64 data =3D vsock_stream_has_data(vsk);
> +	size_t window;
> +
> +	spin_lock_bh(&vvs->tx_lock);
> +	window =3D virtio_transport_tx_buf_size(vvs);
> +	spin_unlock_bh(&vvs->tx_lock);

[Severity: Medium]
Does virtio_transport_is_readable() need to acquire vvs->tx_lock before
checking whether data <=3D 0 or data >=3D target?

As written, every VIRTIO_VSOCK_OP_RW packet in
virtio_transport_recv_connected() and every vsock_poll() call acquires
vvs->tx_lock even when the RX queue is empty or the default SO_RCVLOWAT
of 1 is already met.  On full-duplex connections, that contends with
virtio_transport_consume_skb_sent() taking vvs->tx_lock on TX completion.

Returning early on data <=3D 0 and data >=3D target would avoid taking
vvs->tx_lock on the common fast paths.

> +
> +	return data > 0 && data >=3D min(target, window);
> +}

[Severity: High]
Can a partial skb read still deadlock poll() and send() here?

The sender stalls in virtio_transport_has_space() when unacknowledged
bytes reach window, which on the receiver corresponds to vvs->buf_used +
(u32)(vvs->fwd_cnt - vvs->last_fwd_cnt), not unread vvs->rx_bytes.

In virtio_transport_stream_do_dequeue(), a partial read of the head skb
decrements vvs->rx_bytes without unlinking the skb or advancing
vvs->fwd_cnt, so no credit update is sent.

With a 256 KiB window and SO_RCVLOWAT of 512 KiB, after the sender fills
256 KiB and blocks, a 4 KiB read drops rx_bytes to 252 KiB while buf_used
remains 256 KiB.  The next poll() sees data < window and blocks forever
while the sender waits for credit.

Checking whether vvs->buf_used + (u32)(vvs->fwd_cnt - vvs->last_fwd_cnt)
has reached window would match the condition that stalls the sender.

[Severity: Medium]
Can an untrusted peer bypass SO_RCVLOWAT by advertising a tiny buf_alloc?

virtio_transport_space_update() copies hdr->buf_alloc into
vvs->peer_buf_alloc with no lower bound.  A guest on vhost-vsock can set
hdr->buf_alloc to 0 or 1 while sending data, collapsing window so any
1-byte packet triggers sk_data_ready() and EPOLLIN.

That defeats SO_RCVLOWAT coalescing on the host, and if the receiver
follows EPOLLIN with a blocking recvmsg(), __vsock_stream_recvmsg() still
waits for the uncapped sock_rcvlowat() target and blocks.

[ ... ]

> @@ -1602,7 +1618,9 @@ virtio_transport_recv_connected(struct sock *sk,
>  			vsock_remove_sock(vsk);
>  			break;
>  		}
> -		vsock_data_ready(sk);
> +		if (virtio_transport_is_readable(vsk, sk->sk_rcvlowat) ||
> +		    sock_flag(sk, SOCK_DONE))
> +			sk->sk_data_ready(sk);
>  		return err;

[Severity: High]
Does blocking recvmsg() still hang when SO_RCVLOWAT is larger than window
and not an exact multiple of it?

Suppose the receiver sets SO_RCVLOWAT to 300 KiB with a 256 KiB window,
and the sender sends 300 KiB.  After the first 256 KiB arrive,
__vsock_stream_recvmsg() drains them, triggers a credit update, reduces
target to 44 KiB, and sleeps in vsock_connectible_wait_data().

When the remaining 44 KiB arrive, virtio_transport_recv_connected()
compares them against sk->sk_rcvlowat (300 KiB) capped to window (256
KiB), sees 44 KiB < 256 KiB, and skips sk->sk_data_ready(sk).  The
reader hangs forever even though all 300 KiB were delivered.

>  	case VIRTIO_VSOCK_OP_CREDIT_REQUEST:
>  		virtio_transport_send_credit_update(vsk);

[Severity: Medium]
Can shrinking the buffer size mid-connection leave a sleeping reader
stuck without a wakeup?

Suppose 256 KiB are queued with SO_RCVLOWAT of 512 KiB and a 1 MiB
window, and the peer lowers SO_VM_SOCKETS_BUFFER_SIZE to 256 KiB,
sending VIRTIO_VSOCK_OP_CREDIT_UPDATE and stalling at 0 TX credit.

virtio_transport_space_update() shrinks vvs->peer_buf_alloc so
virtio_transport_is_readable() becomes true, but neither
VIRTIO_VSOCK_OP_CREDIT_UPDATE nor VIRTIO_VSOCK_OP_CREDIT_REQUEST calls
sk->sk_data_ready(sk), leaving a sleeping poll() or recv() stuck.

The same lost wakeup happens in virtio_transport_notify_buffer_size()
when the receiver lowers its own vvs->buf_alloc while data is queued
below SO_RCVLOWAT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-gift-53-01=
01-121718-v1-1-3484b5297c75@gmail.com?part=3D1

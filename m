Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069523;
	b=dgYuHx/Gj2jwlbIr2IBGJSXb2Ct5Ppoo0qZP1g+/2791w3BTAsNHbtVMYvUlJbQKKt2v
	 MmzRBVVcPfWrii5nFLu1umPDcRTQFaC9+0oLw5KnSeXimGR/Cq7ULigYU4wCTk45n7VNW
	 IGKdYBfgb9jcINzIQo4bF5FYVTM0SC2sKa+0Nj8bG54GIsrFlNV92G4V2jBAi8hUJZR/9
	 ZU8ceEycycJcKuakQ/4yJLea0L+QD9iNMxckvWS04Co7NgZCIv7SHTf6bNlzx0MHx17XG
	 dWtY0+sfL9vtWZUM8ec6pCbOo7PLdcvbbBiVmBR1Tntfzzg6iRRs34WYSH9bvOQF0nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069523;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Vkyx6WYFOntrFNkjpf8McjRb3z+tntsvM+sgpRSXsNU=;
	b=N1k1R63fbLpt4p6BIU1mOgoJVTjWDNyPhkIda94sSVWUw9cj+A8aOUH0+9vyKiWr3hfo
	 sgS8HP08aLdiE64ZiLt1hdH7pfxeze9QUfJVDyHPPW1OC/z6qafq9EQmyMPHvM0lWlEpg
	 aRStfyTt8oP878MQNmzVIPKPHvfwp3LhwzZL3UvzjlVIbyp2GTfrsaQksDsROPjVCO+sy
	 GYBENBSKOlYsQsBmOKVHesN3EG7V669hDg5rooJ+5MEO02FOqIbvFMGk2uXoSD22JbleR
	 roqoSyD0kAk6KxJBO44i5HeqJyCSLDJQn8U2EwikrMjxG6JfSO2JE76frUqeN7PJuhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtyVVbt6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCAA606A327;
	Sat, 12 Dec 2026 09:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtyVVbt6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68EE51F00936;
	Sat, 12 Dec 2026 09:58:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797069523;
	bh=Vkyx6WYFOntrFNkjpf8McjRb3z+tntsvM+sgpRSXsNU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QtyVVbt644fq5J0+ZpeAIzBocYSbWVFH9CXVz7Kepo2mdctBr0Ob/AsUz43wEVId/
	 f7t70Tel/ZX/EmqoK5OCpn88ZCjooWV6bkYxOrq/BhskzKYUv1xx2uOH+8dSqGVKG0
	 W1ptFEgTyaHrAswbM/oKFXYUT3penaTQ4Yk52RhDIDLOWO6FmJbETiI/OFdOVxH7TI
	 bmITYe5Fjq1F8Vv6pWCeJaRojKUh2ErkeaxiQwmJjEpKPYbO1N3EUANVqB1ailC9B1
	 wxWv9y8PLziaotT8G9lG57Q++tPQZqG8Et7FopZDWhdlRKWvUevtPEFOPTb5eLT4Dj
	 K9K0NgcR9z0mg==
Message-ID: <sashiko-outbox-265344@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] vsock/virtio: account TX skbs to the
 =?utf-8?b?c2VuZGVy4oCZcw==?= memcg
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jonathan Bastari Thamrin" <thamrinjonathan@gmail.com>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261211-vsock-l2-v1-1-762f8b038216@gmail.com>
References: <20261211-vsock-l2-v1-1-762f8b038216@gmail.com>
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
Date: Sat, 12 Dec 2026 09:58:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] vsock/virtio: virtio_transport_collapse_rx_queue() bypasses
  memcg accounting
- [High] vsock/virtio: GFP_KERNEL_ACCOUNT on control skbs breaks
  teardown and credit
It also noticed 1 related pre-existing issue this patch does not
introduce:
- [High] vsock: broken SEQPACKET atomicity in
  virtio_transport_send_pkt_info() [1]
--

commit 1c6e1bce10249f2cc39ded000c00ee839ccda818
Author: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>

vsock/virtio: account TX skbs to the sender's memcg

This commit switches virtio_transport_alloc_skb() from GFP_KERNEL to
GFP_KERNEL_ACCOUNT so transmitted vsock skbs are accounted to the sending
task's memory cgroup.

> diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virt=
io_transport_common.c
> index 1e762a480df49..ab90046a038c7 100644
> --- a/net/vmw_vsock/virtio_transport_common.c
> +++ b/net/vmw_vsock/virtio_transport_common.c
> @@ -227,7 +227,7 @@ static struct sk_buff *virtio_transport_alloc_skb(str=
uct virtio_vsock_pkt_info *
>  	if (!zcopy)
>  		skb_len +=3D payload_len;
> =20
> -	skb =3D virtio_vsock_alloc_skb(skb_len, GFP_KERNEL);
> +	skb =3D virtio_vsock_alloc_skb(skb_len, GFP_KERNEL_ACCOUNT);
>  	if (!skb)
>  		return NULL;

[Severity: High]
Can virtio_transport_collapse_rx_queue() still bypass memcg accounting over
vsock_loopback?

When skb_queue_len(&vvs->rx_queue) reaches vvs->buf_alloc / SKB_TRUESIZE(0)
in virtio_transport_recv_enqueue(), virtio_transport_collapse_rx_queue()
copies queued packets into replacement skbs allocated with GFP_KERNEL and
frees the original sender-accounted skbs via consume_skb().  That uncharges
the sender's memcg while leaving the payload pinned in unaccounted slab
memory, so an unprivileged task in a memory.max-limited cgroup can still pin
unbounded kernel memory over loopback.

Changing that allocation to GFP_KERNEL_ACCOUNT alone is not enough because
vsock_loopback_work() runs in a root-cgroup kworker thread, so preserving
accounting across collapse requires explicitly charging the socket's memcg
(for example via set_active_memcg() with sk->sk_memcg).

[Severity: High]
Should GFP_KERNEL_ACCOUNT be restricted to data packets rather than applied
to zero-payload control skbs?

Charging OP_SHUTDOWN and OP_RST skbs in virtio_transport_close() can trigger
a memcg OOM kill during close() at memory.max.  For an exiting OOM victim,
try_charge_memcg() fails with -ENOMEM, virtio_transport_close() ignores the
error, and close_work delays purging vvs->rx_queue by VSOCK_CLOSE_TIMEOUT
(8 seconds), keeping the victim's queued skbs charged after exit.

On the receive path, virtio_transport_stream_do_dequeue() and the other
dequeue callers charge OP_CREDIT_UPDATE to the receiver's memcg and ignore
-ENOMEM, which can OOM-kill during recvmsg() or drop the credit update and
permanently deadlock a zero-credit sender.

In vhost_vsock, virtio_transport_recv_listen() runs in the VMM's memcg via
vhost_task_create() and ignores -ENOMEM from virtio_transport_send_response=
()
after enqueueing the child for accept(), leaving a half-open connection whi=
le
the guest connect() hangs.

Keeping GFP_KERNEL for control packets and using GFP_KERNEL_ACCOUNT only wh=
en
payload_len > 0 (or info->op =3D=3D VIRTIO_VSOCK_OP_RW) avoids these regres=
sions
while still accounting payload buffers.

[Severity: High]
This problem wasn't introduced by this patch, but switching to
GFP_KERNEL_ACCOUNT makes mid-message -ENOMEM failures in
virtio_transport_send_pkt_info() [1] reachable under cgroup memory
limits, breaking SOCK_SEQPACKET atomicity.

When a multi-skb SOCK_SEQPACKET message fails to allocate a later skb in
virtio_transport_send_pkt_info(), the loop breaks and returns a short write
after earlier fragments were already queued without VIRTIO_VSOCK_SEQ_EOM.
If vsock_connectible_sendmsg() is then interrupted or non-blocking, the
partial message is orphaned on the wire and the peer hangs waiting for the
missing EOM flag.

[1] https://sashiko.dev/#/bug/linux-94ae2788-690e-4957-95ae-f531539697ac

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-vsock-l2-v=
1-1-762f8b038216@gmail.com?part=3D1

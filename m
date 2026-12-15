Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315477;
	b=XV2F7PT/vMw3bUUKwl7m95N6e5cy50vCGBYA+2/OssCrVUTKVGuDKZvgmd+2eo9ZR1G8
	 m1jGZs6R/9Cgwf04CAeImD4Wx3hXUkT3Agnhrm5QkUPuFvbdbaoZ6lEcaZyB5phGpc3oo
	 naTASwV53SUoah1YWbZhsibcfUqY/JoV2qKLfqMv/S3Ik0ANdebXhJlnOPMeKd6ddkr8x
	 BNmykdQVbNfxVJp/drB3ldW/NOtEW0ZZYHR0S3xZteL4Dgi8cOA/5thw//UNcBE5c6tb+
	 0En9tcgd9lgfwzNTvPlz+HtHMWg0kB1RFo1i3ogxV4HU0rH+KeMGdCO8eC86nACZzBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315477;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=p9+MZl1QFnnF2UAUh044lE42JLhLuXbY5YtB/I0E4ag=;
	b=ln8qOrDRl+J6iqXlKILAavnAhdqYvt0eoBc/7dNy3Ll1/947ckSrFoxF6dJ2ASXP052I
	 4zjS8eBSXB3HUrcfMfYI+bcuDWLpg3V1r/3LdlAsZgMWjg2dbPwMEC7IC7pya/tgtCZE/
	 ZP9iEXYB5cZaH3w2iWo1IwYGr43tPi+5xBRkRutyuA6STPlxZgvdm9ZO2P7C78XVzrr5q
	 qmk0Ov8JJ3a1Iodup5fBEXdJcL7UdMFCpkmCigz5onoDg4WJ+BUsZD2xkN0GsDirSRdvF
	 DQsD6MK6wvB2nosJE+M/kxsvUeu7jhzBayASuQBNlQAaI9+qNEmqYG5TFP2ZD+RAVWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otkZgMbd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4095606A31F;
	Tue, 15 Dec 2026 06:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otkZgMbd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEA481F00936;
	Tue, 15 Dec 2026 06:17:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797315476;
	bh=p9+MZl1QFnnF2UAUh044lE42JLhLuXbY5YtB/I0E4ag=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=otkZgMbd/QFabBo/Z8fgxtiLuvWH62LoaGHBMihS3rU+PWsGa9sg6rkTO1QGB55It
	 hmpPTTHkolp7+M1ILyOW9Xd6Pt+HuW6eswRmFI3zdi5JqR2BY0C//mJ/9ZrsnHr1Zd
	 9Nfa7gXhAfrZgcM0UXiE1xwc5eX9SJULq99kX6jVwEl6IhpolAKPe0L+9cjIWi3n5G
	 +DWpxZme1fJ/qBJtTUh7xeVJcJrzYLhDDQCmr6qD/XZY1rYRH/BUbrH+yjafMzQwDh
	 cxj3KErtgxVzeZluEKzIxWzL2AUW0iTwsNX/h+87PlymIRCNLjwUbBpMnE/MBHR7kw
	 v3fcR8uy+tOxw==
Subject: Re: [PATCH net-next v9 3/3] vsock/virtio: amortize RX socket locking
 for stream packets
From: netdev-bot+sashiko@kernel.org
To: physicalmtea@gmail.com
Cc: sgarzare@redhat.com, bobbyeshleman@gmail.com, mst@redhat.com,
 jasowangio@gmail.com, eperezma@redhat.com, xuanzhuo@linux.alibaba.com,
 stefanha@redhat.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 virtualization@lists.linux.dev, kvm@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Tue, 15 Dec 2026 06:17:55 +0000
Message-ID: <179731547525.3136.9935476033637926237@kernel.org>
In-Reply-To: <20261211025655.17892-4-physicalmtea@gmail.com>
References: <20261211025655.17892-4-physicalmtea@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] virtio_transport_rx_work() (net/vmw_vsock/virtio_transport.c)
  now keeps lock_sock() on an established STREAM socket for up to…
- [Medium] When virtio_transport_rx_work() reaches the 64-packet cap, it
  calls release_sock(batch_sk) and then, on the next iteration, takes…
- [Low] When the connected lookup misses,
  virtio_transport_recv_pkt_batch() runs the same lookup twice.

--

vsock/virtio: amortize RX socket locking for stream packets

With this commit, the guest virtio-vsock RX worker keeps the connected
lookup reference and lock_sock() on an established STREAM socket across a
run of up to 64 RW packets for the same flow. The batch ends on a flow
change, non-RW traffic, a socket state change, or the 64-packet cap. A
connected lookup miss falls back to virtio_transport_recv_pkt().

> diff --git a/net/vmw_vsock/virtio_transport.c b/net/vmw_vsock/virtio_transport.c
> index 4f9aa9c4c3aa5..a21579c4d2650 100644
> --- a/net/vmw_vsock/virtio_transport.c
> +++ b/net/vmw_vsock/virtio_transport.c
> @@ -22,6 +22,12 @@
>  #include <linux/mutex.h>
>  #include <net/af_vsock.h>
>  
> +/*
> + * Bound the number of packets processed while an RX worker owns a socket
> + * lock. The 64-packet policy uses VHOST_NET_BATCH as a reference.
> + */
> +#define VIRTIO_VSOCK_RX_BATCH_MAX	64

[Severity: Medium]

How does this interact with the af_vsock paths that take lock_sock(sk) on
the same socket?

Before this patch, virtio_transport_recv_pkt() took and dropped the socket
lock once per packet. Now each of these can wait for a whole batch instead
of one packet:

- the connectible branch of vsock_poll()
- vsock_connectible_sendmsg()
- __vsock_connectible_recvmsg()
- vsock_connectible_wait_data(), when it takes the lock again after a
  wakeup
- shutdown, setsockopt, getname and release

VIRTIO_VSOCK_DEFAULT_RX_BUF_SIZE is SKB_WITH_OVERHEAD(1024 * 4), so 64
packets is about 237 KB. VSOCK_DEFAULT_BUFFER_SIZE is 256 KB.

One batch can therefore queue almost a full receive buffer, and fire its
sk_data_ready() wakeups, while the woken reader is still blocked in
lock_sock(). Credit updates driven by the reader's dequeue are delayed by
the same amount.

The commit message only covers cheaper lookup and lock/unlock. Could it
also describe this trade-off? Latency, request/response, bidirectional or
poll()-based results would help, since the vsock_perf poll()+read()
receiver was replaced with a custom blocking recv() receiver.

The commit message also has this table:

    Fixed-syscall stress test
    (receiver recv() size = sender write size; Gbit/s):

At 64K it shows:

           recv() calls (baseline/series): 50990/33103

2G/64K is 32768, so the series reader gets almost full-size reads. The
recv() count is not fixed for payloads of 4K and above.

Could part of the reported gain come from the reader being held off longer
and reading larger chunks, rather than only from cheaper lookup and
locking?

[ ... ]

> @@ -685,11 +694,45 @@ static void virtio_transport_rx_work(struct work_struct *work)

[ ... ]

> +			prev_batch_sk = batch_sk;
> +			if (!virtio_transport_recv_pkt_batch(&virtio_transport,
> +							     skb, NULL,
> +							     &batch_sk)) {
> +				batch_pkts = 0;
> +				continue;
> +			}
> +
> +			if (batch_sk != prev_batch_sk)
> +				batch_pkts = 0;
> +
> +			if (++batch_pkts >= VIRTIO_VSOCK_RX_BATCH_MAX) {
> +				release_sock(batch_sk);
> +				sock_put(batch_sk);
> +				batch_sk = NULL;
> +				batch_pkts = 0;
> +			}

[Severity: Medium]

Does this cap actually let a waiting task take the socket lock?

After release_sock() here, the next loop iteration runs only these steps
before virtio_transport_recv_pkt_batch() calls lock_sock(sk) on the same
socket again:

- virtqueue_get_buf()
- the length checks
- virtio_transport_deliver_tap_pkt()
- vsock_find_connected_socket_net()

lock_sock() does not hand ownership to a waiter. A task woken by
release_sock() still has to be scheduled and recheck ownership:

net/core/sock.c:__lock_sock() {
	for (;;) {
		prepare_to_wait_exclusive(&sk->sk_lock.wq, &wait,
					TASK_UNINTERRUPTIBLE);
		spin_unlock_bh(&sk->sk_lock.slock);
		schedule();
		spin_lock_bh(&sk->sk_lock.slock);
		if (!sock_owned_by_user(sk))
			break;
	}
	...
}

If the RX worker already owns the lock again, the waiter goes back to
sleep. The gap lasts about one packet's processing time, which is often
shorter than a cross-vCPU wakeup. The loop has no cond_resched() and no
waitqueue_active(&sk->sk_lock.wq) check.

Before this patch, a waiter got this window after every packet.

Can a blocked recvmsg(), close()/shutdown(), setsockopt(), or vsock
delayed work such as close_work or connect_work now be kept out until
rx_work finishes? That happens when the virtqueue is empty, the flow
changes, or a non-RW packet arrives.

The wait is bounded by the RX buffers posted at entry, because refill only
happens at the out label. Even so, it can be much longer than the
64-packet ownership interval the commit message describes.

[ ... ]

> diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
> index bebf63115b263..8764405c07c4b 100644
> --- a/net/vmw_vsock/virtio_transport_common.c
> +++ b/net/vmw_vsock/virtio_transport_common.c

[ ... ]

> @@ -1912,6 +1923,72 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,

[ ... ]

> +	if (!sk) {
> +		sk = vsock_find_connected_socket_net(&src, &dst, net);
> +		if (!sk)
> +			goto recv_pkt;
> +
> +		if (sk->sk_type != SOCK_STREAM) {
> +			sock_put(sk);
> +			goto recv_pkt;
> +		}

[ ... ]

> +recv_pkt:
> +	virtio_transport_recv_pkt(t, skb, net);
> +	return false;
> +}

[Severity: Low]

When the connected lookup misses, or finds a socket that is not
SOCK_STREAM, does this run the same lookup twice?

virtio_transport_recv_pkt_batch()
  vsock_find_connected_socket_net()      <- takes vsock_table_lock, misses
  virtio_transport_recv_pkt()
    virtio_transport_find_socket()
      vsock_find_connected_socket_net()  <- same src/dst again
      vsock_find_bound_socket_net()

So every RW/STREAM packet without a connected match takes vsock_table_lock
twice. Examples are packets for a flow that was just closed, which get an
RST reply, and type mismatches.

The commit message says a miss "falls back to the existing receive path"
but does not mention the repeated lookup. Could the fallback skip the
connected lookup that was already done, or could the commit message note
it?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211025655.17892-1-physicalmtea%40gmail.com

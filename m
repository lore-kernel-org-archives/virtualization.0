Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456207;
	b=uvYOoxECsyh9O6A4mOHxGhF9NLXkxij738dZnNulfqH6FasTThga+D5MjPwn3fIjw3NS
	 dWKEvnxujUF2QvLT4HnEue+s2Zakd6DDZQ/0WJfCpvmh7iMcF6gCjcKKegLgfBBeCasoQ
	 uQ4EG5qqvhbnwF1uJL65qIislSx+Z13kd5u7LwQxzmK/uezWJqWYKWsVjB/M9OMb3d7UO
	 gDtr0rQtAqJTg+WdJBLnm0exUhwOYDpOWPikfgFD4omaeK73ZhvG7Yh3QJCJ7aemcH9yW
	 Zu+m9C9TyxvdqAFIfcsUmSm0z65mGi3Ue+Io9ZBiUEdqzDq+HK89ZrT/hJosOeBQR+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456207;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2DmFk4rxlr/ykGyuhV69HTy7tm8RwaSlTGi+U9gN4+I=;
	b=iQ9JfwrpiECvWMK/BG3Jy3d1SSllozj/qW3VRFkt3O5Gix5YeY9PrrOdJSGi64FSVWbO
	 VsBvuBqkdqv39m/g5sSfW0j85zLCDKdsZWvdX+2M+AVErwXLzeCvtGDJsdYdNFidYz3oe
	 GSOdD/G1yOe6oW4++qwKfW9YBaklUv/krVNZXWONDNDdDqJV53AgL83sqGuTszs4QsOeW
	 gfELWsAd8N86ZlZnNdQ9sMAVDzBXSR+wfBD9nXYPvbS93BHNHsEzPC+oh0rKd8HBE/OoQ
	 QThXuP16U56e8NWNKstMdU/dgoitgl60UfKEoDxXryBoPN2YMqQLL6IbhH3E7x5C97A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ax7+3RnU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE0C9606A33E;
	Wed, 16 Dec 2026 21:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ax7+3RnU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 951AE1F01565;
	Wed, 16 Dec 2026 21:23:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456207;
	bh=2DmFk4rxlr/ykGyuhV69HTy7tm8RwaSlTGi+U9gN4+I=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ax7+3RnU5YD/eG6F5v4eilTmZdbam0BpBNU6AZtG1FQAp3bitMX6R+0HqmICHoY8t
	 lTNrubPwoIyK7tSjyJV/Ss04kVzW1tUAqpaaleaNnB9oIOgB7XbmTVBPzDLX4vlyqc
	 jyu/0riH7YGSOJ7VfBfGtH3eJSsU8xewgxi4WaN/MrTF1ud9mFblsdKE8U6W+HsYjp
	 n9tTZo1gS4PMhYKODxfwqD2HfE9WuRjWFigzATx165nN0UOXZGm0odwXKY5Lc+76vA
	 8EUrTw4uN0gzuhT9oa38YwvDRrce4uzLvPeZwyazyOgbF1l0q8r12WUHeHuk1QL+m+
	 dl6oomB1AVO+w==
Subject: Re: [PATCH net-next v9 5/7] vsock/virtio: support guest device
 network namespace
From: netdev-bot+sashiko@kernel.org
To: bobbyeshleman@meta.com
Cc: sgarzare@redhat.com, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, stefanha@redhat.com, mst@redhat.com,
 jasowangio@gmail.com, xuanzhuo@linux.alibaba.com, eperezma@redhat.com,
 shuah@kernel.org, rdunlap@infradead.org, donald.hunter@gmail.com,
 edumazet@kernel.org, georgezhang@vmware.com, acking@vmware.com,
 dtor@vmware.com, willemb@google.com, virtualization@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, kvm@vger.kernel.org,
 linux-kselftest@vger.kernel.org, sargun@sargun.me, jlinbox@meta.com,
 bobbyeshleman@gmail.com
Date: Wed, 16 Dec 2026 21:23:25 +0000
Message-ID: <179745620512.3136.4399623573633333377@kernel.org>
In-Reply-To: <20261214-vsock-guest-ns-v9-5-6b4dce2b822a@meta.com>
References: <20261214-vsock-guest-ns-v9-5-6b4dce2b822a@meta.com>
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

Critical: 0 · High: 0 · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] After this patch, VSOCK_CMD_DEV_NETNS_SET can move the virtio-
  vsock device into a local-mode netns.
- [Medium] The commit message says sockets cut off by an assign are
  stopped from sending because virtio_transport_send_pkt_info() returns…
- [Medium] virtio_transport_send_skb()
  (net/vmw_vsock/virtio_transport.c:153-155) now picks the vsockmon tap…

--

vsock/virtio: support guest device network namespace

This makes the virtio-vsock device assignable to a network namespace by
setting .netns_assign_allow, and lets stream and seqpacket sockets from
any netns that can reach the device use it. The rx path re-reads the
assigned netns per packet, and the handshake paths now go through
vsock_maybe_set_connected(). virtio_transport_send_pkt_info() refuses to
send from a netns that can no longer reach the device.

> diff --git a/net/vmw_vsock/virtio_transport.c b/net/vmw_vsock/virtio_transport.c
> index 1ddb6839a8fbe..ba90815362120 100644
> --- a/net/vmw_vsock/virtio_transport.c
> +++ b/net/vmw_vsock/virtio_transport.c
> @@ -150,7 +150,9 @@ static int virtio_transport_send_skb(struct sk_buff *skb, struct virtqueue *vq,
>  	if (ret < 0)
>  		return ret;
>  
> -	virtio_transport_deliver_tap_pkt(skb, NULL);
> +	rcu_read_lock();
> +	virtio_transport_deliver_tap_pkt(skb, vsock_g2h_net_rcu());
> +	rcu_read_unlock();
>  	return 0;
>  }

[Severity: Medium]

This takes the tap netns for a TX packet from the netns the device is
assigned to when the skb is added to the vq. It does not use the netns
that produced the skb. Can this deliver one namespace's packets to
another namespace's vsockmon taps?

virtio_transport_send_pkt() ignores its net argument and may defer the
skb to vsock->send_pkt_queue. Suppose a socket in netns A queues skbs
there, for example because the TX vq is full or tx_lock is contended.
VSOCK_CMD_DEV_NETNS_SET then moves the device to local-mode netns B, and
vsock_g2h_net_assign() does not purge the queue. Later:

virtio_transport_send_pkt_work()
  virtio_transport_send_skb()
    virtio_transport_deliver_tap_pkt(skb, B)
      __vsock_deliver_tap()
        if (!vsock_net_check_mode(dev_net(tmp->dev), net))
            continue;

B is in local mode, so this matches only B's own vsockmon devices. B's
taps then get clones of A's packets, payload included. Before this
patch the TX tap call passed NULL, so a local-mode netns never saw this
traffic.

Anyone with CAP_NET_ADMIN over B, such as container root in its own user
ns, could create a vsockmon device in B ahead of time.

Could the tap netns come from sock_net(skb->sk) when skb->sk is set? Or
could the in-flight packets of the reset sockets be purged or filtered
on assign?

[ ... ]

> @@ -587,6 +589,7 @@ static struct virtio_transport virtio_transport = {
>  		.seqpacket_has_data       = virtio_transport_seqpacket_has_data,
>  
>  		.msgzerocopy_allow        = virtio_transport_msgzerocopy_allow,
> +		.netns_assign_allow       = true,

[Severity: Medium]

With this set, VSOCK_CMD_DEV_NETNS_SET can move the device into a
local-mode netns. vsock_g2h_net_assign() then sweeps the connected
sockets with vsock_g2h_reset_unreachable_sk(). Is the host peer of those
connections ever told they were reset?

The sweep changes only local state:

net/vmw_vsock/af_vsock.c:vsock_g2h_reset_unreachable_sk() {
    ...
	sk->sk_state = TCP_CLOSE;
	sk->sk_err = ECONNRESET;
	sk_error_report(sk);
}

When the guest application later closes the socket,
virtio_transport_release()->virtio_transport_close() returns early for
TCP_CLOSE:

	if (!(sk->sk_state == TCP_ESTABLISHED ||
	      sk->sk_state == TCP_CLOSING))
		return true;

So neither a SHUTDOWN nor a RST goes out. The new check in
virtio_transport_send_pkt_info() also returns -ENETUNREACH for anything
else the socket tries to send, including virtio_transport_reset().

The host side stays ESTABLISHED. It only finds out if it sends on that
tuple, because then virtio_transport_reset_no_sock() replies with a RST.
A host application that only reads, such as a server blocked in recv()
or poll() waiting for the guest's next request, would wait forever and
keep the connection open.

The v3 changelog says the sweep RST was dropped on purpose. Still, the
device keeps working after the move, unlike a real unplug. This patch
also sends a RST to the host when it aborts a handshake in
virtio_transport_recv_listen() and virtio_transport_recv_connecting().

Should the sweep also tell the host about the established connections it
drops?

[ ... ]

> diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
> index 027fe41c676aa..c8049dd80cbcd 100644
> --- a/net/vmw_vsock/virtio_transport_common.c
> +++ b/net/vmw_vsock/virtio_transport_common.c

[ ... ]

> @@ -317,6 +320,9 @@ static int virtio_transport_send_pkt_info(struct vsock_sock *vsk,
>  	if (unlikely(!t_ops))
>  		return -EFAULT;
>  
> +	if (!vsock_g2h_reachable_sk(vsk))
> +		return -ENETUNREACH;
> +

[Severity: Medium]

The commit message says this check stops sockets reset by an assign
from sending. Is one lockless check before the send loop enough to keep
data from the old netns off the device?

The check runs once, before the per-skb loop that calls
t_ops->send_pkt(). Take a sender in global netns A that holds
lock_sock:

CPU1 (sender in A)               CPU2 (assign to local netns B)
virtio_transport_send_pkt_info()
  vsock_g2h_reachable_sk() true
                                 vsock_g2h_net_assign()
                                   vsock_g2h_net_swap()
                                   vsock_for_each_connected_socket(
                                     vsock_g2h_reset_unreachable_sk)
  do {
    virtio_transport_alloc_skb()
    t_ops->send_pkt()
  } while (rest_len);

The sweep does not take lock_sock, and nothing waits for a grace period
between the swap and the sweep. The remaining iterations keep sending.
virtio_transport_send_pkt() checks only the_virtio_vsock and the
destination CID before it queues the skb.

There is a second case. skbs from A that are already on
vsock->send_pkt_queue at assign time (for example, TX vq full) are
drained later by virtio_transport_send_pkt_work(), with no reachability
filter. The assign path does not call virtio_transport_purge_skbs() or
cancel_pkt for the sockets it resets.

The sweep sends no RST, so the host still treats these connections as
live and accepts the data. Data from A keeps reaching a device that
local-mode netns B now owns.

The unplug path is stricter. virtio_vsock_remove() clears
the_virtio_vsock and calls synchronize_rcu() before teardown, and
send_pkt() checks the_virtio_vsock for every skb.

Does the assign path need a similar step, along with purging the queued
skbs of the sockets it resets?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-vsock-guest-ns-v9-0-6b4dce2b822a%40meta.com

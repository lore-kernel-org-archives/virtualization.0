Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432559;
	b=If8JUMvtJzcF2wIHA/YJM2lGfgszWrzDIldJ3/M+API476rpGSG7hSI64Jlb2TeIQWCr
	 luGVQldhmUuaa50GwaF4r/w/0iTL+6MGxUaIbwY4CrDxIttaZ/lHQmZ4WCKNcd4ibZTgr
	 4H8s0DQyOn8snI70o35xRLQ38hppWK2af+2JF+tVk6FaLnyy/x1zLhsX+NwD/bY7zMyoL
	 rxU65JvFpkSoYmVgwsMCeVy0NoOwCwnDgEUTc8o4Iw6hliLC37CzN2DrrBKe42ko3WE8V
	 ONn8FfPl/a0JKBnHWNB1HuuOQmRoDLraMtAU6lLXl/EUC+2hixet1iK8nGgSm2yZ27A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432559;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lRRlZ470t9l7+b8SwK0sftN46f5KQV1lDQkP5Qvuwto=;
	b=tOcTgEzjJ61dJ2TBz8VPayWjyYsSblFCTiXkc4L6fvhVZoQFTgiMhNHv3V0IrZYCKpOg
	 13a2TMBzGFBLvO9QNmF8/Suttg0P/iNNsTJ8nsegoYD8G75HSaBgMjdyRt6p3hYZSLbEb
	 w+XL7ul7L2kcjqGtInGnAtaHmf+9I5ujkJ5Lc5qSuSLI/yMN3+kHuNU4T1oW/hxlAikNZ
	 BfDVkI//6wDGhjDCZ/kkbNPKoJ9qBNoWwnPIBXRwMsaMFkFlDjpUZ4ZmsnNnhmwoJZAdb
	 JgQd4OJK9zehZkI0tSCo8Lu6+FGyxUoQzYMmU6OZV5VF5mpux7wAw9Bn1ArReyIrj3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ba8wimH0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFCB6606A320;
	Wed, 16 Dec 2026 14:49:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ba8wimH0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FC361F01562;
	Wed, 16 Dec 2026 14:49:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797432559;
	bh=lRRlZ470t9l7+b8SwK0sftN46f5KQV1lDQkP5Qvuwto=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ba8wimH0hg8ZM0ALcQqp+MT5iIe1YaaT4foM0NzahQ2ydPwDIOFJl8aAhuK3IzC0q
	 2PHt1TQuKpJ1C8gMhqSCL9c8bWuGiSZ0H40EmABSsMqaCEDAsbMcDR6NtkKsf0wq7t
	 fB2Fd42jN+KS7vzHIW+SFRl2IXEBVyquP/tbv70QzzhY29kGAlrQH5nbXP1JTB7kUz
	 YP+1Rtr2b0pOzWb24Y6mt7tHx/pf7vs7eI7XAu6L7x8IbVc1iXlJPE3TnE8DBsoE/E
	 ZXH4TLIFFdLfZmhq/tB+5qA4QWutSp5AMkEmLgb6a0IV3W2XypriDtb5Hj0Ap2QIBk
	 JNlUQ4hSoSpzA==
Subject: Re: [PATCH net] vhost/vsock: do not use SS_UNCONNECTED for sk_state
 in reset_orphans
From: netdev-bot+sashiko@kernel.org
To: bobbyeshleman@meta.com
Cc: stefanha@redhat.com, sgarzare@redhat.com, mst@redhat.com,
 jasowangio@gmail.com, eperezma@redhat.com, davem@davemloft.net,
 kvm@vger.kernel.org, virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com
Date: Wed, 16 Dec 2026 14:49:18 +0000
Message-ID: <179743255818.3136.7917864596965698409@kernel.org>
In-Reply-To: <20261214-vhost-reset-orphans-state-v1-1-97ceb06b193b@meta.com>
References: <20261214-vhost-reset-orphans-state-v1-1-97ceb06b193b@meta.com>
X-sashiko-severity: Critical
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 1 · High: 1 · Medium: 2 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] vhost/vsock: TCP_CLOSE in reset_orphans bypasses
  vsock_connect() guard
- [High] vhost_vsock_reset_orphans() (drivers/vhost/vsock.c) now sets
  sk->sk_state = TCP_CLOSE without checking whether the host socket…
- [Medium] The patch keeps `sk->sk_err = ECONNRESET` and
  `sk_error_report(sk)` in vhost_vsock_reset_orphans() and adds…
- [Medium] vhost/vsock: lockless sk_state write races with recvmsg() and
  sendmsg()
- [Low] The commit message has no Signed-off-by trailer.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  vhost_vsock_reset_orphans() reads vsk->close_work_scheduled and writes…

--

vhost/vsock: do not use SS_UNCONNECTED for sk_state in reset_orphans

This commit changes vhost_vsock_reset_orphans() to set sk_state to
TCP_CLOSE. The old value, SS_UNCONNECTED, equals TCP_ESTABLISHED. The
commit message says recv() now returns EOF instead of -ECONNRESET, the
same as other peer-gone cases such as RST.

> Set sk_state to TCP_CLOSE. Like other cases of the peer going away
> (e.g., RST), recv() now returns EOF instead of -ECONNRESET.
>
> Fixes: 3b4477d2dcf2 ("VSOCK: use TCP state constants for sk_state")

[Severity: Low]
The commit message has no Signed-off-by. In the posted email, the
Signed-off-by line comes after a bare "---" separator. git am treats
everything after that separator as patch notes and drops it.

Could this be resent with the Signed-off-by above the "---" line?

> diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
> index 88a310390eb0a..fd224f7681d92 100644
> --- a/drivers/vhost/vsock.c
> +++ b/drivers/vhost/vsock.c
> @@ -789,7 +789,7 @@ static void vhost_vsock_reset_orphans(struct sock *sk)
>  
>  	sock_set_flag(sk, SOCK_DONE);
>  	vsk->peer_shutdown = SHUTDOWN_MASK;
> -	sk->sk_state = SS_UNCONNECTED;
> +	sk->sk_state = TCP_CLOSE;

[Severity: Critical]
Can this let vsock_connect() undo a connection that is already in
vsock_connected_table?

A blocking connect() sleeps in vsock_connect() with the socket lock
released. When the guest sends VIRTIO_VSOCK_OP_RESPONSE,
virtio_transport_recv_connecting() sets TCP_ESTABLISHED and
SS_CONNECTED, calls vsock_insert_connected() and wakes the caller.

vhost_vsock_dev_release() can run reset_orphans() on that socket
before vsock_connect() rechecks the state. The socket is then TCP_CLOSE
with sk_err = ECONNRESET, and it is still in vsock_connected_table.
vsock_connect() only treats a socket as once-established here:

		if (sk->sk_state == TCP_ESTABLISHED ||
		    sk->sk_state == TCP_CLOSING) {
			err = 0;
			goto out_wait;
		}

Before this patch the stored value was TCP_ESTABLISHED, so this check
matched and connect() returned 0. Now it falls through to the
signal/timeout path or to:

	err = sock_error(sk);
	if (err) {
		sk->sk_state = TCP_CLOSE;
		sock->state = SS_UNCONNECTED;
	}

That clears sk_err and sets sock->state back to SS_UNCONNECTED. vsk is
still hashed in vsock_connected_table, with vsk->transport and
vsk->trans still assigned. The comment above the check, from
002541ef650b and 4f6ac74fa594, says this must not happen.

An unprivileged host user can then build on that state:

- Retry connect() with O_NONBLOCK to another guest on vhost.
  remote_addr is overwritten without vsock_table_lock while vsk is
  still hashed under the old bucket. vsock_assign_transport() returns
  early because the transport is unchanged, so remove_sock() never
  runs. shutdown(SHUT_RD) then clears SOCK_DONE in vsock_shutdown().
  When the new guest replies with RESPONSE,
  virtio_transport_recv_connecting() calls __vsock_insert_connected()
  a second time. That does a second sock_hold() and a list_add() of a
  connected_table entry that is already linked. The hash list is
  corrupted, or the kernel panics with CONFIG_LIST_HARDENED, and a
  reference leaks.

- Retry connect() to a different transport. vsock_assign_transport()
  calls vsock_deassign_transport(), which frees vsk->trans and sets it
  to NULL. reset_orphans() runs before vhost_vsock_stop() and
  vhost_vsock_flush(). A TX skb queued during the short established
  window may still be completing in vhost_transport_do_send_pkt().
  virtio_transport_consume_skb_sent() reads vs->trans without the
  socket lock, so it can touch freed memory or a NULL pointer.

- A sender may have cached transport in vsock_connectible_sendmsg()
  and be sleeping for space. It can wake after the retried connect()
  has cleared sk_err and peer_shutdown and replaced vsk->trans. It then
  calls the old transport's callbacks with a NULL vsk->trans or with
  one owned by a different transport. It can also trip
  WARN_ON(!vsk->transport) in vsock_stream_has_space().

- listen() passes its sock->state == SS_UNCONNECTED check. It moves a
  socket to TCP_LISTEN even though the socket is still in
  vsock_connected_table and still has a transport assigned.

The guest can also trigger the teardown side by shutting down while a
host connect() is in progress.

Would TCP_CLOSING avoid this? virtio_transport_do_close() uses it and
vsock_connect() already accepts it. Or does vsock_connect() need
another way to recognise a socket that was inserted into
vsock_connected_table?

[Severity: Medium]
Does turning this into a real state change race with the readers that
hold the socket lock?

vhost_vsock_reset_orphans() runs from vsock_for_each_connected_socket()
with only vsock_table_lock held, as the comment at the top of the
function says. __vsock_connectible_recvmsg(),
vsock_connectible_sendmsg() and virtio_transport_recv_pkt() read or
write sk->sk_state under lock_sock() and never take vsock_table_lock.
Nothing orders their accesses against this store.

Before this patch the store wrote 1 (TCP_ESTABLISHED) into a socket
that was already TCP_ESTABLISHED. It could not change the result of
any sk_state != TCP_ESTABLISHED check. It is now a plain store of
TCP_CLOSE, with no WRITE_ONCE() and no barrier.

vsock_connectible_sendmsg() checks peer_shutdown before sk_state:

	if (sk->sk_shutdown & SEND_SHUTDOWN ||
	    vsk->peer_shutdown & RCV_SHUTDOWN) {
		err = -EPIPE;
		goto out;
	}

	if (!transport || sk->sk_state != TCP_ESTABLISHED ||
	    !vsock_addr_bound(&vsk->local_addr)) {
		err = -ENOTCONN;
		goto out;
	}

The following order is possible:

- The sender sees peer_shutdown still 0.
- reset_orphans() sets peer_shutdown and sk_state.
- The sender sees TCP_CLOSE.

sendmsg() then returns -ENOTCONN instead of -EPIPE, and no SIGPIPE is
sent. This needs no reordering, so it can happen on any architecture.

__vsock_connectible_recvmsg() reads sk_state first and SOCK_DONE
second. reset_orphans() sets SOCK_DONE first and sk_state second. There
is no write barrier between the two stores and no read barrier in the
reader. On arm64, powerpc or riscv, or if the compiler reorders the
accesses, a reader can see TCP_CLOSE without SOCK_DONE. It then
returns -ENOTCONN instead of 0.

vhost_vsock_dev_release() also calls reset_orphans() before
vhost_vsock_stop() and vhost_vsock_flush(). A TX kick can therefore
still be in virtio_transport_recv_pkt() at the same time, reading and
writing sk_state under lock_sock().

The result is a wrong errno rather than memory corruption, and the
window during VM teardown is narrow. The race is still new with this
patch. vsock_table_lock is a spinlock, so lock_sock() cannot simply be
taken here.

Could the reset be deferred to a context that can take the socket
lock? Or should the stores at least use WRITE_ONCE(), with matching
ordering on the reader side?

[Severity: High]
Can this lose data that the guest already sent to the host?

vhost_vsock_dev_release() calls vhost_vsock_reset_orphans() for every
connected socket of the departing guest. Afterwards it purges only
vsock->send_pkt_queue. Data the guest sent that the host application
has not read yet is still on the socket's rx_queue.

SOCK_DONE is set and sk_state is now TCP_CLOSE. The next recv() stops at
the early state check in __vsock_connectible_recvmsg():

net/vmw_vsock/af_vsock.c:__vsock_connectible_recvmsg() {
    ...
	if (!transport || sk->sk_state != TCP_ESTABLISHED) {
		...
		if (sock_flag(sk, SOCK_DONE))
			err = 0;
		else
			err = -ENOTCONN;

		goto out;
	}
    ...
}

It returns 0 without reaching __vsock_stream_recvmsg() or
__vsock_seqpacket_recvmsg(). This happens for both SOCK_STREAM and
SOCK_SEQPACKET. It is reached during normal VM shutdown or a VMM
restart if the host application has not drained the socket yet.

Before this patch the stored value was 1 (TCP_ESTABLISHED), so recvmsg
got past this check. vsock_connectible_wait_data() checks for queued
data before it checks sk_err. The queued data was read first, and
-ECONNRESET came back only once the queue was empty.

The peer-gone paths the commit message compares this to change state
only once the queue is empty. virtio_transport_do_close() on the
RST/SHUTDOWN path does this:

	sock_set_flag(sk, SOCK_DONE);
	WRITE_ONCE(vsk->peer_shutdown, SHUTDOWN_MASK);
	if (vsock_stream_has_data(vsk) <= 0)
		sk->sk_state = TCP_CLOSING;

vmci_transport_handle_detach() also sets TCP_CLOSE only when
vsock_stream_has_data(vsk) <= 0. Its comment says "we can still receive
if there is data left in our consume queue". VMCI skips that check for
the host CID because the queue-pair memory goes away when the VM
detaches. vhost's rx_queue holds ordinary host skbs, so that reason
does not apply here.

There are also side effects:

- vsock_poll() still reports EPOLLIN | EPOLLRDNORM because
  notify_poll_in() sees queued data, but the next recv() returns 0.

- vsock_stream_inq_hint() returns 1 instead of the real byte count,
  because SOCK_DONE is set and sk_state != TCP_ESTABLISHED.

The commit message's "recv() now returns EOF instead of -ECONNRESET" is
only true when the receive queue is empty.

Should the state change only happen when vsock_stream_has_data(vsk) <= 0,
as in virtio_transport_do_close()?

>  	sk->sk_err = ECONNRESET;
>  	sk_error_report(sk);

[Severity: Medium]
With sk_err = ECONNRESET and sk_error_report() still here, will userspace
get different results for the same reset?

A recv() issued after the reset takes the early SOCK_DONE branch in
__vsock_connectible_recvmsg() and gets 0.

A reader already blocked in vsock_connectible_wait_data() is past that
check. sk_error_report() wakes it, it finds no data and breaks out on
sk->sk_err != 0. __vsock_stream_recvmsg() then does:

	if (sk->sk_err)
		err = -sk->sk_err;

and that reader gets -ECONNRESET.

vsock_poll() also keeps reporting EPOLLERR because sk_err is set, and
SO_ERROR still returns ECONNRESET.

The commit message says "Like other cases of the peer going away (e.g.,
RST), recv() now returns EOF". virtio_transport_do_close() on the RST
path never sets sk_err, so RST gives a clean EOF with no EPOLLERR or
SO_ERROR. TCP_CLOSE plus sk_err is closer to what the guest-side
virtio_vsock_reset_sock() does.

Is it intended that a reader sees EOF or -ECONNRESET depending on
whether it was already blocked? If so, could the commit message say so?

>  }

[Severity: Medium]
This issue was not introduced by this patch. Earlier in this function:

	if (vsk->close_work_scheduled)
		return;

vhost_vsock_reset_orphans() reads close_work_scheduled and writes
SOCK_DONE, peer_shutdown and sk_state while holding only
vsock_table_lock. virtio_transport_close() and
virtio_transport_close_timeout() access the same fields under
lock_sock().

Can this sequence leak the socket?

CPU0 (lock_sock held)                CPU1 (vsock_table_lock only)
virtio_transport_close()
  if (sock_flag(sk, SOCK_DONE))
      /* not set yet */
                                     vhost_vsock_reset_orphans()
                                       if (vsk->close_work_scheduled)
                                           /* still false */
                                       sock_set_flag(sk, SOCK_DONE);
                                       sk->sk_state = TCP_CLOSE;
  vsk->close_work_scheduled = true;
  schedule_delayed_work(...);
  return false;

virtio_transport_close() returned false, so virtio_transport_release()
does not call virtio_transport_remove_sock(). Later,
virtio_transport_close_timeout() finds SOCK_DONE already set:

	if (!sock_flag(sk, SOCK_DONE)) {
		(void)virtio_transport_reset(vsk, NULL);

		virtio_transport_do_close(vsk, false);
	}

It skips virtio_transport_do_close(). That is the only path to
virtio_transport_cancel_close_work()->virtio_transport_remove_sock().

The socket would then stay in the connected and bound tables forever,
and their references would leak. The stale entry could also match a
future guest that reuses the same CID and port.

To hit this, a host application has to close an established socket
while the VMM closes /dev/vhost-vsock. The window is narrow.

Also, peer_shutdown is set here with a plain store, while
virtio_transport_do_close() uses WRITE_ONCE().

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-vhost-reset-orphans-state-v1-1-97ceb06b193b%40meta.com

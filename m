Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595582;
	b=vln659i32cK2ztxKgFtbU4lXvlX36d0vlITT8dm3GYNKE+DrDRUrmNejclLv1k5YiDHQ
	 4MgXV9Pd4XA/s80A3RV9AzH0lz2PD/MeMaIuaJADyK6PSVH/3kb+7NAjNtt6L9F3B/N90
	 QxtI+LUBxvxbwbnbaSbPR6GZ/KJyN540elrgYNRUB1bDCbrZTapmVtB6mnRIFRTWV3Z4d
	 nxbC30BP1xXtwJbeGItF/vrUxT0Ig+wf4pwND8iVJGRRR+vBIGammlddkzscolOkstGCR
	 5dwAvPxuMgj1ab6soxHqV5MfAoVz7k3madJGO3ElDWKtIZPZZuqeA6sCVlRP2WhMsNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595582;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=kRa/dul97wtkKNH10f/w7WbrRJ/0i4DX16fzMh4rD3k=;
	b=rh+NlzPJm9Zdt01qR4COLg7Z4p4LbSfdg/+W244nxf2A9FopOZ+hVo66wF+AI+gHieLr
	 R9rrOtGJvVpMeg/7hFUYaq9LZX/Rdh36jYXweUG6ugGLoJyGr9FIEzJQGX1r8g5kIEyS3
	 g5fg7b9DvDEOTw+06J/ctcE+s0uFoqZ4oD1mq1aANtDwSEmU0GaOYza4oAu1kQe73Nf/W
	 8cIT55d+H/4G8YhvMeJuiWgP6/6K6U0Itl7TCj7lIK1W5TK6iup9ZKygF60sd3zqlPp9V
	 3AwRRnh2y6fJEjSzkioSHVvwcBqRmUyzIVaP0d+vlOf6UuZG7jAhSsETUIenPQv+J+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CgtMicbH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A50D606A31F;
	Wed, 30 Dec 2026 01:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CgtMicbH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACF801F000DA;
	Wed, 30 Dec 2026 01:53:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798595582;
	bh=kRa/dul97wtkKNH10f/w7WbrRJ/0i4DX16fzMh4rD3k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CgtMicbH/Fz500NgW59BQFWixw0MQ9V3G+NlUrxzVAVjxgQUWOvOnKiU2r/y6aS/A
	 TeGYjYEye+7u1g+GxlFJmdJ6gXZaFi6urJ3t7jxDzNgdTXdCsW4v5seKiqg389tIVn
	 0eO0A6aBfrSNa12RDL1l/2P/Qy3SUEghRpcFFbYd28IGb9307SW3+221vpIXLTPCOy
	 oJYV53Y+uxoOVx/cC1RVNULR3CidnQhQK5m22vJBwbWUW2Pj4HMpedLw5gkSTPeMlD
	 TydkUykf4SJjT4SZj4tk/+ZtYF9gU/nN55E3+PZKrWWjZl1s0xsrn8gZSqm9TUqa6J
	 h537VWekcHXYQ==
Subject:
 Re: [PATCH net] vhost_net: do not busy poll a virtqueue without a backend
From: netdev-bot+sashiko@kernel.org
To: omermetekaya0@gmail.com
Cc: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
 kvm@vger.kernel.org, virtualization@lists.linux.dev, netdev@vger.kernel.org,
 kuba@kernel.org
Date: Wed, 30 Dec 2026 01:53:01 +0000
Message-ID: <179859558122.2435140.17166489554112557339@kernel.org>
In-Reply-To: <20261228140258.290752-1-omermetekaya0@gmail.com>
References: <20261228140258.290752-1-omermetekaya0@gmail.com>
X-sashiko-severity: High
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

Critical: 0 · High: 1 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new guard in vhost_net_busy_poll() (drivers/vhost/net.c:573)
  only tests that the paired virtqueue has a backend.
- [Medium] The early return added to vhost_net_busy_poll()
  (drivers/vhost/net.c:573-576) abandons all busy polling when the…
- [Low] The commit message understates the impact for the older kernels
  covered by its Fixes: tag.

--

vhost_net: do not busy poll a virtqueue without a backend

This commit makes vhost_net_busy_poll() return early when the paired
virtqueue has no backend. The aim is to stop vhost from changing
notification state on a ring that is not in use or was never validated.

> vhost_net_busy_poll() disables and enables notifications on the paired
> virtqueue without checking that it has a backend. The ring addresses are
> only validated when a backend is set, so vhost can write to a ring that
> is not in use or was never validated.

[Severity: Low]
This isn't a bug in the code, but could the commit message say more about the
impact on the older kernels covered by the Fixes: tag?

vhost_vring_set_addr() in drivers/vhost/vhost.c only calls vq_access_ok() when
a backend is attached:

	if (vq->private_data) {
		if (!vq_access_ok(vq, vq->num,

so a virtqueue without a backend can carry an arbitrary used pointer.

In this tree vhost_put_user() uses put_user(), which rejects kernel addresses.
Before commit 3b34d6324d1f ("vhost: use "checked" versions of get_user() and
put_user()") it used __put_user(), which has no range check on x86.

On kernels without that commit, can a process with access to /dev/vhost-net
do the following?

  - set an arbitrary used address on the RX virtqueue and never attach an
    RX backend
  - attach a TX backend, set a TX busyloop_timeout and kick TX
  - have vhost_net_busy_poll() write to a kernel address of its choosing

If so, would it make sense to describe that here and add an explicit
Cc: stable tag?

> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
> index ed5f5e467af0c..8b86113117030 100644
> --- a/drivers/vhost/net.c
> +++ b/drivers/vhost/net.c
> @@ -570,6 +570,11 @@ static void vhost_net_busy_poll(struct vhost_net *net,
>  	if (!mutex_trylock(&vq->mutex))
>  		return;
>  
> +	if (!vhost_vq_get_backend(vq)) {

[Severity: High]
Is the backend check in vhost_net_busy_poll() enough to guarantee that the
paired ring addresses are valid? There seem to be two states where the backend
is set but the ring is unset or was never validated.

The first is when VIRTIO_F_ACCESS_PLATFORM is toggled with backends attached.
vhost_net_set_features() calls vhost_init_device_iotlb() or
vhost_clear_device_iotlb() without requiring the backends to be detached, and
the ring addresses are cleared while private_data is left alone:

drivers/vhost/vhost.c:vhost_vq_invalidate_access() {
	vq->desc = NULL;
	vq->avail = NULL;
	vq->used = NULL;
	...
}

If userspace then issues VHOST_SET_VRING_ADDR for TX only and kicks TX, can
this happen?

handle_tx()
  vq_meta_prefetch(tvq)            <- passes, TX was reprogrammed
  vhost_net_tx_get_vq_desc()       <- TX ring is empty
    vhost_net_busy_poll()
      vhost_vq_get_backend(rvq)    <- non-NULL, new check passes
      vhost_disable_notify(rvq)    <- rvq->used is NULL
      vhost_enable_notify(rvq)     <- rvq->used is NULL

With VIRTIO_RING_F_EVENT_IDX the write goes to &used->ring[num], an offset
from the NULL base that may be mapped for a large ring. In IOTLB mode, address
0 can also be a valid GIOVA.

The second is IOTLB mode in general, where attaching a backend does not
validate the ring addresses:

drivers/vhost/vhost.c:vq_access_ok() {
	/* If an IOTLB device is present, the vring addresses are
	 * GIOVAs. Access validation occurs at prefetch time. */
	if (vq->iotlb)
		return true;
	...
}

If the RX used ring is remapped read-only, vq_meta_prefetch() would reject it
because it asks for VHOST_MAP_WO. Busy polling from TX does not call
vq_meta_prefetch() for the RX virtqueue, and the fallback in
__vhost_get_user_slow() always translates with VHOST_ACCESS_RO.

Could that let vhost write through a read-only IOTLB mapping?

handle_tx() and handle_rx() check both the backend and vq_meta_prefetch()
before touching their own ring. Should the paired ring get the same treatment
here?

	if (!vhost_vq_get_backend(vq) || !vq_meta_prefetch(vq)) {
		mutex_unlock(&vq->mutex);
		return;
	}

> +		mutex_unlock(&vq->mutex);
> +		return;
> +	}

[Severity: Medium]
Does this early return in vhost_net_busy_poll() also stop polling of the
caller's own active queue?

With a backend and busyloop_timeout on TX only, vhost_net_tx_get_vq_desc()
finds the ring empty and calls vhost_net_busy_poll(). Before this patch the
loop still polled the TX ring, because sock_has_rx_data() handles a missing RX
backend:

	if (unlikely(!sock))
		return 0;

Now the function returns before the loop, so tvq->busyloop_timeout has no
effect and that branch looks unreachable.

The RX-only case looks similar. rvq->busyloop_timeout is ignored and the RX
socket is no longer polled, which doesn't match this comment in
vhost_net_rx_peek_head_len():

	/* Both tx vq and rx socket were polled here */
	vhost_net_busy_poll(net, rvq, tvq, busyloop_intr, true);

VHOST_SET_VRING_BUSYLOOP_TIMEOUT is a per-vring setting, with no documented
dependency on the other vring having a backend.

Would it work to skip only the accesses to the paired virtqueue (the
notification changes, its avail check and the trailing
vhost_net_busy_poll_try_queue() or vhost_enable_notify() call) and keep polling
the caller's own queue?

If losing that polling is intended, could the commit message mention it?

> +
>  	vhost_disable_notify(&net->dev, vq);
>  	sock = vhost_vq_get_backend(rvq);
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228140258.290752-1-omermetekaya0%40gmail.com

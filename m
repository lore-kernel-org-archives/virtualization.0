Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099124;
	b=j1SL0KffZW4cEJHSvrElj6QgMMPtQYY7BekqP0NIHKu1ALO7mkH0kPWae/oClU78+ZkX
	 RCo+nRbVnpxDAcxKIrbP5u+CzfkU1R/3BV9tFqMcLdckBP/dFi/V7fMbj5xNrZctbxdkG
	 PnsSkULQdfCBNG7S4wKETSV1dDR73kYgkOFNhsiTxwqoB42uDbfFdPvm+FXyu1KPdKdY0
	 /itvnFjSxXLp1VVcP39DoNRTA+qZymuwfZ9aL7C64MLc7vHxgXrTkJN7SHefHGansXN2/
	 xndWD0hMQLGzXQp1Hdvh4mGaTpneM2ZFcp5q6rcuSqVecF/AvNZ9McsuekShayMbDBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099124;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cHuvSLMx7vgsEK/7+ZBVBLnlCvP856IDh0eMtQEt3lk=;
	b=N9Jzkf4mR8nkBm6lqlhnttR6LuY1KBPJh73VHqOPs0waYdFTDXjF3cpo76Z03MwR8gTy
	 6rPX27AEKorX1rVz0qgjbGHi/TscfErYrllHNCm1VBZw+yIupzltk22ouwiJCgvFQAphT
	 HIFA7A58TZY+ouii1MsvfdF5ry5NIbIXaxiLo3X8LwRgCdB1IYBuTZRa0mFVly+aiXFZZ
	 keXuIDnosUgUMR9SL5YJfzHA7O9F7iYFj2VYPbGlJZ/j5+gqcaErCCHEy9P0dPBIGJRkC
	 PHyB/gvRXkF9C9unYR9GxPLj5RwREfSvFqu7rvzP+xmI5c32GgSde6AhZElkjn1N8qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9Wy2vli;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E16606A32D;
	Sat, 12 Dec 2026 18:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9Wy2vli
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AF811F00936;
	Sat, 12 Dec 2026 18:12:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797099123;
	bh=cHuvSLMx7vgsEK/7+ZBVBLnlCvP856IDh0eMtQEt3lk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=B9Wy2vliNYIz6irzvO/9dGn+qEk1lGFwYSESNUc0HYFLoK8L3yeq2gCwrzoURtkAh
	 CO8m3BBKwJTZC8ZuwmAKGRalPfJgOpaaXy+KvY4Cpcgjt03xBYTHQ8jXNCitg36niR
	 t5AWJqU8L18/6KUkzyv97CkWefEM6lB42msuM+MeRDQG/SbPWYRaVUyCjF8IzNxC74
	 sDbbS/OV2YGXXegpDz/86m9HksYgxC6I4O9gbfTcFLO6tMmy6FkfpiSPomlTkrLkS1
	 YuwepZxpcHOpoy8/Q3XSQ3gqbiVmIxtxnO0i30cum+6C4Xdu51RvJJQl3yGvvq4z8f
	 kq9UDmPv8M+zg==
Subject: Re: [PATCH net] virtio_net: fix teardown and queue access after a
 failed restore
From: netdev-bot+sashiko@kernel.org
To: fan.jiaming@hotmail.com
Cc: mst@redhat.com, jasowangio@gmail.com, xuanzhuo@linux.alibaba.com,
 eperezma@redhat.com, yanhaishuang@cmss.chinamobile.com,
 netdev@vger.kernel.org, virtualization@lists.linux.dev, kuba@kernel.org
Date: Sat, 12 Dec 2026 18:12:02 +0000
Message-ID: <179709912283.3148.2725419786526743833@kernel.org>
In-Reply-To: <OS3PR01MB102512C2F298436B17F7BBEEDE7532@OS3PR01MB10251.jpnprd01.prod.outlook.com>
References: <OS3PR01MB102512C2F298436B17F7BBEEDE7532@OS3PR01MB10251.jpnprd01.prod.outlook.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] virtio_net: virtnet_close() skips cleanup before
  netif_device_attach()
- [Medium] virtio_net: TX queues stay stopped after failed restore, down,
  restore, up

--

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -3855,6 +3861,9 @@ static int virtnet_close(struct net_device *dev)
>  	struct virtnet_info *vi = netdev_priv(dev);
>  	int i;
>  
> +	if (!netif_device_present(dev))
> +		return 0;
> +
>  	/* Prevent the config change callback from changing carrier
>  	 * after close
>  	 */

[Severity: Medium]
With this early return, can the second hibernation cycle leave the
TX queues stopped for good?

Consider this sequence:

1. Freeze with the link up. virtnet_freeze_down() calls
   netif_device_detach() while netif_running() is true, which sets
   __QUEUE_STATE_DRV_XOFF on every TX queue.
2. Restore fails.
3. The admin runs ip link set down. virtnet_close() returns early
   and __dev_close_many() clears __LINK_STATE_START, but DRV_XOFF
   stays set.
4. On the next cycle, virtnet_freeze() returns 0 here and restore
   succeeds. virtnet_restore_up() skips virtnet_open() because
   netif_running() is false.
5. netif_device_attach() sets __LINK_STATE_PRESENT, but it does not
   wake the queues since the device is not running.

On ip link set up, nothing clears DRV_XOFF:

- virtnet_open() never starts the TX queues.
- With TX NAPI off (napi_tx=0, tx-frames 0, or no affinity hint),
  virtnet_napi_tx_enable() and virtnet_poll_cleantx() return early.
- virtnet_config_changed_work() does not help either, as vi->status
  already has VIRTIO_NET_S_LINK_UP.

Transmit stalls and the watchdog keeps firing.

That is the recovery sequence this patch sets out to support. Should
virtnet_restore_up() wake the TX queues explicitly, or should the
failed restore path avoid leaving DRV_XOFF behind?

[Severity: Medium]
Can this early return leave the queues enabled when virtnet_close()
runs inside the restore window?

virtnet_restore_up() calls virtnet_open() under rtnl_lock(), drops
rtnl, and only then calls netif_device_attach(). If the device is
closed in between, __dev_close_many() clears __LINK_STATE_START and
IFF_UP and calls virtnet_close(). With this patch, virtnet_close()
returns 0 because __LINK_STATE_PRESENT is not set yet.

That skips virtio_config_driver_disable(),
cancel_work_sync(&vi->config_work), virtnet_disable_queue_pair(),
virtnet_cancel_dim() and netif_carrier_off(). The NAPIs stay enabled
and xdp_rxq_info stays registered, while the core considers the
device down.

The next ip link up then hits the missing unregister WARN in
__xdp_rxq_info_reg() and the BUG_ON() in napi_enable_locked(). If
the device is instead removed or frozen again, virtnet_close() is
skipped because IFF_UP is clear, and vi->rq/vi->sq get freed under
live NAPIs.

The window is narrow, but it does not need userspace. netns_wq is
not freezable, so cleanup_net() can move the device back to init_net
via __dev_change_net_namespace() -> netif_close() during
dpm_resume().

Before this patch, virtnet_close() would have torn down what
virtnet_open() had just set up. netif_device_present() does not
really say whether the queues are gone. Would it be better to key
this off vi->rq, or off a flag set in freeze and cleared once
restore has reallocated the queues? Then close would only be a no-op
when there is really nothing to tear down.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/OS3PR01MB102512C2F298436B17F7BBEEDE7532%40OS3PR01MB10251.jpnprd01.prod.outlook.com

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920902;
	b=amg7eP06XGI+qwUiVqK96IPv9E3bxGZCCRkNzz7yD9Torj+1egzvhXORAC/aDQWrf/gH
	 HZeC22vZb5nauhFwCloKuo48Ir+8P25ONXfMvE5qk4xmsAbXhygo8Z8urajnk1j23dIFp
	 T2nIsG4xefUTF+IzDgSNjRkkcdnwr9F47FjTxO7AcPhrek1MGCRcR88Iok7n5H4VKzMHx
	 Snn3VkY3uKz8qsYdyRkAAc4qdLF4Be2QmgYN6Jdvzwg1kJloDMP/oSSgre9t6PucaU4Ul
	 H+SViX6WODGC/ulVLYpEk4BzGs9fw7CsabprF3K87kZfxYJf9w37Ru3VtzZTuncVznQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920902;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EG23LVEK+ezgilOKfMY7CYMG6RVRITxyJcfUKQNxqwo=;
	b=T3JLBQPeGjEVc3SfUUasNRa0NytxR0p/iAPNpOntRlH3v/hE0uETwLcHDXzCyDmzYux7
	 C93H2hkSexMeERQLgW5TJxcpnI/Q29A8tbu7DN9zH68xUKMTESBMTqbhjHjJRA0lvlFjs
	 vWAnQ5pfw14yCkoAgg3mUyHGhSpOlvvBAf/JnHEoAiSbbvc2EZ2ts5k99DQbrF10WrZ9o
	 63FsoRGCuzfJS4AcuYzaEBlXmfYDS+Xe5v88tyijrPPQAuPFa3dSLIlbljsdiDneik/9A
	 ojdGFrvtF1+wKJ6qJCSg1lQ0agGFDH3oqLIAbD3Imes7NkgHcqjwGJhqNHFOF5DhaJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KlGUdcDP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D88606A684
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 16:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KlGUdcDP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FE9C1F00936;
	Thu, 10 Dec 2026 16:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920902;
	bh=EG23LVEK+ezgilOKfMY7CYMG6RVRITxyJcfUKQNxqwo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KlGUdcDPneM35Cu/GGOKpBBT6Vi2U5Lf3LKJWldj4rmmxjl5va/F8vKYmCDmw7WRx
	 ykiMeowxLY28HJE9TMX658fSZzLBIrWIVS8T3NJ+1dS4XYyCP5avjYCcuIE/UakNUr
	 aUiYe5DAlHkPpS8ZyvHJtmiQ5Is8IEuUwYVk1xoCuf3NKOtnQX0t4GcxkeuywIPDLD
	 NjF1xevUQj5lVBob9RjetUk40op/FJnaaNclwsRG8ExKsW8PtIFFc9ZRyRu8l3N8YM
	 404evBTQ9B/5CwBaE536VF4UFib6YtZWpVnUOIqqkCnIBzaPyi8pcRYib9FUKM49PB
	 N0WE6T1/KHgAA==
Message-ID: <sashiko-outbox-261634@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 3/4] virtio_net: request ops lock
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RXVnZW5pbyBQw6lyZXo=?= <eperezma@redhat.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>
In-Reply-To: <20261209164104.205631-4-eperezma@redhat.com>
References: <20261209164104.205631-1-eperezma@redhat.com>
 <20261209164104.205631-4-eperezma@redhat.com>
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
Date: Thu, 10 Dec 2026 16:41:41 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] virtio_net: probe race before virtio_device_ready() deadlocks
  netdev_lock
- [High] virtio_net: missing ETHTOOL_OP_NEEDS_RTNL_GLINK for
  ethtool_op_get_link()
- [Low] virtio_net: commit message misstates locking for vi->speed and
  vi->duplex
--

commit 1c1b7c194d8e472909cb781db8d44b54d35dccdf
Author: Eugenio P=C3=A9rez <eperezma@redhat.com>

virtio_net: request ops lock

This patch opts virtio_net into the netdev instance lock so that most
ethtool operations and queue stats queries can run without rtnl_lock.

> These stop holding rtnl_lock, as every writer of the state they use
> now holds the instance lock, and the control virtqueue is serialized
> by cvq_lock:
[ ... ]
> - Link settings (ETHTOOL_OP_NEEDS_RTNL_LINKSETTINGS): they only store
>   and read vi->speed and vi->duplex.

[Severity: Low]
Is the commit message accurate about the locking for vi->speed and
vi->duplex?

virtnet_config_changed_work() calls virtnet_update_settings(), which
writes both fields without holding netdev_lock(vi->dev) (just as it did
not hold rtnl_lock() before this patch).

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index d84b23381c409..a265a2d5043ab 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

[ ... ]

> @@ -5676,6 +5676,7 @@ static u32 virtnet_get_rx_ring_count(struct net_dev=
ice *dev)
>  static const struct ethtool_ops virtnet_ethtool_ops =3D {
>  	.supported_coalesce_params =3D ETHTOOL_COALESCE_MAX_FRAMES |
>  		ETHTOOL_COALESCE_USECS | ETHTOOL_COALESCE_USE_ADAPTIVE_RX,
> +	.op_needs_rtnl =3D ETHTOOL_OP_NEEDS_RTNL_SCHANNELS,
>  	.get_drvinfo =3D virtnet_get_drvinfo,
>  	.get_link =3D ethtool_op_get_link,

[Severity: High]
Does op_needs_rtnl also need ETHTOOL_OP_NEEDS_RTNL_GLINK?

ethtool_op_get_link() does not only read the carrier; it calls
__linkwatch_sync_dev(dev).  When a linkwatch event is pending on an up
interface, that runs linkwatch_do_dev(), which calls dev_activate() or
dev_deactivate() and netif_state_change() ->
call_netdevice_notifiers_info(NETDEV_CHANGE, ...) without rtnl_lock(),
hitting ASSERT_RTNL() and accessing qdiscs and raw notifier chains
unsynchronized.

struct ethtool_ops in include/linux/ethtool.h documents that ops-locked
drivers using ethtool_op_get_link() must set ETHTOOL_OP_NEEDS_RTNL_GLINK.

[ ... ]

> @@ -7140,6 +7146,9 @@ static int virtnet_probe(struct virtio_device *vdev)
>  		goto free_failover;
>  	}
> =20
> +	/* The device is visible now, serialize with ops that skip rtnl */
> +	netdev_lock(dev);
> +
>  	/* Disable config change notification until ndo_open. */
>  	virtio_config_driver_disable(vi->vdev);

[Severity: High]
Can an RTNL-free ethtool or qstats callback race into the window between
register_netdevice() and netdev_lock(dev) before virtio_device_ready()
runs?

register_netdevice() publishes dev, drops dev->lock, and notifies
userspace before returning.  Because ops skipping rtnl_lock() now
serialize only on netdev_lock(dev), a racing callback (for example
udev/systemd-networkd reacting to the uevent) can acquire dev->lock and
issue a control virtqueue command before DRIVER_OK is set:

CPU0                               CPU1
virtnet_probe()
  rtnl_lock()
  register_netdevice(dev)
    list_netdevice(dev)
    netdev_uevent_add(dev)
                                   ethnl_default_set_doit()
                                     netdev_lock_ops(dev)
                                     virtnet_set_coalesce()
                                       virtnet_send_command()
                                         kick vi->cvq (no DRIVER_OK)
                                         while (!virtqueue_get_buf())
                                           <-- spins forever
  netdev_lock(dev)  <-- blocks forever (holding rtnl_lock)

A spec-compliant device does not consume virtqueue buffers before
DRIVER_OK, so CPU1 spins forever holding netdev_lock(dev) while CPU0
blocks forever holding rtnl_lock(), deadlocking both locks.

On devices negotiating VIRTIO_NET_F_DEVICE_STATS, an unprivileged
ETHTOOL_GSTATS or NETDEV_CMD_QSTATS_GET call winning the same window
also sees vi->device_stats_cap =3D=3D 0 and passes ZERO_SIZE_PTR buffers to
sg_init_one() in virtnet_get_hw_stats(), hitting
BUG_ON(!virt_addr_valid(buf)) under CONFIG_DEBUG_SG.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209164104.2056=
31-1-eperezma@redhat.com?part=3D3

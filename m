Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920903;
	b=bS2H082UUO6BPlEidn+mRJ0PnCovOdBdWsOJaBMNIlnxRQDvE7rMKbF1YlU6pV200JtE
	 AyDvynMzcPJDgN6OSi8thFSPHlQN3FPH1nSaIDlvaCIGw7089wE3g/GeFLQ5ULBbe0gUp
	 rX1LRpbPdyzRlEYDvtbFrryNwO07Pv4rYSiqETqbvy0gOAjc3ued571W3H1f9aFvGIEdc
	 rqa8qXvwrbrKHnxOnwOv3Oy8MV8NZpdxOm8qrc4orENsct/NoEBpOJ+nfbGfXlSaJ9Mp5
	 ATGDpZvzPIJ98eFe91nRXg8EszUbkEfsDWotWHsRHLR4smjIQU7ulfQ4wnS9qDg+NJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920903;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EH7y571iQrxSfMLExv4rGWuHGnpr6VWwgiltyqj00OQ=;
	b=PgXmzv6EezJeVWi0gjFgv0WMRlFwUHC3xmBbhm7RYXLGUWZyqSft7JxpP/lr8RJMfOx4
	 d49V5X6a/QqMW4TrQmcxSPk4aX5YcRBo5BJwj1boyskcoM0yffpF5NT9vt+NVvSKkXqK6
	 +RqjChJ0JDFGUQDtz+e1T6cs+FgSiXQWDAoNT2eqN/uhfsSzV3f3rqLgdXCk142Ny3YRQ
	 RM0Y6mMMphrDZwOpfCdDhEATKe6ryVKaZGq/RtwxKjJi6aO0MfY3Dk9bFurpMD6MgFEaN
	 3H9lviifGQn082OnqKEEMmsSiJjOBEyehUKYoUhU3EWweoQVl33ZMyQ+4ZnJ7jeDxSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O/Wks7Xo";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A700606A681
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 16:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/Wks7Xo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF3921F0092B;
	Thu, 10 Dec 2026 16:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920903;
	bh=EH7y571iQrxSfMLExv4rGWuHGnpr6VWwgiltyqj00OQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O/Wks7XobpvCOAsH8xMazP1mzmwgcKJkTH4NNMx9235c98XlSQKQKCuizW/Lv4Fjd
	 v4YNAvS7Y50tDfuWybKZT1gantfq9lZgOMztDVMPWq6uM7Q1LV9VP1jL0dn2fliUOc
	 k9FFgMlH1tWMPXep/5Ue5eE20lmE18eKa5qfuPVgwupzIDVrhSE5vO7Yj5mEWnMbge
	 Y8s7NyzKcGHBOPAcTjlZb4la76Td8tlCqim5lZXKmrPXK8dbKI1J1dY1DZEbQC21HJ
	 UMYjoAVVlAaclgIYMYV/cawUnGXpirBICI3O4IQv7lXQRxLyBOaA186VlQR4u0jQ/p
	 P9BwFzALB6BPw==
Message-ID: <sashiko-outbox-261635@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 4/4] vduse: allow the virtio-net control virtqueue for
 coalescing
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RXVnZW5pbyBQw6lyZXo=?= <eperezma@redhat.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>
In-Reply-To: <20261209164104.205631-5-eperezma@redhat.com>
References: <20261209164104.205631-1-eperezma@redhat.com>
 <20261209164104.205631-5-eperezma@redhat.com>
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
Date: Thu, 10 Dec 2026 16:41:42 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] vduse: allowing CVQ still deadlocks rtnl_lock and vdpa_dev_lock
- [High] vduse: coalescing CVQ wait under netdev_lock() still wedges
  rtnl_lock
- [High] vduse: allowing VIRTIO_NET_F_GUEST_HDRLEN sends CVQ under
  rtnl_lock
- [Low] vduse: CVQ allowlist includes offload-mapped indices 46 and 47
--

commit 764e2f042ae50c0d54256598ecfecc72a97fc7f6
Author: Eugenio P=C3=A9rez <eperezma@redhat.com>

vduse: allow the virtio-net control virtqueue for coalescing

This commit replaces the blanket rejection of VIRTIO_NET_F_CTRL_VQ in
features_is_valid() with an allowlist of virtio-net features so VDUSE
network devices can use the control virtqueue for notification coalescing
and guest announce.

> diff --git a/drivers/vdpa/vdpa_user/vduse_dev.c b/drivers/vdpa/vdpa_user/=
vduse_dev.c
> index f953353b50b4a..a1cc637f880b2 100644
> --- a/drivers/vdpa/vdpa_user/vduse_dev.c
> +++ b/drivers/vdpa/vdpa_user/vduse_dev.c
> @@ -2187,6 +2187,44 @@ static bool device_is_allowed(u32 device_id)
>  	return false;
>  }
> =20
> +/*
> + * Features allowed with VIRTIO_NET_F_CTRL_VQ. The control virtqueue
> + * commands of the allowed CVQ features are never sent with rtnl_lock
> + * held, so a device that does not answer them cannot block rtnl_lock.
> + */

[Severity: High]
Can an unresponsive VDUSE device still wedge rtnl_lock through
netdev_lock_ops(dev) when handling coalescing commands?

Although ethnl_default_set_doit() and __dev_ethtool() skip rtnl_lock for
coalescing updates, they still hold netdev_lock_ops(dev) across
virtnet_set_coalesce() -> virtnet_send_command_reply().  That helper spins
indefinitely without a timeout, and neither VDUSE nor virtio_vdpa ever
calls virtio_break_device().

CPU0                              CPU1
ethnl_default_set_doit()
  netdev_lock_ops(dev)
  virtnet_set_coalesce()
    virtnet_send_command_reply()  <-- spins forever
                                  do_setlink()
                                    rtnl_lock()
                                    netdev_lock_ops(dev) <-- blocks forever

Once dev->lock is pinned, any subsequent caller that takes rtnl_lock()
before netdev_lock_ops(dev) -- such as ip link set, unregister_netdev(),
or call_netdevice_register_net_notifiers() -- deadlocks global rtnl_lock
permanently.  Deleting the device with vdpa dev del also wedges
vdpa_dev_lock in virtnet_remove() -> virtnet_free_irq_moder() ->
netdev_lock(vi->dev) before remove_vq_common() can reset the device.

> +#define VDUSE_NET_CVQ_ALLOWED_FEATURES					\
> +	(GENMASK_ULL(VIRTIO_TRANSPORT_F_END - 1, VIRTIO_TRANSPORT_F_START) | \
> +	 BIT_ULL(VIRTIO_F_NOTIFY_ON_EMPTY)				|	\

[ ... ]

> +	 BIT_ULL(VIRTIO_NET_F_GUEST_UDP_TUNNEL_GSO_MAPPED)		|	\
> +	 BIT_ULL(VIRTIO_NET_F_GUEST_UDP_TUNNEL_GSO_CSUM_MAPPED)	|	\

[Severity: Low]
Should VIRTIO_NET_F_GUEST_UDP_TUNNEL_GSO_MAPPED and
VIRTIO_NET_F_GUEST_UDP_TUNNEL_GSO_CSUM_MAPPED be in this device feature
allowlist?

In include/uapi/linux/virtio_net.h, 46 and 47 are remapped indices for the
VIRTIO_NET_CTRL_GUEST_OFFLOADS_SET command payload (representing feature
bits 65 and 66), not virtio device feature bits.  Putting them here permits
currently unassigned feature bits 46 and 47 in config->features, which
breaks the guarantee that unknown future features are rejected.

Similarly, GENMASK_ULL(VIRTIO_TRANSPORT_F_END - 1,
VIRTIO_TRANSPORT_F_START) opens unassigned transport bits and currently
unsupported features such as VIRTIO_F_RING_RESET and VIRTIO_F_ADMIN_VQ;
listing only the supported transport bits explicitly avoids silently
permitting them later.

[ ... ]

> +	 BIT_ULL(VIRTIO_NET_F_GUEST_HDRLEN)				|	\

[Severity: High]
Does allowing VIRTIO_NET_F_GUEST_HDRLEN here let virtio-net send a control
virtqueue command directly under rtnl_lock?

virtnet_probe() records VIRTIO_NET_F_GUEST_HDRLEN in vi->guest_offloads
even when VIRTIO_NET_F_CTRL_GUEST_OFFLOADS is not negotiated, and the
!VIRTIO_NET_F_CTRL_GUEST_OFFLOADS guard in virtnet_xdp_set() omits
VIRTIO_NET_F_GUEST_HDRLEN.

When an XDP program is attached or detached under rtnl_lock via
dev_change_xdp_fd(), virtnet_xdp_set() calls
virtnet_clear_guest_offloads() -> virtnet_send_command() directly with
rtnl_lock held.  If the VDUSE backend does not reply to that unexpected
command, virtnet_send_command_reply() spins forever and deadlocks
rtnl_lock.

[ ... ]

> @@ -2197,7 +2235,8 @@ static bool features_is_valid(struct vduse_dev_conf=
ig *config)
>  			(config->features & BIT_ULL(VIRTIO_BLK_F_CONFIG_WCE)))
>  		return false;
>  	else if ((config->device_id =3D=3D VIRTIO_ID_NET) &&
> -			(config->features & BIT_ULL(VIRTIO_NET_F_CTRL_VQ)))
> +			(config->features & BIT_ULL(VIRTIO_NET_F_CTRL_VQ)) &&
> +			(config->features & ~VDUSE_NET_CVQ_ALLOWED_FEATURES))
>  		return false;

[Severity: High]
Does lifting the VIRTIO_NET_F_CTRL_VQ restriction here still allow an
unresponsive VDUSE backend to deadlock rtnl_lock and vdpa_dev_lock via
workqueue-driven control commands?

A VDUSE backend can set VIRTIO_NET_S_ANNOUNCE and inject a config
interrupt on its own (even with only VIRTIO_NET_F_STATUS and
VIRTIO_NET_F_CTRL_VQ, since virtnet_config_changed_work() does not check
VIRTIO_NET_F_GUEST_ANNOUNCE), stalling vi->config_work forever in
virtnet_send_command_reply().

kworker                           CPU1
virtnet_config_changed_work()
  virtnet_ack_link_announce()
    virtnet_send_command_reply()  <-- spins forever
                                  __dev_close_many() (holds rtnl_lock)
                                    virtnet_close()
                                      cancel_work_sync(&vi->config_work)
                                        <-- blocks forever

Any subsequent interface down or netns teardown then blocks permanently
while holding rtnl_lock, and vdpa dev del blocks permanently while holding
vdpa_dev_lock in virtnet_remove() -> flush_work(&vi->config_work) before
remove_vq_common() can reset the device.

The same deadlock happens with VIRTIO_NET_F_VQ_NOTF_COAL when
virtnet_rx_dim_work() stalls in virtnet_send_rx_ctrl_coal_vq_cmd() and
virtnet_close() calls virtnet_cancel_dim() -> cancel_work_sync(&dim->work)
under rtnl_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209164104.2056=
31-1-eperezma@redhat.com?part=3D4

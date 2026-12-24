Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105119;
	b=g5FSe6F6hqfUsLSPc4OZRLtYc1YTmdeQI3KWQdT3zkLGCCLQwPqUH8pPpgNcxKFjZrkr
	 2p98YTGtyguegbb77sXdei1UVgtsnYcYnlwgfUnhfhSo0S2VzuJiD/8e/XgxaFPubY6rf
	 5aeRvv4aUoVagkFICxbG6tfawIZULbv1WocgayQqoheWCtqtqjTE+mO4nj0Si7ag1Qk/n
	 Pf5ZYuxng2I4G8ffBMlth/+bUYRImqG6yEt8fd+lHJ9Qrw6ri0icsb1DqF6vf3MtIYcNa
	 hQFGSinGtpXGv2jdHZ8+701E1AODZR82l6P4U9S43a5J2yGW3wZ6IvILbu4tE0C/CBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105119;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Kw7u8ziK0zYz44tT8YLmdth0E/Ve0cxvfwjpXetVtTU=;
	b=xyZDTGCjWrCVgjoNrI6OnZh3VqsLl+nKM9JwtHgfqfDLmYRTSA+RpYhU7xg6THNdb+B4
	 Q74XJTNNw/hcoPHF0eADTAbeT5j1AKZbNix1beMI4SJTHEhm2QiLC41vefVwy/F5FHhfx
	 2/bIvg1CayQ1zEwZRk+f8BCQikvQ6rlG7m9zUzq+Sr2jCKoXiDDrnqUH1UKiLMpB+kldY
	 Kao+6sIGie3Qf4zZ74dJSHOETPp64GxFP1GIWVb1uQJnrJCDWQS19XWxW3lff8uXrpm/C
	 cpbZ5QvZosYXGLigoOlJVFKNqsrryL5shFTk+ar30O2ggon/aMb/NkoOJTG+ZZyS+yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVJsQ4Zo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E84606A31A;
	Thu, 24 Dec 2026 09:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVJsQ4Zo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CAD51F000D9;
	Thu, 24 Dec 2026 09:38:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798105118;
	bh=Kw7u8ziK0zYz44tT8YLmdth0E/Ve0cxvfwjpXetVtTU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dVJsQ4ZoISbA5zurwZRMfeO0l5oKwY2RnfySgYJUpnCqlqpehZwWDrGdLdBfzAcgG
	 5AxN17C/1oCMQRFfb+1au0le2SiApPv5nXwPcvAmgdvuN1xj3JJQ6PAxtWguulAWPb
	 3tJ5RZmwdil2zoVcB/u2PML7kI+Jx7bjoSIjAD4vfjLSKRX3OGtxA/4O+4GOdS8Dnm
	 OUviEvYJDHYGT4JtpyYIbty3w0kJ0DJUb+Fg4CzGoKetaG68/XSL+xyY+8kPcbU81V
	 VyBnpVB9BiltbUJlJPXd4YpVgLzL87Vvhlb5PqSJeEOczErbIJcvENFZfnORKG8V1f
	 xP/m5VwPNSZ2Q==
Message-ID: <sashiko-outbox-287141@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v5 2/3] virtio_net: restore the VLAN filter table on
 resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, bpf@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261223093744.5708-3-yanhaishuang@cmss.chinamobile.com>
References: <20261223093744.5708-1-yanhaishuang@cmss.chinamobile.com>
 <20261223093744.5708-3-yanhaishuang@cmss.chinamobile.com>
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
Date: Thu, 24 Dec 2026 09:38:37 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] virtio_net: holding rtnl_lock() across CVQ loop in
  virtnet_restore_up()
- [Low] virtio_net: split __free(kfree) init for _vid in
  virtnet_restore_vlans()
- [Low] virtio_net: unratelimited netdev_warn() in
  virtnet_restore_vlans() loop
--

commit 0bf27381474fac67613a394200a5bb01d502abcf
Author: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>

virtio_net: restore the VLAN filter table on resume

This commit tracks active VLAN IDs in a per-device bitmap and replays
VIRTIO_NET_CTRL_VLAN_ADD commands for them in virtnet_restore_up().

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index cb336f9cc5b39..3885eb95dc661 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

[ ... ]

> @@ -5807,6 +5813,33 @@ static void virtnet_freeze_down(struct virtio_devi=
ce *vdev)
> =20
>  static int init_vqs(struct virtnet_info *vi);
> =20
> +static void virtnet_restore_vlans(struct virtnet_info *vi)
> +{
> +	__virtio16 *_vid __free(kfree) =3D NULL;
> +	struct scatterlist sg;
> +	unsigned int vid;
> +
> +	if (!vi->active_vlans || bitmap_empty(vi->active_vlans, VLAN_N_VID))
> +		return;
> +
> +	_vid =3D kzalloc_obj(*_vid);

[Severity: Low]
Can _vid be defined and initialized in a single statement after the early
return instead of declaring it NULL at the top of virtnet_restore_vlans()?
The cleanup.h convention is to pair __free() declarations directly with
their allocation when the scope allows it.

> +	if (!_vid) {
> +		netdev_warn(vi->dev, "Failed to restore the VLAN filter table\n");
> +		return;
> +	}
> +	sg_init_one(&sg, _vid, sizeof(*_vid));
> +
> +	for_each_set_bit(vid, vi->active_vlans, VLAN_N_VID) {
> +		*_vid =3D cpu_to_virtio16(vi->vdev, vid);
> +		if (virtnet_send_command(vi, VIRTIO_NET_CTRL_VLAN,
> +					 VIRTIO_NET_CTRL_VLAN_ADD, &sg))
> +			continue;
> +		netdev_warn(vi->dev, "Failed to restore VLAN ID %u\n", vid);
> +		if (virtqueue_is_broken(vi->cvq))
> +			break;
> +	}
> +}

[Severity: Low]
Could this netdev_warn() flood the kernel log during resume if the device
rejects VIRTIO_NET_CTRL_VLAN_ADD without breaking vi->cvq?

virtnet_send_command_reply() returns false on VIRTIO_NET_ERR without
marking the control queue broken, so the loop continues through all
remaining entries in vi->active_vlans and can emit up to VLAN_N_VID
warnings, stalling resume on slow serial consoles.

Ratelimiting the warning or logging a single summary count after the loop
would avoid that.

> @@ -5825,6 +5858,7 @@ static int virtnet_restore_up(struct virtio_device =
*vdev)
>  	rtnl_lock();
> =20
>  	virtnet_send_mac_address(vi, vi->dev->dev_addr);
> +	virtnet_restore_vlans(vi);
> =20
>  	if (netif_running(vi->dev))
>  		err =3D virtnet_open(vi->dev);

[Severity: Medium]
Does virtnet_restore_vlans() need to run under rtnl_lock()?

Each iteration sends a synchronous control-virtqueue command that
busy-polls in virtnet_send_command_reply().  Holding the global rtnl_lock()
across up to VLAN_N_VID commands serializes async PCI resume across
multiple NICs and blocks RTNL users such as virtnet_rx_mode_work().

The device is detached until netif_device_attach(), so
vlan_add_rx_filter_info() and vlan_kill_rx_filter_info() return -ENODEV
and cannot modify vi->active_vlans concurrently, while vi->cvq is already
serialized by vi->cvq_lock.

Calling virtnet_restore_vlans() after virtio_device_ready() and before
rtnl_lock() would preserve ordering before virtnet_open() without holding
RTNL across the loop.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223093744.5708=
-1-yanhaishuang@cmss.chinamobile.com?part=3D2

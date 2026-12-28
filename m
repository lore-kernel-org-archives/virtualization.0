Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798424958;
	b=R7/7LfLC04OmSUQzUsxxXaVHUkRJ5pQUdEhcJl782fmasyzrPCxs4RgPz9NWzJvjdUvy
	 0HD208eC4z7bG+ThEx37Fj5Hj8BYhj41SWy8FButc//CIjh2co742uUUsop5g8T5FvOG5
	 T+BxSebpGo2QCJnPlfwPvc0P1sBiA8f3NBf1SQI8Q3LsbkD85XwkTrtTlsZiLNswgYB1s
	 jk3XRmLHRT/muAPepzPNraTExc4VZHTz1f2SonmjCNFLmvEqwp0K2oif7ok73uFtrVp0W
	 xhLcKXefJVL5JCV3YfIqFtFOI027apjHkBTG25ztNgdDS9fcoYQ1E65kJSdkoxyrvEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798424958;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=swKxgDLJAdPTX31/5nJhATzqpujQWwTu2asFvyv12vo=;
	b=BNHLcblZEZv6wvryjMIj+9rpZ3MqSrGGxZAF0U0LsR+frAMdzVEozALMpBr3ZLGWDwtg
	 chAzoyXCf6vHcS9BNRpV0uIOasSY7WX4OMc/WGvtUKCdtYtQxUTT3RlWhmWuxDdbt5NpH
	 4MyzVd9Y2qtn5pdVavVjlWGfdPnfxBEUaD4Hjwsr8WsuIcr6hZfTbhGmlAVpBhIYasWK7
	 TXnvy/69Os29L8zUZ/iabxQL31Oh00MvgABmynxuLIrWJdlvVag8XSJxaH3aH2Lcpf06T
	 3XlWM8v5Kprh8gtirJ6ILrnzPUsKaFIoEaJEytj/03qsBqeGV5Z6fdhlkLThJz8sJCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJBAq6jm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 952EA606A31F;
	Mon, 28 Dec 2026 02:29:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJBAq6jm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA0F71F000D9;
	Mon, 28 Dec 2026 02:29:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798424958;
	bh=swKxgDLJAdPTX31/5nJhATzqpujQWwTu2asFvyv12vo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KJBAq6jmucVZoCBAgsC2cdjgU/er2FAnIlHYMUGhnmTvIVL0htAOID9uyy+o6atAU
	 Pt5eV/XmztpCtru9GHuQovqZ3qEOZb1cDJOrvBD+8xCo+qCkyUE3/3HZssRLpJUn1z
	 sLU9Ca6FqmCyFlnAbLyO3e9pCfucRgxvL+LsDdobWoQ5+h3Le8BYOPkT0kUvBXEMbs
	 zaqX7t/AltORL2ZRbgxuzpAJV+Ct59MY5ZLj8mS63DEdy1Lh7WQoWJ8kmc3avpiTok
	 KMboLXI2Km7qHjLHWLnX7v8yZnPqhcBk7VzUCP2ZIaMeQ2KtEWZLeH7shHo7CSXzCk
	 nj556xEAid8CA==
Message-ID: <sashiko-outbox-289930@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v6 2/3] virtio_net: restore the VLAN filter table on
 resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, bpf@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261227022852.12286-3-yanhaishuang@cmss.chinamobile.com>
References: <20261227022852.12286-1-yanhaishuang@cmss.chinamobile.com>
 <20261227022852.12286-3-yanhaishuang@cmss.chinamobile.com>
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
Date: Mon, 28 Dec 2026 02:29:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] virtio_net: virtnet_restore_vlans() under-reports or skips
  broken-cvq warning
--

commit 71230b082f8d92f9f7ca36ae3f56b557290e855d
Author: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>

virtio_net: restore the VLAN filter table on resume

This commit records active VLAN IDs in a per-device bitmap when they are
added or removed and replays them to the device via the control virtqueue
during resume.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 1fab45cd8c5d1..091e26caaee88 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

[ ... ]

> @@ -5824,6 +5830,36 @@ static void virtnet_freeze_down(struct virtio_devi=
ce *vdev)
> =20
>  static int init_vqs(struct virtnet_info *vi);
> =20
> +static void virtnet_restore_vlans(struct virtnet_info *vi)
> +{
> +	unsigned int vid, failed =3D 0;
> +	struct scatterlist sg;
> +	__virtio16 *_vid;
> +
> +	if (!vi->active_vlans || bitmap_empty(vi->active_vlans, VLAN_N_VID))
> +		return;
> +
> +	_vid =3D kzalloc_obj(*_vid);
> +	if (!_vid) {
> +		netdev_warn(vi->dev, "Failed to restore the VLAN filter table\n");
> +		return;
> +	}
> +	sg_init_one(&sg, _vid, sizeof(*_vid));
> +
> +	for_each_set_bit(vid, vi->active_vlans, VLAN_N_VID) {
> +		*_vid =3D cpu_to_virtio16(vi->vdev, vid);
> +		if (!virtnet_send_command(vi, VIRTIO_NET_CTRL_VLAN,
> +					  VIRTIO_NET_CTRL_VLAN_ADD, &sg))
> +			failed++;
> +		if (virtqueue_is_broken(vi->cvq))
> +			break;
> +	}
> +	kfree(_vid);
> +
> +	if (failed)
> +		netdev_warn(vi->dev, "Failed to restore %u VLAN IDs\n", failed);
> +}

[Severity: Low]
Can breaking out on virtqueue_is_broken(vi->cvq) under-report or suppress
the failure warning in virtnet_restore_vlans()?

When multiple VLAN IDs are active and vi->cvq breaks on an early command,
the loop exits immediately without counting the remaining skipped IDs in
failed, so the warning reports too few failures and does not mention that
restoration aborted early.

If a command completes with VIRTIO_NET_OK and vi->cvq becomes broken right
before virtqueue_is_broken(vi->cvq) is checked, the loop breaks with failed
still zero and leaves the rest of the table unrestored with no warning.

Logging a warning when breaking on a broken control virtqueue would make
either case visible.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227022852.1228=
6-1-yanhaishuang@cmss.chinamobile.com?part=3D2

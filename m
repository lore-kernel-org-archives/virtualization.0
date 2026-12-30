Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798600342;
	b=BtJdYeZ+MKApJrPf1SYTvtWW0oax+FbGb5zSI39KPHRZgQLDPdXCrlAHi0w5f8SN32Nm
	 R7Ll974xFeK7rQzN13OOXVowWVmDNBk6Uh8NcKPAvImefefYdn3Dz+fOiiXIzykH8jNH+
	 7NZW3dw+BVvxmkBtKQEiaSArL6VHMsJpzKTvXnXBcMMQZyLsvxWpM1JRX8g35ZNfUeWaH
	 pDG92T5cegmkON2ynIV6R3a+SPCegV/1hJHoZjoBBwi/Ia+Dp5/tEqXnFwqIZyBtThzZg
	 90efOjKTcHQ829CsN/ICitaThDAsh6gz+Oqm8gZ2Bw4WOfkvjfSNQ3T+EdCIy88UWSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798600342;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qLZ/J43l4/kigTTm6KLL/7/8qshDsNb/uqHgLjOUC0Y=;
	b=kSBZf/EaKRI+RnO0mG82FAsA3zL4IrGM2bPY+lvI0fBZHAbaLX93WlxpNS5IOadwtww3
	 afPeyi6wmC6O7OjJ7rrkpvESRDJtSCm4QYfYdISaGvrs7Z+mKjt6HOsZRtBBe9KPGQm+o
	 ue7030sqLWtdu8f6E1RcJLCbbaC43NtjEsqRBgbiKmFXdMTAlPyyYo5uKoxRQsiFl13xm
	 EaumK3tO1EIsuFYLDkdQbsWFefgW5Oa5zwbyxlC3xd5OICvFhd9SPqLLa39sGukIb89uu
	 0CXUZY3EGO8QqtBKpc7Yh+JovZswcuRw9sQG+rMXwiuzpJpRVEeofUjBgMywHtpboZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+426xaX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69285606A31F
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 03:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+426xaX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2E811F000D9;
	Wed, 30 Dec 2026 03:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798600342;
	bh=qLZ/J43l4/kigTTm6KLL/7/8qshDsNb/uqHgLjOUC0Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a+426xaXywQMB4zk4yj1NtTkzhqj9d1bGtwSb8wy+eDudrMi7/w+iXdaG6QkeyXqa
	 3K2AWaWA3PtVUSXzRoHvvwpt5Bzbi9R+aJ0L+T1WtJJ6xx+ZZm5gocmEB91OVkOG+4
	 Oob8Ig2F1ydkHobkjBjK98QI0O4I2TfMmuKWhFXzrZ1qfnhE3aCWVZz615GDmDw6qA
	 h3LiyExZUWPqtECufJj2vrgdBOMHbxovP2r/etla6MLNkwZlVsfuB8fYHwpVZ56iWy
	 pBJQb4gHhxfVl0hQn7Uv2uAICUl4i2bnaiokRKFE01ysPcFDxetKQP1exkWsEC9HxN
	 TJj9eiDEUYGtQ==
Message-ID: <sashiko-outbox-292273@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v7 2/2] virtio_net: restore the VLAN filter table on
 resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261229031147.4958-3-yanhaishuang@cmss.chinamobile.com>
References: <20261229031147.4958-1-yanhaishuang@cmss.chinamobile.com>
 <20261229031147.4958-3-yanhaishuang@cmss.chinamobile.com>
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
Date: Wed, 30 Dec 2026 03:12:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] virtio_net: unlocked active_vlans read in
  virtnet_restore_vlans()
--

commit 9938c270d72c58a5ac48732b8ed7b2c78576a6ee
Author: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>

virtio_net: restore the VLAN filter table on resume

This commit tracks active VLAN IDs in a bitmap as they are added or removed
through ndo_vlan_rx_{add,kill}_vid(), and re-adds them to the device during
virtnet_restore_up().

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 1fab45cd8c5d1..f7e1d926446b6 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

[ ... ]

> @@ -5839,6 +5878,9 @@ static int virtnet_restore_up(struct virtio_device =
*vdev)
> =20
>  	virtio_device_ready(vdev);
> =20
> +	/* The device is detached, so active_vlans can't change */
> +	virtnet_restore_vlans(vi);
> +
>  	rtnl_lock();
> =20
>  	virtnet_send_mac_address(vi, vi->dev->dev_addr);

[Severity: Medium]
Can virtnet_restore_vlans() race with an in-flight VLAN callback updating
vi->active_vlans?

virtnet_freeze_down() calls netif_device_detach() outside rtnl_lock(), so it
does not drain a caller that already passed netif_device_present() in
vlan_{add,kill}_rx_filter_info().  Non-freezable workqueues such as netns_wq
can still run cleanup_net() under rtnl_lock() across suspend and resume:

CPU0 (suspend/resume)             CPU1 (netns_wq)
                                  cleanup_net()
                                    rtnl_lock()
                                    vlan_kill_rx_filter_info()
                                      netif_device_present(dev) =3D=3D true
virtnet_freeze_down()
  netif_device_detach(vi->dev)
...
virtnet_restore_up()
  virtnet_restore_vlans(vi)
    for_each_set_bit(...)         virtnet_vlan_rx_kill_vid()
                                    clear_bit(vid, vi->active_vlans)
                                      <-- data race on active_vlans
  rtnl_lock()

This causes a data race between the non-atomic bitmap reads in
virtnet_restore_vlans() and set_bit()/clear_bit() in the VLAN callbacks,
which can miss an added VLAN ID or replay a deleted one.

Calling virtnet_restore_vlans() under rtnl_lock() alongside
virtnet_send_mac_address(), and serializing netif_device_detach() with
rtnl_lock() in virtnet_freeze_down(), avoids the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229031147.4958=
-1-yanhaishuang@cmss.chinamobile.com?part=3D2

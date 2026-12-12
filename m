Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051624;
	b=W9dMf0MKbyjyLZss0+4mUdWMrMG3RQIKTAT+dMaTZkC9JGa7fTeVqNmtmaFYmtyFrBPe
	 ENoGSazziq/aWoYxzgjNIkRg/TLDbwg2W1/br555PuxvZiwtuKoi2IoHqIrsyCR918Aqb
	 TsK196Trh/AOpMHgpQVWOr2aXaI1Ww6uDkfXaNl2NSqP7sEZ3KOjFoGcCyW6er/ZqCxoH
	 ilYlD280XJlmBKXS7L/rHNTnDqaYWrmadQg3m+SfoDPOj7KWokYFovfKJBCESWl+vns0R
	 O0+HiQvUDLRD8F9k9s1fYlQUsDWMNkeLPoZZDw5HmanKJZKR5m1OaGMhkxKNgIwd0sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051624;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gWSg6yDNRUnH2kfo0OZsCzH+Lybm+a3Cz+GnIyo0fyI=;
	b=oU6OumP8OTlSYwnj2xqIYhSXT0T69Hrw1mz6kpH+2LmCjUwgr/JgYpV6APkUUTBVZ3t3
	 QYGYizKKMk+VxnYWjM3Y9V7wvoJj4mxnoCoNEApw7DR20UO0Wpuclvgxi0QDAQuGF9cCe
	 +Gh/TXml+ku9T61MmLHzTVoJDvM3e43lgIsJUJG7JcNG9Z8PKkuv9o9gswllE6ppA4dN6
	 UDiAvyMLw0jqiBvlNqReICWqZ16FGnGh8a1qIWIL8x55XSLNWXt0/2HvnFikvDezogTdx
	 dMd5brVCMuw9pI6FwNectmrhc+LbsWhl7UujqO3dZ82/ejI1MPpyO8OXsMvYNseg2qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPzCRU2H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BAF1606A327
	for <virtualization@lists.linux.dev>; Sat, 12 Dec 2026 05:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPzCRU2H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3C1C1F00936;
	Sat, 12 Dec 2026 05:00:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797051624;
	bh=gWSg6yDNRUnH2kfo0OZsCzH+Lybm+a3Cz+GnIyo0fyI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kPzCRU2Hzbd5Iw1fTsaB1BiBlfGN/8XNuS6ZC2GPWtQpzYQP/GUIagp9kKdK2KL4p
	 eoKDbPck4faIhVNJWYFzrdyLb3vtCw2vYx1GnRYHFwb/07Owa5ZArWHlcx6AxtuxM9
	 Hn5LGdAJ/Ll9Ta4fROOugZh3sGtm7/LZBfZYvcj0kkN31cYaOpiCcxEuvEwXfwJfo4
	 zNZvzvBCbJ/O+vtxSfUB2LtS79rOAy0vlUEpKRzEVJgLe7b9XrrYjm74YAM7aCYt4v
	 YDSnuu3ltSj1RGlHIg3F6Wx0jw9jHf8sfOx13NNT3xA5SqQIlpP/IXe9FrBaa7WbXN
	 GRzhfBki0KIHw==
Message-ID: <sashiko-outbox-265043@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 2/2] virtio_net: restore the VLAN filter table on
 resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261211045934.3948-3-yanhaishuang@cmss.chinamobile.com>
References: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com>
 <20261211045934.3948-3-yanhaishuang@cmss.chinamobile.com>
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
Date: Sat, 12 Dec 2026 05:00:23 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] virtio_net: vlan_for_each() in virtnet_restore_up() leaks
  802.1ad VIDs
- [Medium] virtio_net: virtnet_restore_up() ignores -ENOMEM from
  vlan_for_each()
- [Medium] virtio_net: virtnet_restore_up() releases RTNL before
  netif_device_attach()
--

commit 589a0af802fede5a1b25d9f643c7614008b5f958
Author: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>

virtio_net: restore the VLAN filter table on resume

This patch adds a virtnet_restore_vid() callback and calls vlan_for_each()
in virtnet_restore_up() to repopulate the device VLAN filter table after
suspend/resume.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index da6dd52c58ed5..332d2b6a0bbd2 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -4020,6 +4020,13 @@ static int virtnet_vlan_rx_kill_vid(struct net_dev=
ice *dev,
>  	return 0;
>  }
> =20
> +static int virtnet_restore_vid(struct net_device *vdev, int vid, void *a=
rg)
> +{
> +	struct virtnet_info *vi =3D arg;
> +
> +	return virtnet_vlan_rx_add_vid(vi->dev, htons(ETH_P_8021Q), vid);
> +}
> +
>  static void virtnet_clean_affinity(struct virtnet_info *vi)

[Severity: Medium]
Does this leak 802.1ad VLAN IDs into the device's 802.1Q filter table on
resume?

virtio_net only sets NETIF_F_HW_VLAN_CTAG_FILTER, so adding an 802.1ad
VLAN or bridge port records an ETH_P_8021AD entry in vlan_info->vid_list
without calling ndo_vlan_rx_add_vid.  vlan_for_each() iterates all entries
regardless of proto and passes a NULL vdev for bridge-added VIDs.

virtnet_restore_vid() then programs those 802.1ad VIDs as ETH_P_8021Q.
When the 802.1ad VLAN is later deleted, vlan_kill_rx_filter_info() skips
ndo_vlan_rx_kill_vid again, leaking the VID in the device filter table
until the next reset.

If 802.1Q and 802.1ad share a VID, resume also sends a duplicate
VIRTIO_NET_CTRL_VLAN_ADD command, which strict backends such as mlx5_vnet
reject with -EEXIST.

> @@ -5825,8 +5832,12 @@ static int virtnet_restore_up(struct virtio_device=
 *vdev)
> =20
>  	rtnl_lock();
> =20
> -	/* The reset reverted the MAC address to the device's default. */
> +	/* The reset reverted the MAC address to the device's default and
> +	 * emptied the VLAN filter table.
> +	 */
>  	virtnet_send_mac_address(vi, vi->dev->dev_addr);
> +	if (vi->dev->features & NETIF_F_HW_VLAN_CTAG_FILTER)
> +		vlan_for_each(vi->dev, virtnet_restore_vid, vi);

[Severity: Medium]
Should virtnet_restore_up() check the return value of vlan_for_each()?

If kzalloc_obj() fails in virtnet_vlan_rx_add_vid(), it silently returns
-ENOMEM and vlan_for_each() aborts on the first non-zero return.  Ignoring
that error leaves the failing and all remaining VLAN IDs missing from the
device filter table, dropping tagged traffic on those VLANs after resume.

> =20
>  	if (netif_running(vi->dev))
>  		err =3D virtnet_open(vi->dev);

[Severity: Medium]
Can releasing rtnl_lock() before netif_device_attach() leave a deleted
VLAN ID orphaned in the device filter table?

During resume, virtnet_restore_up() restores the VLAN filters under
rtnl_lock(), then drops rtnl_lock() while __LINK_STATE_PRESENT is still
cleared from virtnet_freeze_down().  Because netns_wq lacks WQ_FREEZABLE,
cleanup_net() can run concurrently in that window:

CPU0 (dpm_resume)                 CPU1 (netns_wq)
virtnet_restore_up()
  rtnl_lock()
  vlan_for_each(...)
  rtnl_unlock()
                                  cleanup_net()
                                    default_device_exit_batch()
                                      rtnl_lock()
                                      unregister_vlan_dev()
                                        vlan_vid_del()
                                          vlan_kill_rx_filter_info()
                                            !netif_device_present()
                                              return -ENODEV  <-- skipped
                                      rtnl_unlock()
  netif_device_attach(vi->dev)

With netif_device_present(vi->dev) still false, vlan_kill_rx_filter_info()
returns -ENODEV without calling virtnet_vlan_rx_kill_vid(), while
__vlan_vid_del() removes the entry from vid_list and logs a warning.  The
VID stays programmed in the device until the next reset.

Calling netif_device_attach() under netif_tx_lock_bh() before
rtnl_unlock() when !err would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211045934.3948=
-1-yanhaishuang@cmss.chinamobile.com?part=3D2

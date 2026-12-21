Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858104;
	b=WVWO9afp6GhRmdlrIA4BgAer4VtKOPtYOuSTKuwaEOvf0Lmj8MGJl/pIR7U/4RGk7xHP
	 BUI555MNuTbgIccFnf4oz0otUzeHnWtWjZ2pddMXUNn13+UoQ2cedSJWELJ9inyoiygEo
	 01VyiX6hBlXP7PHZT+6baNDNcvKqXRQ1vQ99AT/CgryJOuqXDkuu91OkN/ykQGv8cJEcP
	 w0UllUHfKZPu4MGMoYwU7YLoMvImWunC5owQRnHQAt1WODqnpcTAKwnEjkW7z0yUV9qKZ
	 UMAviK7muIX1AmtHScvxNCs4f7wdLFsyUI0p4cRBqvLsAczUofZwzNDWtRPs/ciAmEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858104;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VBIX0chTVqit7HjuAkF0dJpJ3hkL+Rq/DBr9S7QmveM=;
	b=bPB1ycQK+8cVBCwo02pVJebIYR8gmjFwWgH+dpLDm2oxOdhFI9BSRp9ekRqMSaa0+dAa
	 jQvQlMRmCV3f7azziHkVKxMjf8yTwoPJ5ZTSzyJ/5rOOQnMcgQzX3uUfp+S7rbfXp8qX4
	 Bo3V7gbZOnT+tpVkk6yOxYtLNXcYXUkhHloCtmXtOk8knIzJ73aGcgsH4BGj3xBVbc52k
	 DaNxUgRruwMjh8ihxy2ALjOgdRzbOQIg1ZAkmLWK2+xOUX+BWFMqBVxk1eed+qZyUk4dw
	 tFBNfy7G7SveTCxHRRHxNLXU8F9rWBWBaPB85B7zA4FH6NeRsMpK79lw5U8Jy5ZM7ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjNN8brE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F01C606A31A;
	Mon, 21 Dec 2026 13:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjNN8brE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3D411F000DA;
	Mon, 21 Dec 2026 13:01:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797858104;
	bh=VBIX0chTVqit7HjuAkF0dJpJ3hkL+Rq/DBr9S7QmveM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kjNN8brEw/IkUN3KlSd9aKFJONRAEQ8y+RNpjKJVg0ngzvhEcTM/uvtPo+WwrgZon
	 kEOViptv1ULKtEGVn8EY7Uq2uqzUhRSlpDa1/Nqn5yRJZAHq3hqf80qKaTkJWwOHTa
	 H8k4de7+Od6Pbh4B6tBKZczt51hV9hDZMzIxvz6PyZuaCeS9k3fC0L+ybAP2S8Ktwj
	 Q5TntGalsOdvd2Tzboin/6cP8AaNk6L5oaQh6VkEl9RIhc1WobZk5L5rp/OBHHrgnv
	 WkJ0G2/K10DHkUh+r+d16Ni3QHjGHSvR/GNC+6Xf+gPwX7V/qbgRKo6/cNW3vZfMe6
	 bwVEHeUeVOyWA==
Message-ID: <sashiko-outbox-281650@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v4 2/3] virtio_net: restore the VLAN filter table on
 resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, bpf@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261220130103.12506-3-yanhaishuang@cmss.chinamobile.com>
References: <20261220130103.12506-1-yanhaishuang@cmss.chinamobile.com>
 <20261220130103.12506-3-yanhaishuang@cmss.chinamobile.com>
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
Date: Mon, 21 Dec 2026 13:01:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] virtio_net: active_vlans bloat enables vmalloc fallback on
  RSS sg_set_buf()
- [Low] virtio_net: virtnet_restore_vlans() keeps looping on broken CVQ
  or OOM
--

commit 100509c5865fd5da4d6258d19f5d973a4e104d8b
Author: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>

virtio_net: restore the VLAN filter table on resume

This commit records active VLAN IDs in a bitmap in struct virtnet_info and
re-adds them to the device VLAN filter table during virtnet_restore_up().

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index cb336f9cc5b39..99d74e66d3eeb 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -473,6 +473,9 @@ struct virtnet_info {
> =20
>  	struct virtio_net_rss_config_hdr *rss_hdr;
> =20
> +	/* VLAN IDs in the device filter table, added again after a reset */
> +	unsigned long active_vlans[BITS_TO_LONGS(VLAN_N_VID)];
> +
>  	/* Must be last as it ends in a flexible-array member. */
>  	TRAILING_OVERLAP(struct virtio_net_rss_config_trailer, rss_trailer, has=
h_key_data,
>  		u8 rss_hash_key_data[NETDEV_RSS_KEY_LEN];

[Severity: Medium]
Can embedding this 512-byte bitmap in struct virtnet_info push the
alloc_netdev_mqs() allocation past PAGE_SIZE and break RSS DMA?

alloc_netdev_mqs() allocates struct net_device and struct virtnet_info via
kvzalloc_flex(), which falls back to vmalloc once the total size exceeds
PAGE_SIZE.  On 4KB-page kernels, adding 512 bytes crosses that threshold,
so an order-1 kmalloc failure during probe puts vi in vmalloc memory.

virtnet_commit_rss_command() then passes &vi->rss_trailer directly to
sg_set_buf(), which triggers BUG_ON(!virt_addr_valid(buf)) under
CONFIG_DEBUG_SG or feeds an invalid virt_to_page() pointer into
vring_map_one_sg() for DMA.

Allocating active_vlans via bitmap_zalloc() when VIRTIO_NET_F_CTRL_VLAN is
negotiated avoids growing netdev_priv() past PAGE_SIZE, and moving
rss_trailer to a kmalloc buffer like commit 12e571693837 ("virtio_net:
split out ctrl buffer") did for vi->ctrl removes the underlying hazard.

[ ... ]

> @@ -5807,6 +5813,15 @@ static void virtnet_freeze_down(struct virtio_devi=
ce *vdev)
> =20
>  static int init_vqs(struct virtnet_info *vi);
> =20
> +static void virtnet_restore_vlans(struct virtnet_info *vi)
> +{
> +	unsigned int vid;
> +
> +	for_each_set_bit(vid, vi->active_vlans, VLAN_N_VID)
> +		if (virtnet_vlan_rx_add_vid(vi->dev, htons(ETH_P_8021Q), vid))
> +			netdev_warn(vi->dev, "Failed to restore VLAN ID %u\n", vid);
> +}

[Severity: Low]
Should virtnet_restore_vlans() stop looping if vi->cvq is broken or
allocation fails?

virtnet_vlan_rx_add_vid() allocates a 2-byte buffer per call and returns 0
even when virtnet_send_command() fails.  If vi->cvq is broken on resume
for an interface with many VLANs (such as a VLAN-filtering bridge trunk),
every virtqueue_add_sgs() immediately returns -EIO.

Because the loop never checks virtqueue_is_broken(vi->cvq) or breaks on
-ENOMEM, it runs up to 4096 times under rtnl_lock() and emits up to 8192
unratelimited dev_warn() messages (or 4096 netdev_warn() messages on OOM),
flooding the log and stalling resume on slow consoles.

Allocating _vid once before the loop and breaking out on -ENOMEM or
virtqueue_is_broken(vi->cvq) would avoid the repeated allocations and
warning storm.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220130103.1250=
6-1-yanhaishuang@cmss.chinamobile.com?part=3D2

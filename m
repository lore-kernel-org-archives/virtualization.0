Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833302;
	b=5Zpgps57W46XqjwYsC8DsqOJyc/EUs+GBTKqLFUBrCVHReCIushCpzBqf56P7PElGGdu
	 eau4yexgQIqTM8SMz88+mRW/wezxVQGTqkWxONtDQi9YHxN6mCvG/7hXPsPFm7Ka16/XF
	 wow+7pMiNmx52+u9uqFe5hPwkAGtmfuxOgX0JaWO3MPFZBEOr9ccobyGXrfpPgCyouVCA
	 rFxJ0QaaVfW7/3LfrghHCMEQheJNEGRg7/IDirJhm5M8Dc3vgVWOeKO6W49wgpyRaNnHK
	 gonuy4LoZYbjrbmEfp/1PgPGhH/nb8Gco7JQfUelFrvacikwgw1xAtK1DXKzqBpAxtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833302;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P6YQU7VZStFDPlkJegBvXuM/I/N06bxyOCexvqpE8CM=;
	b=5izIC1wjiwHYcl7QgZSb1asL3xuDxLxgfWH0+itT6eU29F/OuXnQpTNT1wv5UeyOELH7
	 kf4CU5U3+8QYWTpnfxRKgwULxxDN4CH818JoO2rBznXLwqw96a6rsULrecIH6OvaV+85H
	 FjPmhHDvrkIytyWLZksfeHyizkd8eCfLc4gkAKvGKDZnncRvNApqNHmkvb0kvb+ibpWQ0
	 +os/LIakXOKeedMMTKNMmlLhWCoiWMxPz8azfM3bvOL+VOY/yPHJrssnjlY2EN6ehyxfV
	 R0nipsgzxx53Lt5ZZ83IYEfV5GUfcCEGQzv1308m9fPm27e1XvRt+9+M1kzOFQcLFuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LaLAywsj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89653606A689;
	Fri,  1 Jan 2027 19:55:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LaLAywsj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 274521F000D0;
	Fri,  1 Jan 2027 19:55:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798833302;
	bh=P6YQU7VZStFDPlkJegBvXuM/I/N06bxyOCexvqpE8CM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LaLAywsj6EnzCAVX5snWLkojhiNIkN8s4OuvjS+YRJQ++XEOJqa+WWK3zxZomQqIf
	 2YS2RHhQ4Y5/FVsojF8PhOskavGUCY7h03GURZ/atNMEdiXBSRUAA5w6MiRLru4ZNH
	 z5DvsrXy2SLKMvNg8DiIA7x/BgupeCB2YlHfzimm+12tkkH23f00YrE/1Q2HjqRIKm
	 PDhmZ8U3u5Uea0bmRgnhzzZvGIQbtOEbRFMl8m6TC1YokhOUEt1YLFEE9/cPpgr3a8
	 kWgc4hdUGlWKNyPrh2x/PqNj85utizXJID5hTZrsDL+qA2fEuecfg8Aa9OHDqmrzdz
	 uFeLGIqCFDZGQ==
Message-ID: <sashiko-outbox-294987@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 2/3] virtio_net: release the XDP queues on
 suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5ZtZXIgTWV0ZSBLYXlh?= <omermetekaya0@gmail.com>
Cc: virtualization@lists.linux.dev, bpf@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261231195354.463712-3-omermetekaya0@gmail.com>
References: <20261231195354.463712-1-omermetekaya0@gmail.com>
 <20261231195354.463712-3-omermetekaya0@gmail.com>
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
Date: Fri, 01 Jan 2027 19:55:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] virtio_net: virtnet_freeze() shrinks curr_queue_pairs leaving
  stale RSS table
--

commit f055d28b0d72f15a209b94497ddbb5697ac56efb
Author: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

virtio_net: release the XDP queues on suspend

This commit subtracts vi->xdp_queue_pairs from vi->curr_queue_pairs,
clears vi->xdp_queue_pairs and vi->xdp_enabled, and updates the real RX
queue count in virtnet_freeze() after removing the XDP programs.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 122253fc8fd2c..ee09b0ed41e28 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -7313,6 +7313,14 @@ static __maybe_unused int virtnet_freeze(struct vi=
rtio_device *vdev)
>  	virtnet_freeze_down(vdev);
>  	remove_vq_common(vi);
> =20
> +	/* The XDP programs are gone, so give their queues back */
> +	rtnl_lock();
> +	vi->curr_queue_pairs -=3D vi->xdp_queue_pairs;
> +	vi->xdp_queue_pairs =3D 0;
> +	vi->xdp_enabled =3D false;
> +	netif_set_real_num_rx_queues(vi->dev, vi->curr_queue_pairs);
> +	rtnl_unlock();
> +
>  	return 0;
>  }

[Severity: Medium]
Can shrinking vi->curr_queue_pairs here leave a user-configured RSS
indirection table pointing at out-of-range RX queues?

When XDP is attached with dedicated queues, virtnet_get_rx_ring_count()
exposes the expanded vi->curr_queue_pairs, so ethtool -X can populate
vi->rss_hdr->indirection_table[] with queue indices from the XDP range.

On resume, virtnet_open() only refills RX queues below the reduced
vi->curr_queue_pairs, while virtnet_set_queues() skips regenerating the
indirection table because netif_is_rxfh_configured(dev) is still true.

On devices without VIRTIO_NET_F_MQ, virtnet_set_queues() then commits
the stale table, either failing the RSS command (ignored by
virtnet_restore()) or steering packets to empty RX queues.  Later
ethtool -L calls can also fail in ethtool_check_max_channel().

Calling ethtool_rxfh_indir_lost(vi->dev) when a user-configured table
references queues above the new vi->curr_queue_pairs would let
virtnet_set_queues() rebuild a valid table on resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231195354.4637=
12-1-omermetekaya0@gmail.com?part=3D2

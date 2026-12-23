Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038072;
	b=QjUaPidjxfzbyYWWk01/xia7m/Bmfm/SKXJeRVRop1aG2ngsCG1hGYeUhhMQMQJtgkOS
	 7X3fQeJ59Nfyp8eBU60F4ErVSidCkW95B0Nw84TwtCF4XURjBQeHIVuEeIDNVCdAXVHHC
	 AEJmMIUbudUIXTt5se+VSkKBFGbytCKk1MpM5+fVqaDCoTKVtOU4dUSG/F7nSQh6JBDaM
	 x3CgFe1sSGwXD1XB5Nrf0HTfaSRpLPKan5+tvso42+C+soqHz94EX/tLImxM3MBwIAJWW
	 rvuGSL1vQlvZmfWGlaf1DIvJufbrAupfLP4VxRs/HadPy3RumZVTANqiJXT6x6AhFuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038072;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=KvAHqFEHlmJ8+mBqd6ukItJ4mVuztRgOd0CSz9GJSBE=;
	b=dqbQI4H7CSqEruogAxBswobRXqpJCb0HN9AyJ8eAo9XcKAt1WF8tDKSRW4Rmxee3Wax1
	 TBXZDy72+cjgZk7rWgTYnU4lqKtuvEGJQsDtbwqfYnXkmPtWIHAL0zcC8FB4KNaSFiBoR
	 RsyrTMub7Ak5O0CvYzIhfQLzNhuK+1o+V7YZg7E+nuYp76bcrg4UeKI0aLKHwaFIUyM1O
	 SaAaNC9qB57h4DCjFHcG3pMKamDFksbFTGZ1e+/4SrwfxsGYYwMrYXOgeB9YPGIWyXRVB
	 IPNpsT52Mxb16U9e9n2Sx/ucR9jHuUBuRmsUNy+R2R3c1fUgLsUKybEgo79oWGP32Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0gMlMEC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E19B0606A333;
	Wed, 23 Dec 2026 15:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0gMlMEC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8134F1F000DA;
	Wed, 23 Dec 2026 15:01:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798038071;
	bh=KvAHqFEHlmJ8+mBqd6ukItJ4mVuztRgOd0CSz9GJSBE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=M0gMlMECge6LmW/oVswTaZHiIYT9KOZFuFRbkX3zx/6KSbzWre90o1nnOS+aFzoOP
	 ODr28EM3wBK5VGVu3UUbEVYD4QYYrYhqHA3L5CgX07sHJqy8EmvvJrBxJ7GKPg8Rpt
	 /2mgQBQb1oq6UB9QnOQeoOnmMRClvHWBCmMLUbj8Mr+tzm2XgNZDwsRrMqpntrk2JM
	 O8cKP0hf56+t3+yGHRIAsEpTZqJn1yDueqKUgBbFUp9MgpPvIUnK8XouJTHMX5Gv81
	 2VjNTZ00vJaIlysIWDzhg+ujEcjyjmBxpKriRzXPCxHTrsVYp4nv8OgYSbqogzt/Vy
	 KkLM9Tc0KjX0Q==
Subject:
 Re: [PATCH net v4 2/3] virtio_net: restore the VLAN filter table on resume
From: netdev-bot+sashiko@kernel.org
To: yanhaishuang@cmss.chinamobile.com
Cc: mst@redhat.com, jasowangio@gmail.com, netdev@vger.kernel.org,
 eperezma@redhat.com, xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 kees@kernel.org, virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, bpf@vger.kernel.org
Date: Wed, 23 Dec 2026 15:01:10 +0000
Message-ID: <179803807006.179043.3068614460389023935@kernel.org>
In-Reply-To: <20261220130103.12506-3-yanhaishuang@cmss.chinamobile.com>
References: <20261220130103.12506-3-yanhaishuang@cmss.chinamobile.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The new field comment in `struct virtnet_info`
  (drivers/net/virtio_net.c:476) says `active_vlans` holds the "VLAN IDs…

--

virtio_net: restore the VLAN filter table on resume

This adds an active_vlans bitmap to struct virtnet_info.
virtnet_vlan_rx_add_vid() and virtnet_vlan_rx_kill_vid() keep it updated.
On resume, virtnet_restore_up() calls the new virtnet_restore_vlans() to
re-add every tracked VLAN ID, because the device reset empties the filter
table.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index cb336f9cc5b39..99d74e66d3eeb 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -473,6 +473,9 @@ struct virtnet_info {
>  
>  	struct virtio_net_rss_config_hdr *rss_hdr;
>  
> +	/* VLAN IDs in the device filter table, added again after a reset */
> +	unsigned long active_vlans[BITS_TO_LONGS(VLAN_N_VID)];
> +

[ ... ]

> @@ -3996,6 +3999,7 @@ static int virtnet_vlan_rx_add_vid(struct net_device *dev,
>  	if (!virtnet_send_command(vi, VIRTIO_NET_CTRL_VLAN,
>  				  VIRTIO_NET_CTRL_VLAN_ADD, &sg))
>  		dev_warn(&dev->dev, "Failed to add VLAN ID %d.\n", vid);
> +	set_bit(vid, vi->active_vlans);
>  	return 0;
>  }
>  
> @@ -4006,6 +4010,8 @@ static int virtnet_vlan_rx_kill_vid(struct net_device *dev,
>  	__virtio16 *_vid __free(kfree) = NULL;
>  	struct scatterlist sg;
>  
> +	clear_bit(vid, vi->active_vlans);
> +
>  	_vid = kzalloc_obj(*_vid);
>  	if (!_vid)
>  		return -ENOMEM;

[Severity: Low]
This isn't a bug, but does the new comment on active_vlans in struct
virtnet_info match what the bitmap holds? The comment says "VLAN IDs in
the device filter table", but neither update site keeps that true.

In virtnet_vlan_rx_add_vid(), set_bit() runs even when
virtnet_send_command() fails. That can happen when the device rejects
VIRTIO_NET_CTRL_VLAN_ADD or the cvq submission fails. In either case the
bitmap can hold a VID that the device table does not have.

In virtnet_vlan_rx_kill_vid(), clear_bit() runs before kzalloc_obj() and
before VIRTIO_NET_CTRL_VLAN_DEL is sent. Suppose the allocation returns
-ENOMEM, or the device rejects the DEL. The VID is then still programmed
in the device but is gone from the bitmap.

In practice the bitmap tracks the stack's view of the VLAN list, not the
device table. vlan_vid_add() keeps the VID when the ndo returns 0, which
it does even when the device rejects the ADD. __vlan_vid_del() drops the
VID whatever the ndo returns. That seems like reasonable behaviour for
the replay in virtnet_restore_vlans().

Could the comment say that the bitmap holds the VIDs the stack has
requested? A later change that makes the code match the current wording,
for example setting the bit only when the command succeeds, would leave
the bitmap out of sync with the core.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220130103.12506-1-yanhaishuang%40cmss.chinamobile.com

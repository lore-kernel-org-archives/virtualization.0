Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506768;
	b=IrB6SsJNXL2+YQe26SPuhD7g04WISMaE9R4D/6JjQgM5Uc7/mhfBj4dQpAKTqKmIQA9l
	 5eg5ftmMxPNo97nfTAjCaRJadGX6W4xtgbjM9o6fDzi+d8Di0GaDEpIcOP9FWMYVJEePZ
	 di3a+46YOTCsvJdhXk37MCf7q/gHLW4sqHMaZtWw5JSlbu/v+gvr3KPJRd7SpvGxezsJ4
	 ya7n3lH40MB42ZXIFVzEj3q+Xyu2zL+TcUe+4M7Sg9O50hZtnWNxHCnx6PZsIaYzQARAa
	 hRQlbzZOXFFYnbPJOoLpCJX6LX0yk1MjlGQvX3bP50qJBSmfZrvxM7i/ZxayX96j27w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506768;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=j4qghGqiqd6fGgrZagViLbjID4YwwYC1/h+25dlNgSM=;
	b=KHBC/sCssMberGr05DwnUfT8JnFdchqznUq+4cuCMr6hLUe69GtO9EjSujAlYNgia3NE
	 CcgjsoA9WE4OhSpco8EDSF6kymVrMAvL46eThAt8gGWmsAUiJb/IVqxUqKH9byKnFjLRc
	 mq796hCassCpeR28b+5FQuFzhXRkyw9oEZFWJB+KLJmP9zzkXIyu2SY+IJuhwo2twVh7o
	 LnuLUdhE/9kBkIWXoQezZLa4h+ZE0KDgbJnBGfhV9NFviR65y529Ylgic1IC4Wm3XEQz8
	 M3R5f+iYRKzV7MYCO5JimNnEDxi24npabHbv9PvpruQzjdDZQoHRu8C6e60ylWRmI0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QZgwn4sE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB20606A6A0;
	Thu, 17 Dec 2026 11:26:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QZgwn4sE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5431F1F0156C;
	Thu, 17 Dec 2026 11:26:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506768;
	bh=j4qghGqiqd6fGgrZagViLbjID4YwwYC1/h+25dlNgSM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QZgwn4sEamzBFp2Du4aludBdmjHa19afxqJcgGoeTmwRd3N+cZEvhbdhKGwjDCfjY
	 hC528YjD6qWZ68Kfhy/KtZIbwbD2Wrf3fNql2PK5FLv3o+WY9S7hYIyqMMFHmgI9L8
	 yj7LJ1885o+4GQDdzm6hVvi1oXUlKamnYFw+AxsqGiQ+JYMipqNWFr4H71Cl6+OTc9
	 Vm+eiZec32KTvdcc403TAqdOynDMvCTnb0uZAYK0gSBB32pGTGyW+qdEnfMcJWrC4J
	 kHyvPjvmTSyOU6DQRfUvegDVkTS6KLplRbc6YBXVNSkjT2YBYPJAXJTpSQ8uho6TLC
	 m6tBeFagG9S9A==
Subject:
 Re: [PATCH net v3 2/3] virtio_net: restore the VLAN filter table on resume
From: netdev-bot+sashiko@kernel.org
To: yanhaishuang@cmss.chinamobile.com
Cc: netdev@vger.kernel.org, mst@redhat.com, jasowangio@gmail.com,
 eperezma@redhat.com, xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, virtualization@lists.linux.dev,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Thu, 17 Dec 2026 11:26:06 +0000
Message-ID: <179750676688.3147.18135254320365580969@kernel.org>
In-Reply-To: <20261214082314.15115-3-yanhaishuang@cmss.chinamobile.com>
References: <20261214082314.15115-3-yanhaishuang@cmss.chinamobile.com>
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

- [Low] The restore loop's error handling does not match what
  virtnet_vlan_rx_add_vid() returns, and the new field comment says…
- [Low] A VLAN ID removed while the virtio-net device is detached for
  suspend stays set in vi->active_vlans and is written back into the…

--

virtio_net: restore the VLAN filter table on resume

This adds an active_vlans bitmap to struct virtnet_info. The bitmap is
updated from virtnet_vlan_rx_add_vid() and virtnet_vlan_rx_kill_vid().
The reset during suspend empties the device VLAN filter table, so on
resume virtnet_restore_up() writes the bitmap back to the device through
the new virtnet_restore_vlans().

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index cb336f9cc5b39..2e854fd7f8b74 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

[ ... ]

> @@ -4006,6 +4010,8 @@ static int virtnet_vlan_rx_kill_vid(struct net_device *dev,
>  	__virtio16 *_vid __free(kfree) = NULL;
>  	struct scatterlist sg;
>  
> +	clear_bit(vid, vi->active_vlans);
> +

[Severity: Low]
Can a VLAN ID that is removed while the device is detached for suspend
stay set in active_vlans?

virtnet_freeze_down() calls netif_device_detach(). The device is only
attached again at the end of virtnet_restore_up(). During that window the
core never calls this callback:

net/8021q/vlan_core.c:vlan_kill_rx_filter_info() {
    ...
	if (netif_device_present(dev))
		return dev->netdev_ops->ndo_vlan_rx_kill_vid(dev, proto, vid);
	else
		return -ENODEV;
}

__vlan_vid_del() still drops the VID from its list:

net/8021q/vlan_core.c:__vlan_vid_del() {
    ...
	err = vlan_kill_rx_filter_info(dev, proto, vid);
	if (err && dev->reg_state != NETREG_UNREGISTERING)
		netdev_warn(dev, "failed to kill vid %04x/%d\n", proto, vid);

	list_del(&vid_info->list);
	kfree(vid_info);
    ...
}

A context that is not frozen could reach vlan_vid_del() during that
window. One example is cleanup_net() on netns_wq unregistering a VLAN
upper of the virtio NIC.

If that happens, the clear_bit() in virtnet_vlan_rx_kill_vid() never
runs. Would virtnet_restore_vlans() then send VIRTIO_NET_CTRL_VLAN_ADD for
a VID that the stack no longer has configured? The bit would also stay
set through later freeze/restore cycles until that VID is added and
removed again.

>  	_vid = kzalloc_obj(*_vid);
>  	if (!_vid)
>  		return -ENOMEM;
> @@ -5807,6 +5813,18 @@ static void virtnet_freeze_down(struct virtio_device *vdev)
>  
>  static int init_vqs(struct virtnet_info *vi);
>  
> +static void virtnet_restore_vlans(struct virtnet_info *vi)
> +{
> +	unsigned int vid;
> +
> +	for_each_set_bit(vid, vi->active_vlans, VLAN_N_VID) {
> +		if (virtnet_vlan_rx_add_vid(vi->dev, htons(ETH_P_8021Q), vid)) {
> +			netdev_warn(vi->dev, "Failed to restore VLAN filters\n");
> +			return;
> +		}
> +	}
> +}

[Severity: Low]
Does the error check in virtnet_restore_vlans() match what
virtnet_vlan_rx_add_vid() returns?

virtnet_vlan_rx_add_vid() only returns non-zero when kzalloc_obj() fails.
virtnet_send_command() can fail because of a device NAK, a
virtqueue_add_sgs() failure or a broken cvq. In those cases the function
only warns, then sets the bit and returns 0:

	if (!virtnet_send_command(vi, VIRTIO_NET_CTRL_VLAN,
				  VIRTIO_NET_CTRL_VLAN_ADD, &sg))
		dev_warn(&dev->dev, "Failed to add VLAN ID %d.\n", vid);
	set_bit(vid, vi->active_vlans);
	return 0;

So "Failed to restore VLAN filters" is never printed for a device error.

The new field comment also says "VLAN IDs in the device filter table".
In practice the bitmap holds every VID the core asked for, including
VIDs the device rejected.

On -ENOMEM, the loop returns at the first failure. Would every VID after
that one be left out of the table the reset just emptied, with nothing
to retry it? Tagged frames for those VIDs would still be dropped after
resume, which is the symptom this patch fixes.

Should the loop continue past a failed VID? Or should the comment and
the warning be changed to match what the code does?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214082314.15115-1-yanhaishuang%40cmss.chinamobile.com

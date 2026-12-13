Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171780;
	b=1E8aruTFRoEZg7EXo0Ldc1198RmImiDQk2ZRK2l+0zecG0VV2xHIEPH/h05BLHpOt/fL
	 NICAn2UsD4eUZlndn0htSdsNARnxUcsEOEhVI3MdDTb4xVnGff9JaXzSZgN61DfC4XEsL
	 GowbZlmGfGGatmwzNq8RvhEcphoaKTeGPlZWkcaLO4BfqlbmwyiYtqT+P5UoNUJN7aEfw
	 RVCwTBWarmZ4cYjQ2Pmd7LkbJrlxTYryc5XN733JANgBZK0Mzr/w5u9TnPnErV47Ckkj7
	 djfqxlJ9kwTE7/lWvlxuWBGhxwuxTx/MJOHQGJ2MsJOuSWqGSidrmP1TWRnemJ/VjRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171780;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dzr9625XikKihdSVlwEMO43brIT6Q8dZHtpaL7Ba62U=;
	b=riMOE7SmQBE6a9VrSB3GsLIcS69JyBqswaf5J1lB/aRsfIWNjLnptawyzrQdHZn9tYN4
	 k6Ax1D2Y4XC1UKdQwGglBW2iFSf8t3r1Yq/Tb8b3V0s3AA5AFUrawUkblpjURtExxh3X2
	 OdbVa+GjeXKm75wPqyUW+ixnaCpFjbYSBxEHxA6iO/n6Cn1XHIQjtSGeYbYw393KsSiPQ
	 22vuSI7nd9jMW06kX+9yvegV91oa8/Q44b5aRj2D8wGWvgOcokfWGG5S6hh1vBGW36bAa
	 CfUSC37dteOLpUtXvXPTHR5nfkgu4oH9zgw14MBJ3Z0cye4y+VSDlXyN4N8bt/zkoqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dG+HnNG+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0225D606A31D;
	Sun, 13 Dec 2026 14:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dG+HnNG+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97EC31F01563;
	Sun, 13 Dec 2026 14:22:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797171779;
	bh=dzr9625XikKihdSVlwEMO43brIT6Q8dZHtpaL7Ba62U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dG+HnNG+ykZ0VjoOTEGjafT+wp2WSBrRHL/LwufXRn6jWBMpydtCfepKzjkXuqjxr
	 NnoNWXPa1gsylraMGvCWoMLQ5InrdK0x9FwnocX6K9W2fxg0zDGsmNHBukqzKey4rT
	 fGuV+akHVJ4xXhdtpS/p4e0hvG2M/1BMD419OPY4BzxCUAPebw5twVxr6OWS4q4yyt
	 LaMFrNliENv8C5QyhD2u2nIe51KrTBILgX9VzZ4kbpatTDV18R5v3y9e/253aB/pfN
	 RjWQCBkoCkSc1uXjNE1Xqosz6FHAPtEpbksvzMj8EmYzSTg1HqCjZoGhjT0Rn6hV1a
	 oGrf4OjhsyyUA==
Subject: Re: [PATCH net v2 1/3] virtio_net: restore the MAC address on resume
From: netdev-bot+sashiko@kernel.org
To: yanhaishuang@cmss.chinamobile.com
Cc: netdev@vger.kernel.org, mst@redhat.com, jasowangio@gmail.com,
 eperezma@redhat.com, xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, virtualization@lists.linux.dev,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Sun, 13 Dec 2026 14:22:58 +0000
Message-ID: <179717177820.3136.975896408445203403@kernel.org>
In-Reply-To: <20261212140643.47640-2-yanhaishuang@cmss.chinamobile.com>
References: <20261212140643.47640-2-yanhaishuang@cmss.chinamobile.com>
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

- [Low] virtnet_restore_up() (drivers/net/virtio_net.c, line 5827 in this
  commit; line 5849 at the end of the series) calls the new helper as…

--

virtio_net: restore the MAC address on resume

This patch moves the code that programs the MAC into the device out of
virtnet_set_mac_address() and into a new helper,
virtnet_send_mac_address(). virtnet_restore_up() now calls that helper
before the queues are enabled. This sends the user's address to the
device again after suspend resets it.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 1cd64f9e12e74..cb336f9cc5b39 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

[ ... ]

> @@ -5813,13 +5822,15 @@ static int virtnet_restore_up(struct virtio_device *vdev)
>  
>  	virtio_device_ready(vdev);
>  
> -	if (netif_running(vi->dev)) {
> -		rtnl_lock();
> +	rtnl_lock();
> +
> +	virtnet_send_mac_address(vi, vi->dev->dev_addr);

[Severity: Low]
Should the return value of virtnet_send_mac_address() be checked here?

The helper returns -EINVAL when virtnet_send_command() fails. That
happens if virtqueue_add_sgs() or virtqueue_kick() fails on the control
VQ, or if the device replies with something other than VIRTIO_NET_OK. In
that case the reset device still filters on its default MAC.

virtnet_restore_up() carries on regardless. It calls virtnet_open(),
netif_device_attach() and enable_rx_mode_work(), and then returns 0.

The rx_mode work then turns off promiscuous mode. It sends MAC_TABLE_SET
and the promisc/allmulti commands, but never the primary MAC. Unicast
frames to dev->dev_addr would then be dropped until someone sets the MAC
again, which is the same symptom this patch fixes. The only sign of the
failure is the dev_warn() inside the helper.

virtnet_probe() is the other place that sends
VIRTIO_NET_CTRL_MAC_ADDR_SET. There, a failure is fatal, and the command
is still open-coded instead of using the new helper:

drivers/net/virtio_net.c:virtnet_probe() {
    ...
		sg_init_one(&sg, dev->dev_addr, dev->addr_len);
		if (!virtnet_send_command(vi, VIRTIO_NET_CTRL_MAC,
					  VIRTIO_NET_CTRL_MAC_ADDR_SET, &sg)) {
			pr_debug("virtio_net: setting MAC address failed\n");
			rtnl_unlock();
			err = -EINVAL;
			goto free_unregister_netdev;
		}
    ...
}

If restore passed the error up, it would take the err_destroy_pools path
and leave the NIC unusable. Warning and continuing may therefore be
intended.

The next patch in the series, "virtio_net: restore the VLAN filter table
on resume", does the same for VLANs. This call is still unchecked at the
end of the series.

If ignoring the error is intentional, could a netdev_warn() or a comment
here make that explicit? Could virtnet_probe() also use the new helper,
so both places handle errors the same way?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212140643.47640-1-yanhaishuang%40cmss.chinamobile.com

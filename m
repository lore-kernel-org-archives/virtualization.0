Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506766;
	b=qYpd3pbdIOC5XQtBjHM+Dz5XvZzaZgIhvt7+l+jDtDyh75RpYTZcPKzo0F1S7GCRWyCX
	 ghfU/PvLnUAH7Ebzmoe2rT8gL2FglXvOfYWdkZj3EquW1u7KWUzC8ShtTr3tv9Q7M7pcY
	 kPaAgjXZw2EVN2huBfU7tj433o9POAABZOBNCxlS1U05au9VgzKl5GrnviUDrer+y7Ex7
	 5YfUVX8pqo7pF9NbHkdwZeWn/8pWuXtR/SU6HlEUFR0A2Edi98tPQ6+I8Ix+MdCX4eYT3
	 VJ4e32GAVkODmCQ3EJRxb0SjcKFKQTE0tkWeRq5rhtPOdbC8BwYQW+IDn1NFa0nfPXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506766;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Xwrlp+lxu03YphWz7YskycNF8ub1C4qBgeYlViy8Qro=;
	b=cBExV2WNOyBOVUODZ6yaozg77s/RcS2UW8cu55/rad7vH72AXTMMEGXtNktysjmlUhdq
	 o/99Q+iPItPrrwEY0B+7290yzXitiaao8LrR0J6k+LhFbyu9BEbfqAUy0ToCivC+pvjlV
	 f8X8N53DwFd/mopCMYHlPKytUgaUmMeSqPchH5vW3Zefvkan/avL/mQjaGX536cLl84EV
	 v+RMvPRruY8hJebMV9borAWahsujTryyTinZbOMtlrxA/bCUGzogwzy2tjlOSa7mzAb9H
	 evVPZUqzTAT4vO6ICeyqDHHROg2VB1PGWx7ii4Q+b0g8I7V8b08FkOzBYOyvp1yasTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T02zUv2B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1638606A687;
	Thu, 17 Dec 2026 11:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T02zUv2B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9921E1F00936;
	Thu, 17 Dec 2026 11:26:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506766;
	bh=Xwrlp+lxu03YphWz7YskycNF8ub1C4qBgeYlViy8Qro=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=T02zUv2BqZgxdvIINFfTlJ6es7zGH9ilpsjDXnEtPMYRQVHgQQJRATa/C3sUVDnwZ
	 ueyMJ5VWpVQ1velCriMtb32jtApwL2/q0MG0C4hqftw9lhg325xL52bCeeWcpUmdcz
	 Fmmw68AXxUkjc5Or7LO60hnxhqCOENFG4L/P89s9Urh28KtHz4gWTc2sXVNU0MRPyh
	 vWgwqACK43GuwUk6klstlCAqNbzaLRsWZ2KJTn98LeMu5dugm6ShAMIvvc0wnecGnn
	 BqgVdQzp+AOKW9h/n51MZU7AJAtiH/e5ciAhrmsgGPCaOBWyTqeQIfN9xOwxInoXx4
	 sgSTJqnSFgkUg==
Subject: Re: [PATCH net v3 1/3] virtio_net: restore the MAC address on resume
From: netdev-bot+sashiko@kernel.org
To: yanhaishuang@cmss.chinamobile.com
Cc: netdev@vger.kernel.org, mst@redhat.com, jasowangio@gmail.com,
 eperezma@redhat.com, xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, virtualization@lists.linux.dev,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Thu, 17 Dec 2026 11:26:05 +0000
Message-ID: <179750676517.3147.6112824758913859335@kernel.org>
In-Reply-To: <20261214082314.15115-2-yanhaishuang@cmss.chinamobile.com>
References: <20261214082314.15115-2-yanhaishuang@cmss.chinamobile.com>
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

- [Low] In drivers/net/virtio_net.c, virtnet_restore_up() calls the new
  helper virtnet_send_mac_address(vi, vi->dev->dev_addr) and throws away…

--

virtio_net: restore the MAC address on resume

Suspend resets the virtio-net device, and the reset puts the device MAC
back to its default. This patch splits virtnet_send_mac_address() out of
virtnet_set_mac_address(). It then calls the new helper from
virtnet_restore_up(), before the queues are enabled, so that the user's
address is sent to the device again.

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

The helper returns -EINVAL when VIRTIO_NET_CTRL_MAC_ADDR_SET fails. That
can happen if the device returns a non-OK status, if virtqueue_add_sgs()
fails, or if the control virtqueue is broken:

virtnet_send_mac_address() {
    ...
		if (!virtnet_send_command(vi, VIRTIO_NET_CTRL_MAC,
					  VIRTIO_NET_CTRL_MAC_ADDR_SET, &sg)) {
			dev_warn(&vdev->dev,
				 "Failed to set mac address by vq command.\n");
			return -EINVAL;
		}
    ...
}

When this fails, the reset device still has its default MAC, but
vi->dev->dev_addr still holds the user's address. Resume goes on anyway.
virtnet_open() fills the RX rings, and then the end of
virtnet_restore_up() schedules the rx mode work:

	enable_rx_mode_work(vi);
	return 0;

The rx mode work turns off the promiscuous mode left over from the reset.
After that, would the device drop unicast frames sent to the interface's
MAC, which is the symptom this patch is fixing? The only sign of it would
be the dev_warn().

virtnet_probe() sends the same command and treats a failure as fatal:

		if (!virtnet_send_command(vi, VIRTIO_NET_CTRL_MAC,
					  VIRTIO_NET_CTRL_MAC_ADDR_SET, &sg)) {
			pr_debug("virtio_net: setting MAC address failed\n");
			rtnl_unlock();
			err = -EINVAL;
			goto free_unregister_netdev;
		}

On this path the outcome is no worse than before the patch. Other cvq
commands during restore are also unchecked, for example virtnet_set_queues()
in virtnet_restore(). Failing the whole resume may not be the right fix
either.

Could the failure at least be handled in some way here, rather than leaving
dev_addr and the device MAC out of sync?

Later patches in the series ("restore the VLAN filter table on resume" and
"keep the XDP program across suspend") don't change this. At the end of the
series the call is still made with its result ignored.

> +
> +	if (netif_running(vi->dev))
>  		err = virtnet_open(vi->dev);
> -		rtnl_unlock();
> -		if (err)
> -			goto err_destroy_pools;
> -	}
> +	rtnl_unlock();
> +	if (err)
> +		goto err_destroy_pools;
>  
>  	netif_tx_lock_bh(vi->dev);
>  	netif_device_attach(vi->dev);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214082314.15115-1-yanhaishuang%40cmss.chinamobile.com

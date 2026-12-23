Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038070;
	b=s39iLbWoEye4XFuFEqSg5leB+BE9b4ctjI5QB90cEYSVk5puxIlmcyJJ4DJ9UssmjWiY
	 s5CTTWeLCqujLbkuy6p1D9jQErOUpErdwWChplhIV4OxJJPdXUjrZLuGragIfeEHIwo/W
	 Lz7a2d4jS2UChY7lHaE80UCxZNCZeljvNvjyJ2s8Z2gZfvjOC5xSmVgzjFh0kavQgJXHI
	 7cEbEhwm1fQUbs7z77LQ/yQU/gxt3pS33myIb02gYCrAVGdocsWFQfNPQOo2KxAf5DH7o
	 wKHNyQuk8+pZ0YmxH+dxjYygrfRDf9QvtkIs2hWW9zMSDq/JOb5H2TNAYdxcSA6fUtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038070;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1ckZ02jAhEWtgMdcAfN8ki50ySNJDF60DWCKPg1WJss=;
	b=riWJ85jPj4jmCqbG+nF2bDIUxoYSNJFdQmJ/E8Ss14zK5YZ8C0ggyDn7Ap4otwxN7mLD
	 KH2UcEkwnWb3677xXtIbPR1J+PcZj85sGG0z5Z9aFV9Ni1K3fIDkrP8feqrZ+fyCUOCLX
	 TBwYEdTxom18GDcWHg0yZo1OKMcgFosPQnJIu3BKbatJcu+ip8DnsXzsSXETCEStYzeAX
	 486yhSTlXnBbO4Pj1QMfOND4A7mhXRwK8GMcMSn4s/BbzDVZkpB43EYvKe3ZaUhESx4iG
	 pHQSxlkRD0dp7XWuh4OcOKG8/43du6ieNr2s/I0jjfuJDoOR//NuSqujlG1nm4BEP/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BASFkaYk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 544A7606A31A;
	Wed, 23 Dec 2026 15:01:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BASFkaYk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3B4A1F000D9;
	Wed, 23 Dec 2026 15:01:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798038069;
	bh=1ckZ02jAhEWtgMdcAfN8ki50ySNJDF60DWCKPg1WJss=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BASFkaYkr+t9iuu4OZ/k+s71K52w6nX7OFyzrlDaetIRivdah23DPKioc96JxMm9X
	 TpAsJ5bnfETtTTtmX72v/TnwIQRegfdG6v9i2PqJhPqK5Rd5ksHX2rQUwFo7dxK5qK
	 hSgmmzDyXZN5QGLXn1u24yLEiXgXcIwV/WRFm6yHI44jGGwTEc5aGsQ8UBk7RINtIz
	 xk/jqPgkp485gBubiGKiSzl69DDtr/CTzc5BLJ+OFJpzWEBfct/QKy1+hH9qGfeRjV
	 F+WnuG5AkJ/yMmnodq8hRKh2k7XDVv2ljtfoavyp8oolWl6wsgUe04/7FoUF8qTdiH
	 b/KxZz2hWsyOg==
Subject: Re: [PATCH net v4 1/3] virtio_net: restore the MAC address on resume
From: netdev-bot+sashiko@kernel.org
To: yanhaishuang@cmss.chinamobile.com
Cc: mst@redhat.com, jasowangio@gmail.com, netdev@vger.kernel.org,
 eperezma@redhat.com, xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 kees@kernel.org, virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, bpf@vger.kernel.org
Date: Wed, 23 Dec 2026 15:01:08 +0000
Message-ID: <179803806839.179043.17301660680967950201@kernel.org>
In-Reply-To: <20261220130103.12506-2-yanhaishuang@cmss.chinamobile.com>
References: <20261220130103.12506-2-yanhaishuang@cmss.chinamobile.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] virtnet_restore_up() in drivers/net/virtio_net.c calls
  virtnet_send_mac_address(vi, vi->dev->dev_addr) and throws away the…

--

virtio_net: restore the MAC address on resume

Suspend resets the device, which brings back its default MAC address.
Before this patch, virtnet_restore() did not resend the user's address.
This patch splits a virtnet_send_mac_address() helper out of
virtnet_set_mac_address() and calls it from virtnet_restore_up() before
the queues are enabled.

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

[Severity: Medium]

What happens here if virtnet_send_mac_address() fails? Its return value
is dropped, and err only holds the result of virtnet_open().

With VIRTIO_NET_F_CTRL_MAC_ADDR, the helper returns -EINVAL when
VIRTIO_NET_CTRL_MAC_ADDR_SET fails. That happens when the device answers
with a status other than VIRTIO_NET_OK, or when the cvq is broken:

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

In that case the device keeps filtering on the default MAC it got back
from the reset, but vi->dev->dev_addr still holds the user's address.
virtnet_restore_up() then goes on to virtnet_open() and
netif_device_attach() and returns 0.

Would unicast frames sent to dev_addr still be dropped in that case?
That is the symptom this patch is meant to fix, and the dev_warn() would
be the only sign of it.

The other callers of this command handle the failure.
virtnet_set_mac_address() skips eth_commit_mac_addr_change(), so dev_addr
stays in sync with the device. virtnet_probe() fails the probe:

virtnet_probe() {
    ...
		if (!virtnet_send_command(vi, VIRTIO_NET_CTRL_MAC,
					  VIRTIO_NET_CTRL_MAC_ADDR_SET, &sg)) {
			pr_debug("virtio_net: setting MAC address failed\n");
			rtnl_unlock();
			err = -EINVAL;
			goto free_unregister_netdev;
		}
    ...
}

Failing the whole resume on this error may be worse. The restore steps
added later in the series, virtnet_restore_vlans() and
virtnet_restore_xdp(), also warn and continue. At the end of the series,
err in virtnet_restore_up() still holds only the virtnet_open() result.

Could the restore path reconcile dev_addr with the MAC the device is
actually using when the command fails, so the two don't silently drift
apart?

>  
> +	if (netif_running(vi->dev))
>  		err = virtnet_open(vi->dev);
> -		rtnl_unlock();
> -		if (err)
> -			goto err_destroy_pools;
> -	}
> +	rtnl_unlock();
> +	if (err)
> +		goto err_destroy_pools;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220130103.12506-1-yanhaishuang%40cmss.chinamobile.com

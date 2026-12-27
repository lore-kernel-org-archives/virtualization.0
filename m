Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365161;
	b=arvqO2U11HKhlDSsMwXhPvA/yAsuixjqXwf67b5TO96fzSS9QASzcg2COqeL9LVa0Jh3
	 9S7Lq64JJEO/fU5ZeOi5eyPOHQfKoIAkKBiEn0WtotjEzXXyh7tb2sv6WcZbcuWpjVIy9
	 j8Z85HkSN1kkIUETGtvJWyxnD9BHYeko/Y9dslPrvxK+ijftTK6C5gllG/qq3Jyv27Q0q
	 PVCfM25rk+VWk2DnDJuI1aT0EHL3qs5/iNhA/aJSUhKX8Kqfa0JfsYg1OKtzjAEL4Cbc8
	 N3M0tD+QV4BnqRG+Hx1feKxVtpb1rZwP8tte6eAecml8ZvTOHI/8BWd+g8cUufRuhPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365161;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mwj8hoyKRAgYkiszLp9DY5rz37xotzREc8yv7NEDqWM=;
	b=oq647D6sPOo89SqozANrrotAFe9CMdMaHkXS+MgLx0XF5tSM7DKRW+Ahfn6OFa3NvQDV
	 uLZKwuKjUX7nZw3qSQPjOHbmAzMW2JaeKT1MXglUi+NgcNPOJCSXm47NbAAkhGytw1oxc
	 mqA44oU6l8AxFQHa8BSCh6pQp+XU4oV7AldYzZk11hD72rVmMdT0UdKG06JsOpV6gphzp
	 aJZf+gh1YQdR/+Fc1iPADCoQ/qPQvHn6cm7Kse2JqimtS87D3l0C7j2uarMxj3TLbwhQC
	 KBRJnQhdR6HsvO3hK5Xr5gXrpFFw5/CuDGskhdeRc4LTRpT5V6NLpmg4ulT4jkAzZPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbRrA13h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6638B606A31A;
	Sun, 27 Dec 2026 09:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbRrA13h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 173551F000D9;
	Sun, 27 Dec 2026 09:52:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798365161;
	bh=mwj8hoyKRAgYkiszLp9DY5rz37xotzREc8yv7NEDqWM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EbRrA13hW9gA32eUOotyydeAUAjHVpfhD1Ek+BlEHuhXRXTFLsEy6EWBMM8Vk4Cl9
	 Kw/PF54J3hWSyK1aA44ib1oNMX7sFZL5GFtuqrsY9IG0o8MqaWW5j/6rLubEee5xpZ
	 H5jFJaWDneIkcFVUulhRojqoAytPPWq+uC6ixtoXSgUJRO+BurkB13tOVKj/mh9bAV
	 JjLmTNcP3U9MzvhSw5QXqkgo/jm5MGMvd6TxH0T9eZZJuPn+sSl00DnRHfB9PiaS5k
	 CVpAkevewG2dXZ1yPq68/2Jgj1baHq4oFwVrVoi5c6y/dHlwEScZrlaCmwrxDeHs9R
	 x1c36/tFNceFw==
Subject: Re: [PATCH net v5 1/3] virtio_net: restore the MAC address on resume
From: netdev-bot+sashiko@kernel.org
To: yanhaishuang@cmss.chinamobile.com
Cc: netdev@vger.kernel.org, mst@redhat.com, jasowangio@gmail.com,
 eperezma@redhat.com, xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, kees@kernel.org,
 virtualization@lists.linux.dev, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sun, 27 Dec 2026 09:52:39 +0000
Message-ID: <179836515963.179043.18397735439784973477@kernel.org>
In-Reply-To: <20261223093744.5708-2-yanhaishuang@cmss.chinamobile.com>
References: <20261223093744.5708-2-yanhaishuang@cmss.chinamobile.com>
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

Critical: 0 · High: 0 (2) · Medium: 1 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] virtnet_restore_up() discards the return value of
  virtnet_send_mac_address().

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but if
  virtnet_restore() fails, vi->rq, vi->sq and usually vi->ctrl are left…
- [High] This problem wasn't introduced by this patch, but
  virtnet_freeze_down() checks netif_running() before taking RTNL and…
- [Medium] This problem wasn't introduced by this patch, but on a
  VERSION_1 device without VIRTIO_NET_F_CTRL_MAC_ADDR,…

--

virtio_net: restore the MAC address on resume

This commit sends the interface's MAC address to the device again during
restore, because the reset done at suspend puts it back to the default. The
programming code is split out of virtnet_set_mac_address() into a new helper,
virtnet_send_mac_address(), which virtnet_restore_up() calls before the
queues are enabled.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 1cd64f9e12e74..cb336f9cc5b39 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -3667,45 +3667,54 @@ static bool virtnet_send_command(struct virtnet_info *vi, u8 class, u8 cmd,

[ ... ]

>  	} else if (virtio_has_feature(vdev, VIRTIO_NET_F_MAC) &&
>  		   !virtio_has_feature(vdev, VIRTIO_F_VERSION_1)) {
>  		unsigned int i;
>  
>  		/* Naturally, this has an atomicity problem. */
> -		for (i = 0; i < dev->addr_len; i++)
> +		for (i = 0; i < ETH_ALEN; i++)
>  			virtio_cwrite8(vdev,
>  				       offsetof(struct virtio_net_config, mac) +
> -				       i, addr->sa_data[i]);
> +				       i, addr[i]);
>  	}
>  
> +	return 0;
> +}

[Severity: Medium]
This isn't a bug introduced by this patch, but what happens here for a
VERSION_1 device that does not offer VIRTIO_NET_F_CTRL_MAC_ADDR?

Neither branch of virtnet_send_mac_address() in drivers/net/virtio_net.c runs
in that case, and the function returns 0. virtnet_set_mac_address() then
commits the new address:

	ret = virtnet_send_mac_address(vi, addr->sa_data);
	if (ret)
		goto out;

	eth_commit_mac_addr_change(dev, p);

The device was never told about the new dev->dev_addr.
virtnet_rx_mode_work() doesn't compensate, since it fills the unicast table
only from the secondary addresses:

	netdev_for_each_uc_addr(ha, dev)
		memcpy(&mac_data->macs[i++][0], ha->addr, ETH_ALEN);

Can a device that enforces its unicast filter then drop packets sent to the
new address? The code before this refactor had the same two conditions and
the same silent success.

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
Should virtnet_restore_up() in drivers/net/virtio_net.c check the return
value here?

virtnet_send_command() returns false if virtqueue_add_sgs() fails, if the
kick fails, or if the device doesn't answer VIRTIO_NET_OK. The helper then
returns -EINVAL, which is dropped, so the interface is still opened and
attached and restore reports success.

If VIRTIO_NET_CTRL_MAC_ADDR_SET fails after the reset, can the device keep
its default MAC address while dev->dev_addr holds the user's address? That
would leave unicast packets being dropped after resume, with only the
dev_warn() to show for it.

Nothing appears to retry later. virtnet_open() doesn't program the primary
address, and virtnet_rx_mode_work() sends only promisc, allmulti and the
secondary address table.

The other senders treat this failure as an error: virtnet_set_mac_address()
doesn't commit the address, and virtnet_probe() returns -EINVAL.

If continuing after a failure is intended, could a short comment at this call
say so?

> +
> +	if (netif_running(vi->dev))
>  		err = virtnet_open(vi->dev);

[Severity: High]
This is a pre-existing issue, but the suspend-side counterpart of this check,
virtnet_freeze_down() in drivers/net/virtio_net.c, still tests
netif_running() before taking RTNL:

	if (netif_running(vi->dev)) {
		rtnl_lock();
		virtnet_close(vi->dev);
		rtnl_unlock();
	}

Can a concurrent close make virtnet_close() run twice? Network namespace
cleanup runs on netns_wq, which isn't freezable, so it can overlap with
suspend:

freeze path                           netns cleanup
virtnet_freeze_down()                 default_device_exit_batch()
                                        rtnl_lock()
  netif_running() is true
  rtnl_lock() waits
                                        netif_close()
                                          __dev_close_many()
                                            virtnet_close()
                                        rtnl_unlock()
  virtnet_close()
    virtnet_disable_queue_pair()

The first napi_disable() leaves NAPIF_STATE_SCHED and NAPIF_STATE_NPSVC set,
and napi_disable_locked() in net/core/dev.c has no timeout:

	while (val & (NAPIF_STATE_SCHED | NAPIF_STATE_NPSVC)) {
		usleep_range(20, 200);
		val = READ_ONCE(n->state);
	}

Would the second call then never return, with RTNL held?

The opposite order also looks like a problem. virtnet_freeze_down() leaves
__LINK_STATE_START set after closing the device, and __dev_close_many() calls
ndo_stop even when the device is detached.

If the cleanup work closes the device after remove_vq_common() has run, does
virtnet_close() walk the already freed vi->rq and vi->sq?

Taking RTNL before the netif_running() check and holding it through
netif_device_detach() would close the first window. The second case would
also need virtnet_close() to skip a device that isn't present.

> -		rtnl_unlock();
> -		if (err)
> -			goto err_destroy_pools;
> -	}
> +	rtnl_unlock();
> +	if (err)
> +		goto err_destroy_pools;

[Severity: High]
This isn't a bug introduced by this patch, but what state is the device left
in when virtnet_restore_up() fails, here or earlier in init_vqs() or
virtnet_create_page_pools()?

virtnet_restore() in drivers/net/virtio_net.c just returns the error. The
netdev stays registered, with __LINK_STATE_START set if it was running, and
the driver stays bound.

virtnet_free_queues() has freed the queue arrays without clearing the
pointers:

	kfree(vi->rq);
	kfree(vi->sq);
	kfree(vi->ctrl);

If the interface was up and is then set down, does virtnet_close() use the
freed vi->sq and vi->rq?

__dev_close_many()
  virtnet_close()
    virtnet_disable_queue_pair(vi, i)

Device removal looks affected as well. virtnet_freeze() has already called
virtnet_cpu_notif_remove(), and virtnet_remove() calls it again
unconditionally:

virtnet_remove()
  virtnet_cpu_notif_remove()
    __cpuhp_state_remove_instance()
      hlist_del()

Can this second hlist_del() dereference the list poison left by the first
one? If execution got past that, remove_vq_common() would use the freed queue
arrays and free them again.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223093744.5708-1-yanhaishuang%40cmss.chinamobile.com

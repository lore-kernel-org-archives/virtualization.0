Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739335;
	b=gIK7x6niqDzWAOI4aVKmkwZdGIKRw+358RaQn6VZj1OoCbLfkk4Jetem3wo5yfUyoh1j
	 cXUSrmN8piJAdGRd0uDDqdUboxaD9Zl2rrSyNe92nBt51YdL87pHHJeOqws/4vVixZJu0
	 LIfDv43Gbgil4jCMF+2XLFF4yRR4Gi+DrdlTW6YQ0zUsAPRu7A5jcEYE9n91tHsdLeHej
	 VpVc02I2pGIe4sJ02xLFW7gp7zQ1S7mQDELgrCQWRM6Nd6Z0kNzz1kpDb0QRXc+lWMFbp
	 ia9RxCvmxQ2xbhmH8RgzFtIuAuw6Zd0E2d/GeTbjIxSv9YnxW03UYAlSnfN4g8tQ0uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739335;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=eQa33FNsFO04koBD/qOAOlZEUDcOfrYZKOqg/ZhkD40=;
	b=BH9S294GnOx3/8XuFefRiXgTY5SNOJV0Fomov9Fp0vNdoaJP/1k1rQ54nZCiRYe7zq/A
	 SEIt8VoHISOb1a2aKuK1JNPyQ00qHlcvH4gqcCYW4DP1toq0+wPW9LEloVGfXFF+4Cvg4
	 9q7+EVOPXVV7xmONIsHytaxL6XOyj8MAk4FwK0MVA0tNo0eaTMCaP+jVwt7Z/9Gr3HIIN
	 2sJnI9gXxbyGWKQb9ZcRjSP95n9h+6I1UKt4hFCIHzJUCYw5nzb2BkFT4D/69vKKwLsdR
	 n31SJQm2lVb9WUmBaoWh+zumbxQSEvulrWvxccotakxOAYqQJd7J36l02EGXQl9LQPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNTztUaK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D63606A31F;
	Thu, 31 Dec 2026 17:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNTztUaK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22F571F000C4;
	Thu, 31 Dec 2026 17:48:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798739335;
	bh=eQa33FNsFO04koBD/qOAOlZEUDcOfrYZKOqg/ZhkD40=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XNTztUaKmRc2Rm3jQRczVFeGSksLwLrvSQn2FKtgvLb9MfqJwEpnbI+6kePfAx0EH
	 rqng1/rMmUuUebe0Hi+v7EupHECSLTm5+Mfe5AuWzOo4EgvnzJzBqtTFqOtQgTmIP0
	 WhQcrDQKyHo2n64kCgH6jy4IDYUZ57IF8ud3KdC7cyoni4gYEzJlo+ZzFE/spxftz9
	 P08CEojTkKtpiqmSULx+nQG6RTnB6GsI4OB5NMx9pP1LfwPsR1OLcTmj+pk2Y1xQXN
	 HpiWUfYIAvETd4orLK6lL2UQLHxwBzEKtSZT0jvtCW+ZcIsQqglwO+TspA0JTMWjsI
	 X+B9HFBIrVnRg==
Subject: Re: [PATCH net v2 1/2] virtio_net: do not count XDP queues without
 VIRTIO_NET_F_MQ
From: netdev-bot+sashiko@kernel.org
To: omermetekaya0@gmail.com
Cc: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, xuanzhuo@linux.alibaba.com,
 sdf@fomichev.me, andrew@daynix.com, netdev@vger.kernel.org,
 virtualization@lists.linux.dev, bpf@vger.kernel.org,
 dust.li@linux.alibaba.com
Date: Thu, 31 Dec 2026 17:48:53 +0000
Message-ID: <179873933368.2435140.3445262392850234482@kernel.org>
In-Reply-To: <20261229175058.577998-2-omermetekaya0@gmail.com>
References: <20261229175058.577998-2-omermetekaya0@gmail.com>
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

New issues:
- [Low] Without VIRTIO_NET_F_MQ, the changed netdev_warn_once() in
  virtnet_xdp_set() prints max_qp, which equals the current queue count,…

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but at this
  commit virtnet_xdp_get_sq() can index past vi->sq[] and dev->_tx[] on…
- [High] This problem wasn't introduced by this patch, but on a device
  with VIRTIO_NET_F_RSS and without VIRTIO_NET_F_MQ, curr_queue_pairs…
- [Medium] This problem wasn't introduced by this patch, but
  virtnet_set_channels() misreads the same silent no-op that the patch…
- [Medium] This problem wasn't introduced by this patch, but
  virtnet_xdp_set() ignores the return value of…

--

virtio_net: do not count XDP queues without VIRTIO_NET_F_MQ

This patch makes virtnet_xdp_set() share the regular send queues when the
device does not have VIRTIO_NET_F_MQ, because virtnet_set_queues() cannot
change the queue count in that case. Previously xdp_queue_pairs was still set,
so regular send queues were treated as XDP queues and could stall.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 5eef2c3159638..8c805c1f3f71c 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

[ ... ]

> @@ -6140,10 +6140,14 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
>  	if (prog)
>  		xdp_qp = nr_cpu_ids;
>  
> +	/* virtnet_set_queues() cannot add queues without VIRTIO_NET_F_MQ */

[Severity: Medium]
This isn't a bug introduced by this patch, but does virtnet_set_channels() in
drivers/net/virtio_net.c need similar handling?

On a device with VIRTIO_NET_F_RSS and without VIRTIO_NET_F_MQ,
virtnet_set_queues() returns 0 without sending a command or changing
curr_queue_pairs:

	if (!vi->has_cvq || !virtio_has_feature(vi->vdev, VIRTIO_NET_F_MQ))
		return 0;

virtnet_set_channels() takes that as success and publishes the requested
count:

	err = virtnet_set_queues(vi, queue_pairs);
	...
	netif_set_real_num_tx_queues(dev, queue_pairs);
	netif_set_real_num_rx_queues(dev, queue_pairs);

With 8 queue pairs and 2 CPUs, "ethtool -L <dev> combined 8" passes the range
check, since virtnet_get_channels() reports max_combined as
vi->max_queue_pairs. real_num_tx_queues becomes 8, while curr_queue_pairs and
the device stay at 2, and "ethtool -l" still reports 2.

Can packets steered to send queues 2..7 then stall? The comment in
include/uapi/linux/virtio_net.h says the device will not read from transmit
virtqueues other than those specified.

With CONFIG_XPS, virtnet_set_affinity() maps the online CPUs only to queues
below curr_queue_pairs, so reaching the other queues would take explicit
steering such as a user-written XPS map or a tc queue mapping. The false
success and the mismatched counts do not depend on that.

> +	max_qp = virtio_has_feature(vi->vdev, VIRTIO_NET_F_MQ) ?
> +		 vi->max_queue_pairs : curr_qp;

[Severity: High]
This is a pre-existing issue, but can curr_qp be larger than the number of
queue pairs the device has actually enabled here?

There seem to be two ways to get there in drivers/net/virtio_net.c with
VIRTIO_NET_F_RSS and without VIRTIO_NET_F_MQ.

The first is suspend and resume. The device is reset on freeze, and nothing
on the restore path resends the RSS configuration:

virtnet_freeze()
  remove_vq_common()
    virtio_reset_device()

virtnet_restore()
  virtnet_restore_up()		<- sends no RSS command
  virtnet_set_queues(vi, vi->curr_queue_pairs)
    returns 0 at the missing VIRTIO_NET_F_MQ check

The RSS table, key and max_tx_vq are then never reprogrammed, while
curr_queue_pairs keeps its old value.

The second is a failed RSS command in virtnet_probe():

	if (!virtnet_commit_rss_command(vi)) {
		dev_warn(&vdev->dev, "RSS disabled because committing failed.\n");
		dev->hw_features &= ~NETIF_F_RXHASH;
		vi->has_rss_hash_report = false;
		vi->has_rss = false;
	}

has_rss is cleared, but curr_queue_pairs and the real queue counts keep their
multiqueue values, and the virtnet_set_queues() call that follows does
nothing.

In both cases, can regular TX stall on the queues above the first?
virtnet_set_affinity() maps the online CPUs across queues
0..curr_queue_pairs-1 through XPS, so with 2 CPUs normal traffic from the
second CPU goes to queue 1. The shared XDP path selected by this patch also
spreads packets with cpu % curr_queue_pairs.

virtnet_tx_timeout() only counts and logs the timeout, so the driver would
not recover by itself. This comes from reading the code and was not
reproduced.

Could the RSS configuration be resent on restore when has_rss is set, and
could probe fall back to one queue pair when the initial RSS command fails
without VIRTIO_NET_F_MQ?

> +
>  	/* XDP requires extra queues for XDP_TX */
> -	if (curr_qp + xdp_qp > vi->max_queue_pairs) {
> +	if (curr_qp + xdp_qp > max_qp) {
>  		netdev_warn_once(dev, "XDP request %i queues but max is %i. XDP_TX and XDP_REDIRECT will operate in a slower locked tx mode.\n",
> -				 curr_qp + xdp_qp, vi->max_queue_pairs);
> +				 curr_qp + xdp_qp, max_qp);

[Severity: Low]
Is this warning in virtnet_xdp_set() (drivers/net/virtio_net.c) misleading
when VIRTIO_NET_F_MQ is missing? In that case max_qp is just the current queue
count.

With mq=off,rss=on, 8 queue pairs and 2 CPUs, attaching an XDP program logs
"XDP request 4 queues but max is 2", while virtnet_get_channels() reports a
combined maximum of 8 for the same device:

	channels->max_combined = vi->max_queue_pairs;

Could the message mention that VIRTIO_NET_F_MQ is missing?

>  		xdp_qp = 0;

[Severity: Critical]
This isn't a bug introduced by this patch, but at this commit can
virtnet_xdp_get_sq() in drivers/net/virtio_net.c index past the end of
vi->sq[] and dev->_tx[] after this fallback is taken on a device that does
have VIRTIO_NET_F_MQ?

The macro decides whether dedicated XDP queues exist from curr_queue_pairs
alone:

	if (v->curr_queue_pairs > nr_cpu_ids) {
		qp = v->curr_queue_pairs - v->xdp_queue_pairs;
		qp += cpu;

With max_queue_pairs = 4 and nr_cpu_ids = 2:

ethtool -L <dev> combined 4
  curr_queue_pairs = 4

attach an XDP program
  4 + 2 > 4, so xdp_qp = 0 and xdp_queue_pairs = 0

XDP_TX or redirect to this device
  4 > 2, so qp = 4 - 0 + cpu, which is 4 or 5

vi->sq is allocated with max_queue_pairs entries, so index 4 or 5 is outside
the array. The send queue is then used without the tx lock, including writes
to its stats and sg table.

The later patch in this series, "virtio_net: fix out-of-bounds send queue
index for XDP", resolves this by testing v->xdp_queue_pairs in both
virtnet_xdp_get_sq() and virtnet_xdp_put_sq().

>  	}
>  

[Severity: Medium]
This is a pre-existing issue, but further down in virtnet_xdp_set()
(drivers/net/virtio_net.c), should the return value of
netif_set_real_num_rx_queues() be checked?

	err = virtnet_set_queues(vi, curr_qp + xdp_qp);
	if (err)
		goto err;
	netif_set_real_num_rx_queues(dev, curr_qp + xdp_qp);
	vi->xdp_queue_pairs = xdp_qp;

On a device with VIRTIO_NET_F_MQ and spare queues, virtnet_set_queues() can
raise curr_queue_pairs successfully, and registering the additional RX queue
kobjects can then fail, for example on a memory allocation failure:

netif_set_real_num_rx_queues()
  net_rx_queue_update_kobjects()
    rx_queue_add_kobject()	<- returns an error

netif_set_real_num_rx_queues() then returns before updating
dev->real_num_rx_queues. virtnet_xdp_set() still records the new
xdp_queue_pairs, installs the program and returns success.

Does that leave the driver and the networking core with different RX queue
counts?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229175058.577998-1-omermetekaya0%40gmail.com

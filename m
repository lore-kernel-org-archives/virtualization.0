Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365163;
	b=a/vkSWlXTCqCAaC44f7D1WIo9v3eh7JQwtmcZhLVDfSU5q3rayXsHGleVeUZf/SmApZn
	 iA+uaTeeUh21PnoNJuUuArGro3KIKB3UYvLPahhgjshb7ILmjX4mc96UhfXUlp2N5/EJy
	 /D8xonCeA6YFqgx9ULEAR2welk7oqZlOARdmys7BLs/mLadbY5rWsMwMleU2OlX1NoyvF
	 UnHtgzWy3l7AS5q6C/9hyBhYcfJWO/Rc4qKLcEIQlFNZtz/S6tD0bdGH8dwyctw6h9LQj
	 wxW+BwNYasyKdiKYPNwIy95aSkNbaugx2x31sH2pa7+bLzCJUZVQOddBpVk3xVJobjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365163;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8V3nhZgFqalEYP2WnQZmUNy3gTX7icpN5JggJacDfL8=;
	b=jv5XWxoW8i1GUhZZCh8PtWJc0QbGLc6F+Md1aFalBtjKgniX4GGPJW86+Q1aab/C8INl
	 JLj/T3t39X0kDjhiR7lpAeq5Q7Ljlu+GbABeYUcKgHJ50oRrTyx4zew96rFVynRRi8Vae
	 Y+wiVZMt59HGnBi1YxUJfxK81rs9KVputk0c5xIQuWp4PrOAiJG3pVKM5lybcrP/htwGC
	 vlZt+zXWetGN2GZp75ZJOB6GQLkLD2w3aOvv/0n8QWITSGYdjIvLnEVrx2RsDkC7nWM2T
	 g3/DSUn3cPWe7WoEESUhvss66MTBJWc16uf5YEKfy+MMosIgn3XjaDTgvFiZA9qYpAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMnpvOqW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C59606A33B;
	Sun, 27 Dec 2026 09:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMnpvOqW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8ACD1F000D9;
	Sun, 27 Dec 2026 09:52:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798365162;
	bh=8V3nhZgFqalEYP2WnQZmUNy3gTX7icpN5JggJacDfL8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TMnpvOqWis1rN0+H706DgDmbKIwVKBA93Ci8+V4fhXCsSAnfuTp97932SziCxmdge
	 CfGGnwK4/+8PwrvgMSmvxbDWJTbb8sx+A5RrtYEE53OBpq2RaN2EhlwfegoYzZMSJH
	 PwoRJRp/3OquaKTzo8klmDQG52YlGPPLqdXboO11rNavrC4IkcMYx22WeqT3hQi4BS
	 cTcofzccnUpYjZ2oRikeHRMe2JbHSyUnRCkzX1yVBWe8CfjalCSJF/46mL6FMlTFUM
	 tC3RZwiVWkMhRw/q4S/F/haa26dZxt3j2OqAolALtq/emRnlyruFfLgOaUldJ7WO14
	 ldEaASzufEh5w==
Subject:
 Re: [PATCH net v5 2/3] virtio_net: restore the VLAN filter table on resume
From: netdev-bot+sashiko@kernel.org
To: yanhaishuang@cmss.chinamobile.com
Cc: netdev@vger.kernel.org, mst@redhat.com, jasowangio@gmail.com,
 eperezma@redhat.com, xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, kees@kernel.org,
 virtualization@lists.linux.dev, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sun, 27 Dec 2026 09:52:41 +0000
Message-ID: <179836516122.179043.8741168770396100068@kernel.org>
In-Reply-To: <20261223093744.5708-3-yanhaishuang@cmss.chinamobile.com>
References: <20261223093744.5708-3-yanhaishuang@cmss.chinamobile.com>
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

- [Low] The comment on the new active_vlans field in struct virtnet_info
  (drivers/net/virtio_net.c) says it holds the "VLAN IDs in the device…
- [Low] The active_vlans bitmap can keep a VLAN ID the core has already
  deleted, and virtnet_restore_vlans() in drivers/net/virtio_net.c then…
- [Low] virtio_net: unratelimited netdev_warn() in
  virtnet_restore_vlans() loop
- [Low] virtio_net: split __free(kfree) init for _vid in
  virtnet_restore_vlans()

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but a failed
  virtnet_restore_up() in drivers/net/virtio_net.c leaves vi->rq, vi->sq…
- [Medium] This problem wasn't introduced by this patch, but
  virtnet_vlan_rx_add_vid() and virtnet_vlan_rx_kill_vid() in…

--

virtio_net: restore the VLAN filter table on resume

Suspend resets the device and empties its VLAN filter table, so tagged
packets are dropped after resume once promiscuous mode is off. This commit
tracks the VLAN IDs added through ndo_vlan_rx_add_vid() in a bitmap allocated
at probe. virtnet_restore_up() then adds them to the device again before the
queues are enabled.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index cb336f9cc5b39..3885eb95dc661 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -473,6 +473,9 @@ struct virtnet_info {
>  
>  	struct virtio_net_rss_config_hdr *rss_hdr;
>  
> +	/* VLAN IDs in the device filter table, added again after a reset */
> +	unsigned long *active_vlans;
> +

[Severity: Low]
This isn't a runtime bug, but does the comment on active_vlans in struct
virtnet_info match what the bitmap holds? It looks like the bitmap tracks the
IDs requested by the stack rather than the contents of the device table.

virtnet_vlan_rx_add_vid() sets the bit even when VIRTIO_NET_CTRL_VLAN_ADD
failed:

	dev_warn(&dev->dev, "Failed to add VLAN ID %d.\n", vid);
	set_bit(vid, vi->active_vlans);

virtnet_vlan_rx_kill_vid() clears the bit before the allocation and before
VIRTIO_NET_CTRL_VLAN_DEL. Either of those can fail and leave the ID in the
device.

If the behaviour is intended, could the comment say something like "VLAN IDs
requested by the stack, re-added to the device filter table after a reset"?

>  	/* Must be last as it ends in a flexible-array member. */
>  	TRAILING_OVERLAP(struct virtio_net_rss_config_trailer, rss_trailer, hash_key_data,
>  		u8 rss_hash_key_data[NETDEV_RSS_KEY_LEN];
> @@ -3996,6 +3999,7 @@ static int virtnet_vlan_rx_add_vid(struct net_device *dev,
>  	if (!virtnet_send_command(vi, VIRTIO_NET_CTRL_VLAN,
>  				  VIRTIO_NET_CTRL_VLAN_ADD, &sg))
>  		dev_warn(&dev->dev, "Failed to add VLAN ID %d.\n", vid);
> +	set_bit(vid, vi->active_vlans);
>  	return 0;
>  }

[Severity: Medium]
This is a pre-existing issue and wasn't introduced by this patch, but should
virtnet_vlan_rx_add_vid() and virtnet_vlan_rx_kill_vid() in
drivers/net/virtio_net.c return an error when virtnet_send_command() fails?

virtnet_send_command() returns false when the command can't be queued or when
the device answers with a status other than VIRTIO_NET_OK. Both callbacks
only warn in that case and then return 0.

After a failed VIRTIO_NET_CTRL_VLAN_ADD, __vlan_vid_add() in
net/8021q/vlan_core.c keeps the ID as if it had been programmed. A later
vlan_vid_add() for the same ID doesn't retry the device, it only does:

	vid_info->refcount++;

Can tagged traffic for that ID then be dropped even though the configuration
call succeeded?

In the other direction, after a failed VIRTIO_NET_CTRL_VLAN_DEL the device
can keep an entry that the stack considers removed.

[ ... ]

> @@ -5807,6 +5813,33 @@ static void virtnet_freeze_down(struct virtio_device *vdev)
>  
>  static int init_vqs(struct virtnet_info *vi);
>  
> +static void virtnet_restore_vlans(struct virtnet_info *vi)
> +{

[ ... ]

> +	for_each_set_bit(vid, vi->active_vlans, VLAN_N_VID) {
> +		*_vid = cpu_to_virtio16(vi->vdev, vid);
> +		if (virtnet_send_command(vi, VIRTIO_NET_CTRL_VLAN,
> +					 VIRTIO_NET_CTRL_VLAN_ADD, &sg))
> +			continue;

[Severity: Low]
Can this loop in virtnet_restore_vlans() (drivers/net/virtio_net.c) add back
a VLAN ID that the core has already deleted?

After virtnet_freeze_down() calls netif_device_detach(), a VLAN deletion no
longer reaches the driver:

net/8021q/vlan_core.c:vlan_kill_rx_filter_info() {
	...
	if (netif_device_present(dev))
		return dev->netdev_ops->ndo_vlan_rx_kill_vid(dev, proto, vid);
	else
		return -ENODEV;
}

__vlan_vid_del() only warns about that error and then frees the vid_info. The
clear_bit() in virtnet_vlan_rx_kill_vid() never runs, and the core has no
reason to issue another kill for that ID.

The stale ID would then be programmed on this resume and on every later one,
until the same ID is added and removed again while the device is present.

One way to get there seems to be a container exiting around suspend, with its
VLAN device on top of a virtio_net device in another netns. The cleanup runs
from netns_wq, which isn't freezable:

cleanup_net()
  default_device_exit_batch()
    unregister_vlan_dev()
      vlan_vid_del(real_dev)

The patch "virtio_net: keep the XDP program across suspend" in this series
moves netif_device_attach() under rtnl_lock(). That closes the smaller window
inside virtnet_restore_up(), but the window between detach and restore
appears to remain.

Would it make sense to check the bitmap against the core list with
vlan_for_each() here, since this already runs under rtnl_lock()?

[ ... ]

>  static int virtnet_restore_up(struct virtio_device *vdev)
>  {
>  	struct virtnet_info *vi = vdev->priv;
> @@ -5825,6 +5858,7 @@ static int virtnet_restore_up(struct virtio_device *vdev)
>  	rtnl_lock();
>  
>  	virtnet_send_mac_address(vi, vi->dev->dev_addr);
> +	virtnet_restore_vlans(vi);
>  
>  	if (netif_running(vi->dev))
>  		err = virtnet_open(vi->dev);

[Severity: High]
This isn't a bug introduced by this patch, but can a failed
virtnet_restore_up() in drivers/net/virtio_net.c lead to a use-after-free and
double free of vi->rq, vi->sq and vi->ctrl?

If virtnet_create_page_pools() or virtnet_open() fails, the err_del_vqs and
err_destroy_pools paths call virtnet_del_vqs()->virtnet_free_queues(). A
virtnet_find_vqs() failure inside init_vqs() also ends up in
virtnet_free_queues(), which frees the pointers without clearing them:

	kfree(vi->rq);
	kfree(vi->sq);
	kfree(vi->ctrl);

The driver stays bound and the netdev stays registered after the failed
resume. A later unbind or hot-unplug through virtnet_remove(), or another
suspend through virtnet_freeze(), then reaches:

remove_vq_common()
  free_unused_bufs()
    reads vi->sq[i].vq and vi->rq[i].vq from freed memory
  virtnet_del_vqs()
    virtnet_free_queues()
      frees vi->rq, vi->sq and vi->ctrl again

If the interface was up, virtnet_close() also walks the freed arrays before
that.

The patch "virtio_net: keep the XDP program across suspend" in this series
only deals with the XDP program after a failed restore, so this appears to
remain at the end of the series.

Could the pointers be cleared in virtnet_free_queues(), with the teardown
paths skipping the queue handling when the queues are already gone?

[ ... ]

> @@ -5807,6 +5813,33 @@ static void virtnet_freeze_down(struct virtio_device *vdev)
>  
>  static int init_vqs(struct virtnet_info *vi);
>  
> +static void virtnet_restore_vlans(struct virtnet_info *vi)
> +{
> +	__virtio16 *_vid __free(kfree) = NULL;
> +	struct scatterlist sg;
> +	unsigned int vid;
> +
> +	if (!vi->active_vlans || bitmap_empty(vi->active_vlans, VLAN_N_VID))
> +		return;
> +
> +	_vid = kzalloc_obj(*_vid);
> +	if (!_vid) {
> +		netdev_warn(vi->dev, "Failed to restore the VLAN filter table\n");
> +		return;
> +	}
> +	sg_init_one(&sg, _vid, sizeof(*_vid));
> +
> +	for_each_set_bit(vid, vi->active_vlans, VLAN_N_VID) {
> +		*_vid = cpu_to_virtio16(vi->vdev, vid);
> +		if (virtnet_send_command(vi, VIRTIO_NET_CTRL_VLAN,
> +					 VIRTIO_NET_CTRL_VLAN_ADD, &sg))
> +			continue;
> +		netdev_warn(vi->dev, "Failed to restore VLAN ID %u\n", vid);
> +		if (virtqueue_is_broken(vi->cvq))
> +			break;
> +	}
> +}
> +
>  static int virtnet_restore_up(struct virtio_device *vdev)
>  {
>  	struct virtnet_info *vi = vdev->priv;

[Severity: Low]
This isn't a runtime bug, but could _vid in virtnet_restore_vlans() be
declared and initialized in a single statement?

The function declares _vid with __free(kfree) = NULL at the top and only
assigns it from kzalloc_obj() after the early return for an empty
bitmap. The guidance in include/linux/cleanup.h recommends defining and
initializing __free() variables together. Cleanup runs in reverse order
of definition, so splitting the two makes ordering mistakes easier to
introduce when a guard() or another __free() variable is added later.

The current code is safe, since kfree() of a NULL _vid is a no-op and
there is no other scope-based cleanup in the function. As this is a new
function, though, it could follow the convention from the start by
moving the declaration below the early return:

	if (!vi->active_vlans || bitmap_empty(vi->active_vlans, VLAN_N_VID))
		return;

	__virtio16 *_vid __free(kfree) = kzalloc_obj(*_vid);
	if (!_vid) {

The existing virtnet_vlan_rx_add_vid() and virtnet_vlan_rx_kill_vid()
use the same split form, so was this done on purpose to match them?

[Severity: Low]
Can this loop flood the kernel log during resume? virtnet_restore_vlans()
calls netdev_warn() for every VLAN ID that fails, and it only stops early
when virtqueue_is_broken(vi->cvq) is true.

virtnet_send_command() also returns false when the device simply rejects
the command, because virtnet_send_command_reply() ends with:

	ok = vi->ctrl->status == VIRTIO_NET_OK;
	mutex_unlock(&vi->cvq_lock);
	return ok;

A VIRTIO_NET_ERR answer doesn't mark the control queue as broken, so the
loop carries on through the remaining IDs. With a large VLAN trunk and a
backend that rejects the filter updates, that could be up to VLAN_N_VID
(4096) messages, all printed with rtnl_lock() held. On a slow serial
console this could noticeably stall resume.

virtnet_vlan_rx_add_vid() also sets the bit in vi->active_vlans when the
initial VIRTIO_NET_CTRL_VLAN_ADD was rejected. A backend with a limited
filter table could therefore trigger these warnings on every resume.

This needs many configured VLANs and a rejecting device, so it is an edge
case. Would it make sense to count the failures and print one summary
after the loop, or to ratelimit the message if the individual IDs are
useful?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223093744.5708-1-yanhaishuang%40cmss.chinamobile.com

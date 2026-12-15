Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323188;
	b=hJq4j+GNVfyJARJXsJ606PYxehGpEqepepJ8ZZO2CkUjrpYFrTQrpjJpE0r8htRjpOPM
	 +WBJOsnRE8sS5OxmEulbRdouKnea5qZ+yQtHA9VyV56W716n8LR+zNyOC3ftD5OkJr0kc
	 vNH1CX0JGhrClDbwNCr1GQuj470E7LLufeO3MEuKG2qzLVol2jzxcZM2//TklaASpYzph
	 A3Mk/uwdmypwZV0uT1062WC0Cf6wtTQKAOTkA5WAzC7Ju08LXN+j4FifbMuABtpDkjmD8
	 vd+DIsrDz1QeFBkoH+sxAo3JqTtTkTBfLFN8qST86KfmeHib7nxOkjLiCN6Ez1Km/2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323188;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d9L+xt3ShhGix0oUpysaU1IxNekAAt3SF4NNoKQh9CM=;
	b=QJeg+cJry9tt1cIiFoFXLqpsZzIIPpareoog+QZVSD2/IvQATB1ncdzQeDb0opsn2K/9
	 M6dmzlnS/vh5lIsEIAPkLWV4s4hHbc6hcN45JR3i6fQPGlUgvq9v9RgdXHFrOgbFQisvo
	 deUEZrCAgYxbWAAMZX6lg9Rkf+y8/tACdh26p4cfRyJx2JhF65X9vkvbOaolytV7UzzTu
	 7o7soumUPMJ82pKrAjbawSIp80EMOX2xZnSwMRBtNaLP21S3QtTmmgrqNhvZEt68pOUkc
	 mXX6gS8dqqLJ0ZshJxfHaOWWvBtIxLJo7N1jayaUR5uKYMDR8lTbbGYs3mgT+j8TNZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCOZp6Tm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB12F606A31D;
	Tue, 15 Dec 2026 08:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCOZp6Tm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B1541F00936;
	Tue, 15 Dec 2026 08:26:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797323187;
	bh=d9L+xt3ShhGix0oUpysaU1IxNekAAt3SF4NNoKQh9CM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SCOZp6TmaS9GsYcs0M0X2RShgF9VfmGrVX/YCIkYJPxg/rSg3o64H1FX99W1eC3EK
	 QovsmIiWSof+QWu72j6u5U6ugVbbekajYTUoqqEr2M72QLnEByHsOUSg3nyWx83eyV
	 TgujFxdTlTIPPZ2xnB99GHNNxctlO9B5F9+dBHAmNCuAPq8SgYvHzPvVnyQOrQRG9A
	 RQYB+meX0loclonsxqM0lXn8C4/nalVmntm6Emu84iWnmvM1aBK+UHhCE2glOBejU9
	 u0o7dGTp4uK2/JSVH2dBDQ3VKFRj3l9TJDafLt4yrf9CKHk0RQw9WTHRjRh8hy9ttH
	 ZDiJnV37VcjdQ==
Message-ID: <sashiko-outbox-270201@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 2/3] virtio_net: restore the VLAN filter table on
 resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, bpf@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261214082314.15115-3-yanhaishuang@cmss.chinamobile.com>
References: <20261214082314.15115-1-yanhaishuang@cmss.chinamobile.com>
 <20261214082314.15115-3-yanhaishuang@cmss.chinamobile.com>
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
Date: Tue, 15 Dec 2026 08:26:25 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] virtio_net: virtnet_restore_vlans() ignores CVQ failures and
  keeps looping
- [Medium] virtio_net: active_vlans keeps stale VIDs deleted while
  netdev is detached
- [Medium] virtio_net: active_vlans placement splits hot RX/TX fields
  across cachelines
--

commit 17b2d8bacb6fb2f90ead888356f15b5736269540
Author: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>

virtio_net: restore the VLAN filter table on resume

This commit records configured VLAN IDs in a bitmap inside struct virtnet_i=
nfo
and replays them via virtnet_restore_vlans() during virtnet_restore_up().

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index cb336f9cc5b39..2e854fd7f8b74 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -401,6 +401,9 @@ struct virtnet_info {
>  	/* xdp_queue_pairs may be 0, when xdp is already loaded. So add this. */
>  	bool xdp_enabled;
> =20
> +	/* VLAN IDs in the device filter table, added again after a reset */
> +	unsigned long active_vlans[BITS_TO_LONGS(VLAN_N_VID)];
> +
>  	/* I like... big packets and I cannot lie! */
>  	bool big_packets;

[Severity: Medium]
Does placing the 512-byte active_vlans bitmap here split hot RX fields acro=
ss
cachelines and introduce false sharing with cvq_lock?

Because struct virtnet_info is cacheline-aligned in net_device::priv, this
pushes big_packets and big_packets_num_skbfrags into cacheline 8, and moves
mergeable_rx_bufs and has_rss_hash_report out of read-mostly cacheline 0 in=
to
cacheline 9 alongside cvq_lock, which RX DIM and CVQ commands dirty at
runtime.  Moving active_vlans to the cold control-plane area near the end of
struct virtnet_info (before rss_hdr and the trailing TRAILING_OVERLAP membe=
r)
would keep the hot-path fields together and avoid the extra padding.

[ ... ]

> @@ -5807,6 +5813,18 @@ static void virtnet_freeze_down(struct virtio_devi=
ce *vdev)
> =20
>  static int init_vqs(struct virtnet_info *vi);
> =20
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

[Severity: Medium]
Can this error check ever trigger when the control virtqueue fails?

virtnet_vlan_rx_add_vid() only returns non-zero when kzalloc_obj() fails;
when virtnet_send_command() fails (for example if the CVQ is broken or the
device rejects VIRTIO_NET_CTRL_VLAN_ADD), it logs a warning and returns 0.
On a resume with many configured VLANs, virtnet_restore_vlans() will keep
looping up to 4096 times, repeating heap allocations, doomed CVQ submission=
s,
and unratelimited warnings.

In addition, virtnet_vlan_rx_add_vid() unconditionally sets the bit in
vi->active_vlans even when the device rejects the command, and
virtnet_restore_vlans() drops the -ENOMEM error instead of propagating it to
virtnet_restore_up().  Using a helper that allocates the __virtio16 buffer
once outside the loop and returns an error on virtnet_send_command() failure
would handle all three cleanly.

[ ... ]

> @@ -5825,6 +5843,7 @@ static int virtnet_restore_up(struct virtio_device =
*vdev)
>  	rtnl_lock();
> =20
>  	virtnet_send_mac_address(vi, vi->dev->dev_addr);
> +	virtnet_restore_vlans(vi);
> =20
>  	if (netif_running(vi->dev))
>  		err =3D virtnet_open(vi->dev);

[Severity: Medium]
Can vi->active_vlans permanently retain deleted VLAN IDs when a VLAN is
removed while the device is detached?

virtnet_freeze_down() detaches the netdev, and virtnet_restore_up() drops
rtnl_lock() before calling netif_device_attach():

CPU0                           CPU1
virtnet_restore_up()
  rtnl_lock()
  virtnet_restore_vlans(vi)
  ...
  rtnl_unlock()
                               __vlan_vid_del()
                                 vlan_kill_rx_filter_info()
                                   !netif_device_present() -> -ENODEV
                                 list_del(&vid_info->list)  <-- stale bit
  netif_device_attach(vi->dev)

Because vlan_kill_rx_filter_info() skips ndo_vlan_rx_kill_vid() when
!netif_device_present(dev), while __vlan_vid_del() still deletes vid_info,
clear_bit(vid, vi->active_vlans) in virtnet_vlan_rx_kill_vid() never runs.
The deleted VID remains set in vi->active_vlans and stays programmed in (or
is reprogrammed into on the next resume) the device filter table, letting
tagged packets for deleted VLANs pass hardware filtering into guest RX
queues.  The same desync happens if a VLAN is deleted while the device is
frozen or left detached after a failed restore.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214082314.1511=
5-1-yanhaishuang@cmss.chinamobile.com?part=3D2

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438382;
	b=YC5213Sqgj9ONNE1TRka+R+tQZNzBmLlLVsV8Y3Ls2PRVc1QMDzXysD1Scg//oAMGXqO
	 kDbGgbEu5FZebvgVCUcwwEvVZBBUOK6u4xIgevOwV1pYlJWGGf88fxu1p0BlOGv6BkWg5
	 Xv/np4gyrQ8qRt6CpZyNdKmEHTK1euJzMsptKLiG+TIeUIEwapGIdVeLU4wz6Mp4wnME6
	 RLI53ITf7Y+V/QYifqlz5EeelKPABCh/qIRlaG5eQZTXh6CBpWz5OhaNLep126F7LTSYd
	 f2nU/zaNnPt6IKRgZQRLF90Ge/kw8DrO/K/UgRQ27wlQozYKzvRTNQ1sky2SET2PeDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438382;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=if6LcO/mdYAHAYdBjAgTRtptyoZvI9TDlTYyu5vUGaE=;
	b=wK1VzNSn6O6z439O/1QQqFzmuWucwKPzuNHUL+qHHlORm+8RoaRhLb0l+g8I2qknwNkd
	 Wm/Z7263AP8y5b+QmaQcry0nDeuB6zZb4qwdIqnc+FEjSBX/JbgUBtPqU3M5SZHecBILW
	 +rxQ6GMzZtWnhnjtU8NWnuMmp0Ss3KCdARJ8TCEzEq5Sp5bxd1rGmXibsLZrCiKCPdRaY
	 KhwVbVnk3IcUEI1lbyMpZ0uc0wPXDNbvToIusJss4KJ+Sh0UAJSXtjn6A7/NP5x+eX5wA
	 zym+SD3PgamFvQz33CrHjfbXKlQfv7N1P35l/OplWTznz6otPRQ0ZJ6FtsHjmn/BXvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mk9+MjIR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C43B606A31F
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 06:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mk9+MjIR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E6BE1F000DA;
	Mon, 28 Dec 2026 06:13:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798438381;
	bh=if6LcO/mdYAHAYdBjAgTRtptyoZvI9TDlTYyu5vUGaE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mk9+MjIRjDknQers95fIrL/rRZYEPvybhVSa0WV48bpgtxmtPcGRPNitC4fgUkxnR
	 ZN9OVoZP/LBbczcQwG7hbew8It6+7lv9/QIjHFW3p8Mp6/i7JeXbGMVit3aSujrmy4
	 R6Kjcd3ZjfXZrv8hStUj7ct2o9e2ZEt7j/IfRYeZ7UCQYRQN2VAGWr/JATFbRJ+HhB
	 Bd4OFKUMvKxe8K/WAmJfwd4En/+tipEtPxdor6gE5YAfWjn3FucQdR40MgijSgQ2cj
	 Q2Q7elXlA8wucI8Z2pOJ51LilBZYZyInvziaMHg2KC7RbPmyB2W09VfF5/tYmXsJsb
	 pCgWLBoMsgpYw==
Message-ID: <sashiko-outbox-290052@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3] virtio_net: fix teardown and queue access after
 a failed restore
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiaming Fan" <fan.jiaming@hotmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <OS3PR01MB1025190F862B9F9BF43E20297E723A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
References: <OS3PR01MB1025190F862B9F9BF43E20297E723A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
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
Date: Mon, 28 Dec 2026 06:12:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] virtio_net: raw pointer guards and post-kfree NULLing bypass
  detached flag
--

commit f3059fddcd352a9e1b34d1c17b3dbe21d70d80d1
Author: Jiaming Fan <fan.jiaming@hotmail.com>

virtio_net: fix teardown and queue access after a failed restore

This commit guards queue accesses, teardown, and close paths when the
virtio-net device is detached after a failed restore, and moves
detach/attach under rtnl_lock().

Link: https://lore.kernel.org/all/20261211042721.28865-1-physicalmtea@gmail=
.com/

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 5eef2c3159638..a4227c40a91ae 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

[ ... ]

> @@ -6416,6 +6456,9 @@ static void virtnet_free_queues(struct virtnet_info=
 *vi)
>  	kfree(vi->rq);
>  	kfree(vi->sq);
>  	kfree(vi->ctrl);
> +	vi->rq =3D NULL;
> +	vi->sq =3D NULL;
> +	vi->ctrl =3D NULL;
>  }

[Severity: Medium]
Can clearing vi->rq, vi->sq, and vi->ctrl after synchronize_net() and kfree=
()
still expose freed pointers to concurrent readers?

The commit message says the detached flag guards queue accesses, yet
virtnet_send_command_reply(), virtnet_stats(), virtnet_get_queue_stats_rx(),
virtnet_get_queue_stats_tx(), virtnet_xdp(), and
mergeable_rx_buffer_size_show() check raw pointers instead.

Because virtnet_free_queues() clears the pointers after synchronize_net() a=
nd
kfree() (and leaves vi->cvq dangling), a concurrent reader such as a
non-freezable kernel worker calling virtnet_stats() bypasses both
netif_device_detach() and the grace period:

CPU0 (virtnet_freeze)             CPU1 (kworker)
virtnet_freeze_down()
  netif_device_detach(dev)
remove_vq_common()
  virtnet_free_queues()
    synchronize_net()
    kfree(vi->rq)
                                  virtnet_stats()
                                    if (vi->rq)
                                      &vi->rq[i]  <-- use-after-free
    vi->rq =3D NULL

The error path in virtnet_alloc_queues() similarly calls kfree() on vi->sq =
and
vi->ctrl before setting them to NULL.

Checking netif_device_present() (or virtnet_present() for lockless readers)=
 at
these entry points would match the commit message, serialize rtnl_lock()
callbacks against remove_vq_common() and init_vqs(), and pair with
synchronize_net() and smp_rmb().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/OS3PR01MB1025190F86=
2B9F9BF43E20297E723A@OS3PR01MB10251.jpnprd01.prod.outlook.com?part=3D1

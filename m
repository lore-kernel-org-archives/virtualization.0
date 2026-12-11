Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985404;
	b=UEAP4mNPLZXJRBM21PNMZievyx7uLPSfXeR7/ahbPZ1LMQeMOc8+TJN6mU83RnvwPhji
	 H4+2ZY553wideUQbOmAU5VjBu6EYji11QDFLBRyN7wNeMGkIGDWdS+D0NvvdYR/LyXiI9
	 i85+hYOM3zhuCGxKDcVrOFHbQ2i+HgkYGljnLxkDkZ0heEoivPN55nrJaMqz29je3rGCa
	 hTWOgCho4LQi9bvsCNdPySYZx3h9hSJyR9A7LDazHV5TjTYpsZiU2w6zMLmspP6MHfcVk
	 5XIZqd229Y0R2IxofrEMaO0fbhRwZuCm4JoelcNRbek9p0bkLxpzIm8rVmdK6Z+i/Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985404;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=EQULw37NnRfkQHHlDeM9uCKHoBaARP911OJTIdbZv0o=;
	b=U9lr2Yy/y/Givt0ugkaU236Qmkw5xhwxhSqpfc3X2VmqeLmGekfOu3q2/0Zn9XT10OQE
	 KG3VXCvPna7LujHnpjqjOi4Q/W1gYGS2pbDzN7cGz9k1lRRDNWKH4X33fFqmKPU8MsKrd
	 F3oYfXzjHSv096Sf9OAvomOvvHbZgvKlAfiIduwN8A8Jz3kjsHRv9p9fOJw/IIBDVCsID
	 gdjg9P7z8gDFEUQB8aAnVMCg2GH/4TrOsgksCshdUYb3Z6h2yaFhahhKbiuAVfZmRLVfF
	 UXRpPi4aDzWWPorEDL0SFAsYHJPBzSPkMj6bzT0f9kapOKcd6CLiI5MUaH45AX945vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ilIiXf5n;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A205E606A330
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 10:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A205E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ilIiXf5n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796985402;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EQULw37NnRfkQHHlDeM9uCKHoBaARP911OJTIdbZv0o=;
	b=ilIiXf5ndA93gjQ8TPyu21FI1b2CYDrxF+Wy7yrFi/0GBfFlyCD/Lg8d6SyhfDVZatfFLI
	JAtGZ13755qojOSIpw2UVidUIgrB5LLMpOj78vDny5sBkKWLbM35QHN8m5UfP9eSrgoZ4i
	EfDxQBDMvVeaCnzDnSO7dS8byCl/lUc=
X-MC-Rep: binary re single
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com
 [74.125.224.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-45-roURmExaNNGA5atSHvtzpg-1; Fri, 11 Dec 2026 10:36:40 +0000
X-MC-Unique: roURmExaNNGA5atSHvtzpg-1
X-Mimecast-MFC-AGG-ID: roURmExaNNGA5atSHvtzpg_1796985400
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67c0efb7b97so1393849d50.3
        for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 02:36:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985400; x=1797590200;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EQULw37NnRfkQHHlDeM9uCKHoBaARP911OJTIdbZv0o=;
        b=HoKpil72OPubvqdnT3E4YA1XcQjLcnosObTDDV5BcqAmQTcc1i6qnxLxZp1CzqL2oI
         tKgvZXHYxhiw73tYdTbfJyC1i6W5PGM27IQ9E5Czwjnk5ODVf/NTdnIq4vjr+wBXaOtn
         9hNcUYcireWX0aEljOU6kvIfOzxnvfxyMazatNRwjP2nvYe+owwvkiS+7juZqfMNzJve
         jXARODU0HUATWBVdzatJh+TYlJIf7zMWDHea1zDOI9OVe2z2HgGi+I8e/Q9jDN8Ez9Vw
         kJRSH2e6lU5LAo+bqkUEjb0i3I012n7pNkmIfGj3GnkzmGqEt5nvjsMj69zVuK9RT9xT
         8L/A==
X-Forwarded-Encrypted: i=1; AL+hErGtFzJl8JFxoYHg++UmqCJngO2NRVJE8usfHdvX8GpJE2JMIB5znvRLZGXbKGuPH4ibw3+/heWVebzIhzhAOw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+FnE3HPu0UvBirgPhUN/C5ES2Px39pNZbv0oj+WntvQe2UeDmY
	7K5+E4czI6i1Bvp37ApJgJvzGbw9XGTLHuxc+HFnpkdZSF1qGHDn8LMQRg/qVsWRi8fCYByquss
	meaSS+laHnsvoK0p/pVVssiFhyd/zhFZptVj6YJ7isMiP0B6SBsBR9D7noq5ltN8ULU9M5MOUiY
	2wi3KGSiSADnYvPjnTY5kUAN5rVfJlkugb61ZJsrV53T4=
X-Gm-Gg: AZFdTZe17WhFZlwHTyhCUqq/f0EqyKTvsoEg4YQnB8eTsO1JMj6kdWnzRHBLBIMyQcu
	IiqKh5xSgczGxs05l3JtnVJbC9vpJOsztqkfLYUbIIdM/UZHUNzQnGyfUrPA6gyGH82zg0CM0uV
	E2850NFFOyIx6JtDH7T60SXjNy4I87gRZ1mxTgxRXJoqdZVCI9+lA7anSTc9wWIMnjcNIhDRazy
	pAZRRLiP+clQzmhK7GZmM91okBEKNN6drsVvXYcJ2JugCeVGAC3HXdalOo=
X-Received: by 2002:a05:690e:1447:b0:66e:54a0:cdca with SMTP id 956f58d0204a3-68050037fbbmr1380910d50.49.1796985400260;
        Fri, 11 Dec 2026 02:36:40 -0800 (PST)
X-Received: by 2002:a05:690e:1447:b0:66e:54a0:cdca with SMTP id
 956f58d0204a3-68050037fbbmr1380887d50.49.1796985399712; Fri, 11 Dec 2026
 02:36:39 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com> <20261211045934.3948-2-yanhaishuang@cmss.chinamobile.com>
In-Reply-To: <20261211045934.3948-2-yanhaishuang@cmss.chinamobile.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Fri, 11 Dec 2026 11:36:03 +0100
X-Gm-Features: Aa3M54oKZOX9BJ2dK3X6SWvYWZDlt1tQ7LqlbieldmSGogce4ZZuRBUFBTTIMfs
Message-ID: <CAJaqyWdgZqKedD6kLmUS=3f5JRdTAgcSNBK19psyjvXOb=U5hA@mail.gmail.com>
Subject: Re: [PATCH net 1/2] virtio_net: restore the MAC address on resume
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: zvMN-4iRuNRYL9DQPV7So9aDteukGfXK4mM830k8Bis_1796985400
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Haishuang Yan
<yanhaishuang@cmss.chinamobile.com> wrote:
>
> Suspend resets the device, which puts its MAC address back to the
> default. virtnet_restore() doesn't send the address set by the user
> again, so the device filters on the wrong one and drops unicast packets
> for the interface.
>
> Since commit 123470748205 ("virtio_net: atomically disable rx mode
> work") this shows up right after resume. Before, a device that comes out
> of reset in promiscuous mode, like QEMU's, hid it until the next rx mode
> update.
>
> Send the address again before the queues are enabled. Move the code that
> does this out of virtnet_set_mac_address() so that both can use it.
>
> Found by code review and reproduced in QEMU without kernel changes:
>
>   ip link set eth0 address 02:11:22:33:44:55
>   ip link set eth0 up
>   rtcwake -m freeze -s 3
>
> After resume, unicast ARP requests to the new address got no reply and
> query-rx-filter showed the default MAC. With the fix all are answered.
> Also tested with S3 and hibernation, and with legacy devices with and
> without VIRTIO_NET_F_CTRL_MAC_ADDR. The virtio_net selftest passes.
>
> Fixes: 0741bcb5584f ("virtio: net: Add freeze, restore handlers to suppor=
t S4")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
> ---
>  drivers/net/virtio_net.c | 65 ++++++++++++++++++++++++----------------
>  1 file changed, 39 insertions(+), 26 deletions(-)
>
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 1cd64f9e12e7..da6dd52c58ed 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -3667,45 +3667,55 @@ static bool virtnet_send_command(struct virtnet_i=
nfo *vi, u8 class, u8 cmd,
>         return virtnet_send_command_reply(vi, class, cmd, out, NULL);
>  }
>
> -static int virtnet_set_mac_address(struct net_device *dev, void *p)
> +/* addr must be suitable for DMA */
> +static int virtnet_send_mac_address(struct virtnet_info *vi, const u8 *a=
ddr)
>  {
> -       struct virtnet_info *vi =3D netdev_priv(dev);
>         struct virtio_device *vdev =3D vi->vdev;
> -       int ret;
> -       struct sockaddr *addr;
>         struct scatterlist sg;
>
> -       if (virtio_has_feature(vi->vdev, VIRTIO_NET_F_STANDBY))
> -               return -EOPNOTSUPP;
> -
> -       addr =3D kmemdup(p, sizeof(*addr), GFP_KERNEL);
> -       if (!addr)
> -               return -ENOMEM;
> -
> -       ret =3D eth_prepare_mac_addr_change(dev, addr);
> -       if (ret)
> -               goto out;
> -
>         if (virtio_has_feature(vdev, VIRTIO_NET_F_CTRL_MAC_ADDR)) {
> -               sg_init_one(&sg, addr->sa_data, dev->addr_len);
> +               sg_init_one(&sg, addr, ETH_ALEN);
>                 if (!virtnet_send_command(vi, VIRTIO_NET_CTRL_MAC,
>                                           VIRTIO_NET_CTRL_MAC_ADDR_SET, &=
sg)) {
>                         dev_warn(&vdev->dev,
>                                  "Failed to set mac address by vq command=
.\n");
> -                       ret =3D -EINVAL;
> -                       goto out;
> +                       return -EINVAL;
>                 }
>         } else if (virtio_has_feature(vdev, VIRTIO_NET_F_MAC) &&
>                    !virtio_has_feature(vdev, VIRTIO_F_VERSION_1)) {
>                 unsigned int i;
>
>                 /* Naturally, this has an atomicity problem. */
> -               for (i =3D 0; i < dev->addr_len; i++)
> +               for (i =3D 0; i < ETH_ALEN; i++)
>                         virtio_cwrite8(vdev,
>                                        offsetof(struct virtio_net_config,=
 mac) +
> -                                      i, addr->sa_data[i]);
> +                                      i, addr[i]);
>         }
>
> +       return 0;
> +}
> +
> +static int virtnet_set_mac_address(struct net_device *dev, void *p)
> +{
> +       struct virtnet_info *vi =3D netdev_priv(dev);
> +       int ret;
> +       struct sockaddr *addr;
> +
> +       if (virtio_has_feature(vi->vdev, VIRTIO_NET_F_STANDBY))
> +               return -EOPNOTSUPP;
> +
> +       addr =3D kmemdup(p, sizeof(*addr), GFP_KERNEL);
> +       if (!addr)
> +               return -ENOMEM;
> +
> +       ret =3D eth_prepare_mac_addr_change(dev, addr);
> +       if (ret)
> +               goto out;
> +
> +       ret =3D virtnet_send_mac_address(vi, addr->sa_data);
> +       if (ret)
> +               goto out;
> +
>         eth_commit_mac_addr_change(dev, p);
>         ret =3D 0;
>
> @@ -5813,13 +5823,16 @@ static int virtnet_restore_up(struct virtio_devic=
e *vdev)
>
>         virtio_device_ready(vdev);
>
> -       if (netif_running(vi->dev)) {
> -               rtnl_lock();
> +       rtnl_lock();
> +
> +       /* The reset reverted the MAC address to the device's default. */
> +       virtnet_send_mac_address(vi, vi->dev->dev_addr);
> +

I also think the comments do not add a lot in this patch.

Apart from that,

Acked-by: Eugenio P=C3=A9rez <eperezma@redhat.com>

Thanks!

> +       if (netif_running(vi->dev))
>                 err =3D virtnet_open(vi->dev);
> -               rtnl_unlock();
> -               if (err)
> -                       goto err_destroy_pools;
> -       }
> +       rtnl_unlock();
> +       if (err)
> +               goto err_destroy_pools;
>
>         netif_tx_lock_bh(vi->dev);
>         netif_device_attach(vi->dev);
> --
> 2.43.0
>
>
>

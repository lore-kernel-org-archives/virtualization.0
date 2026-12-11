Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975880;
	b=s14rMGKjyWBXwdrTWaESwFBW1oVdSBYQSI1upuStkWKMzhfSl7GGMt0wJeVuRGLZDQMf
	 2sYWuLk37u7PjLmJsTBeprjOmRvNYusIlcuVT0FeozYRp3+yLN5PchWBl6AfHpgfmx1Sj
	 c6gYCR7Mu1gDCJFRSPPqeZsjrP2MTlKIwHOB6gXRyJl3AQI+kokEa8gdHbHbiTjdjk3zp
	 BUoBOlCBfVWZlS4id2v17vct99B6XsEcxfCf9FRiSuEHNkYYakqGZi56FMXMM++Bs9btQ
	 qBqVD9wjV/FjQTuzCdLghkKWWwMScMuX5nGIVSGpKZ9wz2ZfVGQncmq/KEsY8SW6HbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975880;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=AKc74QCn1LjJ1l1BAEB+yXXO3AtA/UTaBaGI31TGpF4=;
	b=J/GnU0dCLDvsS9/5Cw1kO65f1zwkCAKPJczEyXrH0pHj78P0AilFugWF/gzR1sir4/JX
	 6Yzq8ghHwMAxY/xitvaFpAHKxvb4lUdB1P6sj9iYpcgG3C5yWzFGdEBSbVW+FrKSZS3RO
	 UQZHRosyfBHFrhkYTl0UHr63hXFtc2kejAeBH6ycOU/z2ZPyApFXv1D0dsE45dmtOlNFo
	 D1DEIUY/dBabaLdrdbXfXiuSHRvivALJ6JjO907mp7dApJ/R3vrUHDhYWO+pjOf9gRSv4
	 aqNmfrHrMmVuDc7446TYrFGXF033T4rFPPhKeqLiOL9ufG8gzxAvdHvhGZ3JyMroiNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VDREtMYZ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E991606A327
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 07:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E991606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VDREtMYZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796975878;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AKc74QCn1LjJ1l1BAEB+yXXO3AtA/UTaBaGI31TGpF4=;
	b=VDREtMYZOjyONqHeeLBGrfBL9gbiThUDmo5KTnWT8CjeoUTgA8aiZUwFaY5Mdx+tZXCloS
	gMxmgcbBzzMAjYCJD/jFspgThpf77sEjZGDE0PG4x37N41rMDQhUDWoC2lsdU2huCnYa9j
	bwLacf3wCdHAyu8HZ04T2dhJA5V7iIk=
X-MC-Rep: binary re single
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-662-agQOk0ZTOaOJhtS66Kv2pw-1; Fri, 11 Dec 2026 07:57:56 +0000
X-MC-Unique: agQOk0ZTOaOJhtS66Kv2pw-1
X-Mimecast-MFC-AGG-ID: agQOk0ZTOaOJhtS66Kv2pw_1796975876
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b0cfe694c3so6009567b3.2
        for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 23:57:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975876; x=1797580676;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AKc74QCn1LjJ1l1BAEB+yXXO3AtA/UTaBaGI31TGpF4=;
        b=ef0oE2PEhkE21MvsrfR3T1Me7S6f38Yr3cVYeHG8vMdOyGFSBR18qtaMqnbJHlYzg3
         EqU+VsXZqrfcl887dRTDT3Fwn31TFJQROB69Q1JY4m4qJOyqnkgkuNdAtaTVxorJ5pFN
         NxgNtoFPoLXB7+yDibhxF9UublJF94jJPCPllwghCwOnVryAU1hld1TdW4VLiOvfY1w/
         ZaJLr3YSMGOftmB4SqrSEmAw/0rdmnU3HQPxARv6h5wYmGjB2f+bAnTTvUhqF1YdLldP
         Tgl4eiq6sUDhNAWNgK7Mg7PriLqWO9Uuh8Vomyy7kKTt5LmUTSBruWMrnFpt6ULvWs3F
         3vhg==
X-Forwarded-Encrypted: i=1; AL+hErE677eB3l/a2lfJUv0ygPsWEok+KlJUlzW8wTml6TvoptQu21JceV67BdX9k/+D0P6OlW9odtKZwfc4FWAQeg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9UDV417WLSc3YIXZZkBLTZiHVqisg5thn47SxvmQQbUDX+FGGx
	nBsSnh5Bh5JsEk8+HMOob9FEqVypCP7f6jsKq1rRZEkrqALE05QtoQtHaJ8F52ZtovyeGyN79b1
	+ugu/FT97I8tKZz0x4/eU0yJi0ydf/xMJk1xc09Hsrp+INmgLJmuXPKLFAdFfshkn3e6JjXAsU1
	VMgi6hbjhWfbWc4o5kMLOvyvc6W4MWlTQVOjkUYm/C0d4=
X-Gm-Gg: AZFdTZeFTrwFoN7F6UJSAMfosnzdbwgfgdtYLKOjuOtO8BNuY/RL/8Er3XdiYouUNnW
	DR8hVecqVF8GcvZLYd0Y7Zs4URSytXvRMutwx6k+FyJKnzXrOEhNwAsi3sNw7kYOAwEPTC3ZPc6
	dZMs2Hd1uJMgL0kXXXwIocGdAPa1d3eHTyt9nL8uuPEBG0lb1fyvbBFwb6LKSHIbm7Mmi8FOy4x
	ubpxrcdzDXSmwgLbhgTOEwPuiN4sO5vcRXnGENGMjdTLz9poodQUjjyP04=
X-Received: by 2002:a05:690c:6608:b0:8b0:f116:122c with SMTP id 00721157ae682-8b75ea7306dmr11508677b3.8.1796975876017;
        Thu, 10 Dec 2026 23:57:56 -0800 (PST)
X-Received: by 2002:a05:690c:6608:b0:8b0:f116:122c with SMTP id
 00721157ae682-8b75ea7306dmr11508397b3.8.1796975875421; Thu, 10 Dec 2026
 23:57:55 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com> <20261211045934.3948-3-yanhaishuang@cmss.chinamobile.com>
In-Reply-To: <20261211045934.3948-3-yanhaishuang@cmss.chinamobile.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Fri, 11 Dec 2026 08:57:19 +0100
X-Gm-Features: Aa3M54rim-0j3okRWaIBiAXc9LbaebOOEignWqjDEzLWsn1dfboBClBLQw2YFb8
Message-ID: <CAJaqyWcGyM5kdX+CMGRTc8LLABMy7g=aSHupYc8nmrCNMyyKQQ@mail.gmail.com>
Subject: Re: [PATCH net 2/2] virtio_net: restore the VLAN filter table on resume
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: vYGAEJZCdDTFOmGTLVH2z0FEsiOFTC4EX4i2Kq9F5z8_1796975876
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Haishuang Yan
<yanhaishuang@cmss.chinamobile.com> wrote:
>
> Suspend resets the device, which empties its VLAN filter table.
> virtnet_restore() doesn't add the VLAN IDs again, so once promiscuous
> mode is off the device drops all tagged packets.
>
> Add the VLAN IDs again with vlan_for_each() before the queues are
> enabled.
>
> Found by code review and reproduced in QEMU without kernel changes:
>
>   ip link set eth0 up
>   ip link add link eth0 name eth0.100 type vlan id 100
>   ip link set eth0.100 up
>   rtcwake -m freeze -s 3
>
> After resume, ARP requests on VLAN 100 got no reply and query-rx-filter
> showed an empty table. With the fix all are answered and the table is
> the same as before suspend, also when eth0 is down during suspend. Also
> tested with S3 and hibernation. The virtio_net selftest passes.
>
> Fixes: 0741bcb5584f ("virtio: net: Add freeze, restore handlers to suppor=
t S4")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
> ---
>  drivers/net/virtio_net.c | 13 ++++++++++++-
>  1 file changed, 12 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index da6dd52c58ed..332d2b6a0bbd 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -4020,6 +4020,13 @@ static int virtnet_vlan_rx_kill_vid(struct net_dev=
ice *dev,
>         return 0;
>  }
>
> +static int virtnet_restore_vid(struct net_device *vdev, int vid, void *a=
rg)
> +{
> +       struct virtnet_info *vi =3D arg;
> +
> +       return virtnet_vlan_rx_add_vid(vi->dev, htons(ETH_P_8021Q), vid);
> +}
> +

Why not call virtnet_vlan_rx_add_vid directly in virtnet_restore_up?

>  static void virtnet_clean_affinity(struct virtnet_info *vi)
>  {
>         int i;
> @@ -5825,8 +5832,12 @@ static int virtnet_restore_up(struct virtio_device=
 *vdev)
>
>         rtnl_lock();
>
> -       /* The reset reverted the MAC address to the device's default. */
> +       /* The reset reverted the MAC address to the device's default and
> +        * emptied the VLAN filter table.
> +        */

The code explains itself, I'd remove this comment.

With that,

Acked-by: Eugenio P=C3=A9rez <eperezma@redhat.com>

Thanks!

>         virtnet_send_mac_address(vi, vi->dev->dev_addr);
> +       if (vi->dev->features & NETIF_F_HW_VLAN_CTAG_FILTER)
> +               vlan_for_each(vi->dev, virtnet_restore_vid, vi);
>
>         if (netif_running(vi->dev))
>                 err =3D virtnet_open(vi->dev);
> --
> 2.43.0
>
>
>

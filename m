Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590932;
	b=Tp/YdPtFYftcQNl75ws/yOGP5/grdYtkPCmoNytJyh2vWuAP32KEFd4S5tzJbo92NqY5
	 hd8TX69iG46sMvwUpQJoeJQMY8rawLu1DSaFTB6yXorL2JD5lW6mYGJu/IJuHXg1iY5Ce
	 iVOXdOLcBGs5QRXesc2kczaQmR5VMxgSn+Kq4+IomuemqQFu32WkThKfvhUE0CZbs2KgU
	 iORmGFl0bBkw0xfC4rsH6rHO4XJ6rKrsStrOa0yMUmQ9m1OPE3TpDcEO1SE+ddyPwx6oD
	 7nTAg7ikPuflJrBAg3t7gHRTVkcETyU9CMIkXXbF1ldND0usn3TGK97uQQFbEX2h0OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590932;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=AXCzvLRyuN9GCdDj/PboEPQyG1Qu59GmwFl5Wu7jw40=;
	b=AvCin0Lm8X3XVL/F1D0i+LulTgPMTQwX4LVYbVu4nV6ScOI2yCUu4ISEZOK6bolVtzw8
	 Scr1kI7vAki4eF+y0M0lQ1yUjrIecRxgguH9aXOH3P99ausEUwwRQvHHxiIAYiTRB7AcO
	 zCx0fjiZS38BDj98l4Viv81SVEtEVh1vN9tlO3GPUK0+z1deCflhT/WyyWPM7Obz7Nm1B
	 PE3jysGdbh4WxfBrE0Eer1m0g3N/21Fiyev916s/sQ6SF4TeztMTNCW9C4mgGkharNPVp
	 szvBsM7fDLDxTqUlN/SCIY1w3Ck2he4TKYvvBHsNtSWkg6uEtVuYYlJ30dTtBRQmBaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EzCM9yRK;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F884606A331
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 10:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F884606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EzCM9yRK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797590930;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AXCzvLRyuN9GCdDj/PboEPQyG1Qu59GmwFl5Wu7jw40=;
	b=EzCM9yRKQaoXqUgRP0FvRRuXrbdVs2XbVUo7DKvW8kT8qCy7CrCEhRryh3LjE62ZRm85uW
	QYfHTB5UOIAedBJsIrh1sBWY6MGPpQyiHGBiqP+zUjcsmnfwr6QJGbEPT06irZia0lJM8A
	bC31DTmjtCH4Bua4TXcIpSHHXmKxCAg=
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com
 [209.85.128.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-577-GQJ5ehy_Pfyx-dlO7KU0kQ-1; Fri, 18 Dec 2026 10:48:48 +0000
X-MC-Unique: GQJ5ehy_Pfyx-dlO7KU0kQ-1
X-Mimecast-MFC-AGG-ID: GQJ5ehy_Pfyx-dlO7KU0kQ_1797590928
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b74d3a1521so31377267b3.2
        for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 02:48:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590928; x=1798195728;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AXCzvLRyuN9GCdDj/PboEPQyG1Qu59GmwFl5Wu7jw40=;
        b=K0PYrkjivLflpjL/ke7zIlb0iPVDIH6bnYLlFyGnXud/qO48RBNgtk3qBigIhv9Ir9
         0iaqS9kD+6utN6bknB/kWABYbMYAE28pzM5K/DOnE8OAWI1cUcIanCXKrNAVQLpMksl1
         oKX/qIKd62cluaNX2yFiU/tKmWUf4LJUq272iOK0j63djVJPsgkGW3SkMCSWfF6+yF1r
         osBrEZ+tKTUT0df+JHKacikiUnZCDsvQKXMw9w0U3FcrXama9Xl+CKG9CXJcvfNzaFG0
         Xv53GDB+sAYPRrn8wyzxl/HdDgqaM7OOXUBTisNCLKXY7OqP2kYsTbWFHFtIxZsNZqZr
         shMw==
X-Forwarded-Encrypted: i=1; AL+hErFbENzQeYdFmcg65UqVWtp7gME/pfszOHtY/ghOjvRSLK8vCPgGad4zFVkV72PM4D/Hh1BdHSAB7AEKL3U+IQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFIgS5tZEITxGmZd6cBQDZem4cq5/51G0Nw4aJf7hzYqYoTCo8B
	gPa49ZvdTmuhE/burLQKKBJ126GnqzIDRWabfQEBANAZTTTWV7ZaIHEouILgOnwxsElfg/Jyh9C
	u/rtqoIDHCr50QTmmCl8ioIXAzYuRBPgBVkioQcWe8ZAOrBKo5zSi1WY6BxSIgndEDeGg2aJ4D4
	TG1Rd5P0Ut7dgVUTL18IXWRUjrX9e090Fl6YKuMdRWuaQ=
X-Gm-Gg: AZFdTZe1UWu25R78yYsPEGIufdjDqab+bwFhFJ2g4UBGKhotG72Pw4VV7MzLJqbFnc9
	CNoNf7Wl+KRQD63pqhqBTCH5ySIyHyKa7Bsd4HDmgUSilMSDHg9d+8FMkLir7+AEG4Gp5Jn9ZGi
	D3DMoxyX/nmhboVceRyvsqlJXCVlHfBvE0K1c2fvSh+a+Upfnw2WC/u+fpHIGMzIdWOyEZajJSo
	InGeRFUrpV/ONGGPN5X5qRpJ0bjAmhkjL5u9vuFDvwM/Fj5okrlZWHNzoSST3SG5c0smQ==
X-Received: by 2002:a05:690e:1441:b0:680:168a:99dc with SMTP id 956f58d0204a3-680bd47bf95mr2360902d50.23.1797590928177;
        Fri, 18 Dec 2026 02:48:48 -0800 (PST)
X-Received: by 2002:a05:690e:1441:b0:680:168a:99dc with SMTP id
 956f58d0204a3-680bd47bf95mr2360884d50.23.1797590927572; Fri, 18 Dec 2026
 02:48:47 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214082314.15115-3-yanhaishuang@cmss.chinamobile.com> <179750676688.3147.18135254320365580969@kernel.org>
In-Reply-To: <179750676688.3147.18135254320365580969@kernel.org>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Fri, 18 Dec 2026 11:48:11 +0100
X-Gm-Features: Aa3M54pta_176hnVXz5YtAMK4JyJgsQZgdfgz3e2hVZsT743AKhW_bCDQkCvc6A
Message-ID: <CAJaqyWdHE_eeu997Xz-t0mV9tj2Lwo-MkrDW7RJCdRiLtjBkLg@mail.gmail.com>
Subject: Re: [PATCH net v3 2/3] virtio_net: restore the VLAN filter table on resume
To: netdev-bot+sashiko@kernel.org
Cc: yanhaishuang@cmss.chinamobile.com, netdev@vger.kernel.org, mst@redhat.com, 
	jasowangio@gmail.com, xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org, 
	john.fastabend@gmail.com, sdf@fomichev.me, virtualization@lists.linux.dev, 
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 9ELVVzo-_D9n9n0CDTgr3GbqLhAa-4vy6OgInfuTXfY_1797590928
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 12:26=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The restore loop's error handling does not match what
>   virtnet_vlan_rx_add_vid() returns, and the new field comment says=E2=80=
=A6
> - [Low] A VLAN ID removed while the virtio-net device is detached for
>   suspend stays set in vi->active_vlans and is written back into the=E2=
=80=A6
>
> --
>
> virtio_net: restore the VLAN filter table on resume
>
> This adds an active_vlans bitmap to struct virtnet_info. The bitmap is
> updated from virtnet_vlan_rx_add_vid() and virtnet_vlan_rx_kill_vid().
> The reset during suspend empties the device VLAN filter table, so on
> resume virtnet_restore_up() writes the bitmap back to the device through
> the new virtnet_restore_vlans().
>
> > diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> > index cb336f9cc5b39..2e854fd7f8b74 100644
> > --- a/drivers/net/virtio_net.c
> > +++ b/drivers/net/virtio_net.c
>
> [ ... ]
>
> > @@ -4006,6 +4010,8 @@ static int virtnet_vlan_rx_kill_vid(struct net_de=
vice *dev,
> >       __virtio16 *_vid __free(kfree) =3D NULL;
> >       struct scatterlist sg;
> >
> > +     clear_bit(vid, vi->active_vlans);
> > +
>
> [Severity: Low]
> Can a VLAN ID that is removed while the device is detached for suspend
> stay set in active_vlans?
>
> virtnet_freeze_down() calls netif_device_detach(). The device is only
> attached again at the end of virtnet_restore_up(). During that window the
> core never calls this callback:
>
> net/8021q/vlan_core.c:vlan_kill_rx_filter_info() {
>     ...
>         if (netif_device_present(dev))
>                 return dev->netdev_ops->ndo_vlan_rx_kill_vid(dev, proto, =
vid);
>         else
>                 return -ENODEV;
> }
>
> __vlan_vid_del() still drops the VID from its list:
>
> net/8021q/vlan_core.c:__vlan_vid_del() {
>     ...
>         err =3D vlan_kill_rx_filter_info(dev, proto, vid);
>         if (err && dev->reg_state !=3D NETREG_UNREGISTERING)
>                 netdev_warn(dev, "failed to kill vid %04x/%d\n", proto, v=
id);
>
>         list_del(&vid_info->list);
>         kfree(vid_info);
>     ...
> }
>
> A context that is not frozen could reach vlan_vid_del() during that
> window. One example is cleanup_net() on netns_wq unregistering a VLAN
> upper of the virtio NIC.
>
> If that happens, the clear_bit() in virtnet_vlan_rx_kill_vid() never
> runs. Would virtnet_restore_vlans() then send VIRTIO_NET_CTRL_VLAN_ADD fo=
r
> a VID that the stack no longer has configured? The bit would also stay
> set through later freeze/restore cycles until that VID is added and
> removed again.
>
> >       _vid =3D kzalloc_obj(*_vid);
> >       if (!_vid)
> >               return -ENOMEM;
> > @@ -5807,6 +5813,18 @@ static void virtnet_freeze_down(struct virtio_de=
vice *vdev)
> >
> >  static int init_vqs(struct virtnet_info *vi);
> >
> > +static void virtnet_restore_vlans(struct virtnet_info *vi)
> > +{
> > +     unsigned int vid;
> > +
> > +     for_each_set_bit(vid, vi->active_vlans, VLAN_N_VID) {
> > +             if (virtnet_vlan_rx_add_vid(vi->dev, htons(ETH_P_8021Q), =
vid)) {
> > +                     netdev_warn(vi->dev, "Failed to restore VLAN filt=
ers\n");
> > +                     return;
> > +             }
> > +     }
> > +}
>
> [Severity: Low]
> Does the error check in virtnet_restore_vlans() match what
> virtnet_vlan_rx_add_vid() returns?
>
> virtnet_vlan_rx_add_vid() only returns non-zero when kzalloc_obj() fails.
> virtnet_send_command() can fail because of a device NAK, a
> virtqueue_add_sgs() failure or a broken cvq. In those cases the function
> only warns, then sets the bit and returns 0:
>
>         if (!virtnet_send_command(vi, VIRTIO_NET_CTRL_VLAN,
>                                   VIRTIO_NET_CTRL_VLAN_ADD, &sg))
>                 dev_warn(&dev->dev, "Failed to add VLAN ID %d.\n", vid);
>         set_bit(vid, vi->active_vlans);
>         return 0;
>
> So "Failed to restore VLAN filters" is never printed for a device error.
>
> The new field comment also says "VLAN IDs in the device filter table".
> In practice the bitmap holds every VID the core asked for, including
> VIDs the device rejected.
>
> On -ENOMEM, the loop returns at the first failure. Would every VID after
> that one be left out of the table the reset just emptied, with nothing
> to retry it? Tagged frames for those VIDs would still be dropped after
> resume, which is the symptom this patch fixes.
>
> Should the loop continue past a failed VID? Or should the comment and
> the warning be changed to match what the code does?
>

I think the cacheline issue and printing a warning in this case worth
a new version. It would be great not needing to save the vlan in a
private virtio-net array but I think that's the best we can do.

With that,

Acked-by: Eugenio P=C3=A9rez <eperezma@redhat.com>

Thanks!

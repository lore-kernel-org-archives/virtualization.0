Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232294;
	b=FEriAB7hwxeZl8n0NRTMpSJ75VMBPKOub1Fbi1OoJ7ZptBgXXWm8AkZEcmMcexUgSLC/
	 mjV+VAPmaJKUJon60gSXlkoGU3/vfh1dfeUdZgy7D1YR80BaSvn5knQrI2CnxB/7TuefG
	 8QFTfMbtV2k8kSsVrEnOEm/3+c7/8M13oO8BB6c4W3PYCtU2qUzed4ZHKVTcaBo+rOaar
	 xpzwxvgAzG/H4P7Y55o4lpZVbY9My29np1XELChntSscsO994Ng7Je/tqWA/7KoCbOb78
	 FgAZkt+EEQ8z7Wdu5QdCb0/JF/vnoEq+1sobxk/uuXe6zqWvleLQ6G2JoVwXvO4ELWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232294;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=w0LQ0n1qQGWScRMubpnxVCXtt5wx66ksNIpEFDqpguk=;
	b=ZcO3QDyPDEuMPvgWPVN4B2ddMzgvm4A7vbAENcTqq//r3SyeEWA79ziyOph829yJ014h
	 hoZml89wcm4VlALjIAnDzC+onThtnWHI2T5uobWAdUkiUkvm9mqMg7C3B43eT/WapddvD
	 BXvTvCzTXm2WAl0OJ5XvbIaG1Ka070gy5Oiewoe/OzvrKyFZjpu+OrmN+PeBN5VT6u1yu
	 tppdTvfQfy6YYq1T9RKswiSYUTEAwmgfMx1C6wRlFUbBfxzMYDUaZMI/mjYn6ksizOcqz
	 ae9FKqTcEDl2cWr3E+Wm+fH+flcvFvkM5soa4PNXUPTKXdFZNZFJNskItwBbfJHUrAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZXQPD731;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0060C606A32E
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 07:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0060C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZXQPD731
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797232293;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w0LQ0n1qQGWScRMubpnxVCXtt5wx66ksNIpEFDqpguk=;
	b=ZXQPD731zcN+IA8lMVWaZaO49qbOtV2bzXRWEhtA4NilU4hieFJQiCAoruj6d7hAVk1mHw
	/3dYU6zNc43TZNdg30KdUrod0DLP5glretjIyals9eG/UkmXhYtE61IyV64gO5UfE4nCSb
	UYik8rLGTT6WCmQakDqq17repH8UKvY=
X-MC-Rep: binary re single
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com
 [209.85.128.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-513-tnrP2jNFO52oHQ47L_uXRg-1; Mon, 14 Dec 2026 07:11:31 +0000
X-MC-Unique: tnrP2jNFO52oHQ47L_uXRg-1
X-Mimecast-MFC-AGG-ID: tnrP2jNFO52oHQ47L_uXRg_1797232290
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b18c67095dso41141717b3.2
        for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 23:11:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232290; x=1797837090;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w0LQ0n1qQGWScRMubpnxVCXtt5wx66ksNIpEFDqpguk=;
        b=SWsJ/aJPsxRZ5W23L0ezZB60LzLDPOVJ4cxMc1/DvlkN6szdrcBvp4fUBbICcu78kg
         oP+/OMWfeeG7M0a3PU0mKqiqnS1vH17P4M1vwAhkBPASZ+W6bfuCLN3LeshwhWXW7fG8
         JWfYutpdeeEYs97YtJMga1d3kWXQQ1GV7+pCMqbsbmQe5XjioW6uoJGn71MzUBIRVTY1
         cK3APuaDnzVylpKJhn6o6RpLJsA+1twuVMHO7MmE3WJ909swVnc3WMK7fnCVSCGRKjoF
         L/kwRlFbdDdjVybcymyZ1keMVuYeOagh+DNwm8jT279FaDrrUb7TJy+GgJWzOMCSbGdB
         JKmg==
X-Forwarded-Encrypted: i=1; AL+hErEzWnJimOHaOA9HUNsN16EKEUJ2iINiHdDgrU9jMuuj61qgTANTDH6maFSlWc7iF9NnwUg7lkjxBH01SbvU5g==@lists.linux.dev
X-Gm-Message-State: AB4q+uEEjvUhiWVF3gjAtnsfU3TlYkPbGf/j5FNn5WQhpWMipL7FnL8U
	6iPsSOJdm+/t2nu46iLkr9TqEbfgwLvnmkVrd010bKay3ZX4h1mm08/Y11Gahbg1Wn4v77SNx3Z
	dNZ6I8aHNZOZbNyINGB2dbXao4gezcbYGa1MjwgBS/7QzW4wv6N7HgJGkO/uNeAd3F3k0Q3PW4U
	1sprvH9Hbr9PXNz2+zOH56P3/itnevuvlGORhwcdHnLh8=
X-Gm-Gg: AZFdTZfGVSv73/v81z6m1akExapYVFMNNoi6cX+iBWAMkQSvMGjysRQ3R5AeMjO++ql
	gqIKwHQKvQm0JaC4lErYK5VBboGQD3Y5v373qZs+wgcuJw9buXGj1LCpPkDUo2XJlFWQvu/UA54
	DOTKHEPvQ8rQWhqY+A9XO86toO2H/a0lEyHSh+q11qR1JQKm7NJj8Of1I1MPNSFG+SjGUgwzzPz
	vUGPQex1U3gPkJMwwiuEx6HoUAag529J5g0GklDw4rCZe8CaplxNub1bvQ=
X-Received: by 2002:a05:690c:6989:b0:8b7:5ae5:4ce9 with SMTP id 00721157ae682-8b77797c566mr26740427b3.67.1797232290223;
        Sun, 13 Dec 2026 23:11:30 -0800 (PST)
X-Received: by 2002:a05:690c:6989:b0:8b7:5ae5:4ce9 with SMTP id
 00721157ae682-8b77797c566mr26740187b3.67.1797232289734; Sun, 13 Dec 2026
 23:11:29 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com>
 <20261211045934.3948-3-yanhaishuang@cmss.chinamobile.com> <CAJaqyWcGyM5kdX+CMGRTc8LLABMy7g=aSHupYc8nmrCNMyyKQQ@mail.gmail.com>
 <20261211110331.16382-1-yanhaishuang@cmss.chinamobile.com>
In-Reply-To: <20261211110331.16382-1-yanhaishuang@cmss.chinamobile.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Mon, 14 Dec 2026 08:10:52 +0100
X-Gm-Features: Aa3M54rjqAPdRA5WyAOHbDW89AsCBwt81TMaQkZ_PLTn1zbd19P-oGfVzw7Y1d8
Message-ID: <CAJaqyWdOBtT8_u9-xbYTbXNgh1bRnL_wBrR=EZhx_qcSJmjL+Q@mail.gmail.com>
Subject: Re: [PATCH net 2/2] virtio_net: restore the VLAN filter table on resume
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 5aeN26mhyFtRowhOIn_WNOIddUOgVpNEfNDu6ivxlHQ_1797232290
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 12:04=E2=80=AFPM Haishuang Yan
<yanhaishuang@cmss.chinamobile.com> wrote:
>
> On Fri, Dec 11, 2026 at 08:57:19AM +0100, Eugenio Perez Martin wrote:
> > > +static int virtnet_restore_vid(struct net_device *vdev, int vid, voi=
d *arg)
> > > +{
> > > +       struct virtnet_info *vi =3D arg;
> > > +
> > > +       return virtnet_vlan_rx_add_vid(vi->dev, htons(ETH_P_8021Q), v=
id);
> > > +}
> > > +
> >
> > Why not call virtnet_vlan_rx_add_vid directly in virtnet_restore_up?
>
> The driver doesn't keep the VLAN IDs itself, so it has to walk the list
> in the 8021q core with vlan_for_each(). The callback has a different
> prototype, (dev, vid, arg) instead of (dev, proto, vid), and its dev is
> the VLAN device, not the virtio_net one, so it needs the small wrapper.
>

Oh I totally misread the code, now I see why the function is needed.
Thanks for explaining!

> > The code explains itself, I'd remove this comment.
>
> Will remove the comments in both patches in v2.
>
> > With that,
> >
> > Acked-by: Eugenio P=C3=A9rez <eperezma@redhat.com>
>
> Thanks for the review!
>
>
>

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798137972;
	b=13lL0hueKNDo2rJHgKqD3BhOJUmLs3TwMM/oEyJzCYbUbTXLo0ZQOTf2DX3ZHsg/3Tz/
	 OMcjH3CIVeGbzj0ldbcvUE8SHyU1srT90uxcuhBp26vERAbxDCwmjZbEIJ8e6Bt7JdbB3
	 U7X59z8c9UCmzoHpqc242Xy9R8id3ZxyJu2ZFuZ/S8gmIjDr+pBFSvhIYgj9Y2iGicOmW
	 UND2r7+nIp9zdgV8n4u4P19l/IlqSo/YwDDDEOq6K18oDPJmmaozaRvBzeSlaXbB0RHaI
	 LMCh5A1n66fTSG9JHstxrtdneHBlh/CkkLDVYxuGfj/Y885PBWHQVglLd5+9sxq6EGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wnDlLe6ZRqjVtKVN9yvRIX4RPtv4uYw+MCH50YqEdqA=;
	b=uH8dhK0AGBh8DeSoLgEatKD7LYopYR0nMpf6s6NYbSm3SITetF2lOVlhxFjQX9bgNbD9
	 +1t2/7b90NO7Emqo/vSO9umvOkG262xKzFGO+KyqTUcBJd4+XRKhGlOvHwU+OviZdFTri
	 tT1bJxGmSVBwSiCTpl5e8gVANHk8V1lb73RAdB1Z8DAXi+WR/SUPRWQn2GuOszMrOju7U
	 CbLzfJ3QjeiFCunxk6mzsqQT8Bh2/jtct/NKddf2vh3OF5Ass+mu+W3GRUwDWj/1ketEt
	 1reZ19IbLbTq8MGS6YHfMcZ4E25WM9fDrYyRbTkiQQSsc9gZgAOOyk0S6Y0Kh86atVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=f52dBc8u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AEA606A339
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 18:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4AEA606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=f52dBc8u
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso21603975ad.1
        for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 10:46:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798137971; cv=none;
        d=google.com; s=arc-20260327;
        b=QVK1FgBLKxwDsgIhlNBZWxxCA22M4FSkn0jjiQqyAe41W2JJbR99KHK+c3cKc+gIGm
         +GdTce8WIDI0ESAUUU4iVQ4MHqpy62t2sfsj872VTdtDttMs5OgXFr27Se2Nzn4FGZSh
         g68bsZJQgQYzdcqtmf6cj+vO4mC53M2L8ymYvkDydEh8TGjMsVpkrJut42WZApeL79Yk
         nXGb5UBfl8f7ajsqBTjMOYWl5iDTsd/q+OZttqNTJbHjkbuL5cznA844uN8UydnUc7rB
         kPlZfF7KhcIO47aXGU/N1t17bOMALwcQ/fjj7iP//rnu5ptJSrRkQ2ynebW4NVYeTlQE
         Ktbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wnDlLe6ZRqjVtKVN9yvRIX4RPtv4uYw+MCH50YqEdqA=;
        fh=jjO+Y8IoLI2Idec2uDsQ6acRS/E8HCqvWSGfGs0hprg=;
        b=BqVVs4Fys13cHJNyhm5d27PZKmHdV6xhQp8RVobLKWBUfuGoga7bb309FEy+mt3LLm
         BeWvinSbGApaJ6iXXOlBjkpPfbEMneUuvYmDv47yhGiScFEhLWWBuCiQpmllIZRG2fyv
         Cgn586LYCixk4DhKBn01quncM+BlyNcBchoODC56+mpYh0lvS2ibWN1FNTqCjKEtdEWv
         NsNx9WvtBjKeDWV9Wg6OlKyY/0OQShHwVt4PVVhevEMXeijull7+zIds29ox5pXPhKBK
         5ixJNOh+4m9TFCrhxFisRDiV+evrfhr6LbgeDf5lOyFkOM8jVo7v4LT+c4chH8SCKxiM
         uLdg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798137971; x=1798742771; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wnDlLe6ZRqjVtKVN9yvRIX4RPtv4uYw+MCH50YqEdqA=;
        b=f52dBc8uFpiT/NS/KX5wHUpfxzPKb6PJHp1qIsS5+0i5YtyMjZdwbPait3MWCXdUmP
         CmPoxiqHQmdYa0RmAJwuWA89gqQTZkDK1BSb2gk3O7GFOOZyQ5Vf/Y9Hgiy7+c9BjMjU
         M0jvKz+XIcCCUX/iTl3P7Lr9KfxfuBJEmmJC8jWYu8Y2y8pviMCCq4piFtgIxv/1zWsE
         mB/CkJkl+IvckA2t6By9nY78PiAtbwqlhXcMAsX/2vwtAuGylCE3eDF4MFGv2rkPtN8D
         Q5zl5dq8YLjlvAvrHcFIEgg7wIzbc44rdwNb90/4ApX96i2ygabFzzNcUknCQHZF2VIU
         H9bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137971; x=1798742771;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wnDlLe6ZRqjVtKVN9yvRIX4RPtv4uYw+MCH50YqEdqA=;
        b=OKdrwUA83wjP9O9P8WPYKQXaLiJQf4I+Vn5nCPrVvbU1u5U7ByJc1o4ggzFdqlBE1j
         bzFSAVpjK+NuvkTxS+/P4kqrOuT+Ls0Wd08vo/W6ve4MQYn/Oy8jBAKKpj985LwtJMbh
         CrChaZzd6s9CSdv8jSTPmimSp2X1YH37pKNdhrrU2MAS5PALKNPK+I+QoZsY3RcHtR3G
         9AOMIFe4hHNrzi/qp7f18g3/zpeC5jvkrMVKDXlyVPvcfivxOy/gjkNDMYj1NABHgURD
         Wzu6WtQrjw/xIQznpSDohPtDjWWkOgi8Oksdoxf9zzgvqc9KOALYAQpc798Yh13SJlkr
         Qt6g==
X-Forwarded-Encrypted: i=1; AL+hErFVlxJHVF1em37GxUwu0x6h6M8ewQitTZV3AfAYhfZvN/b89kNmKJZAMfrAxxmmFeEE1HJ1ajXS++hXmt5hRA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFMO/aO8OkZIi0HmgLwcfC0F3U/5qajw8Eg0cY1C/m1WbUVkaeC
	uaCR5/k2qNnQ2QMzVXCcgP7vGnirTEd7To1G6BbA+5AicR21EQXw/kL4qR0kw/OpSHtiUlJ92ke
	ZaG4x42MFNMN3wL+EyXTFemQB9nJw5JuTkDZ0qQY+
X-Gm-Gg: AZFdTZd7JvkL+KYvI7yOL87z2WgHhhE8u03woq36Zt+/ygaqrCIoORzwxg51DhM4xJF
	teYC6UHKEl7M9ccx/lmy1HDXUWMcipKn6ry9WuC7LQrY8HuymcRuYfjxxjcHvoz40lTVxnd69No
	LyBGWOalUlqsITbLuccjJy+hCS8QlgXKi4X+utrLFi4bvXxx8PZC+UHPZgNv6C4pOB6phB72tO8
	fSMESmzfSinKbMGv3sDnOhEeDHGXivJHZcxlMr1+AzbQaF4FuX6PJSxm7CsLl+mVnKLkochqpD/
	gtOybF74ZM4x4WyELIov8ItcEa+u2MRIfOv3MXST8dwEy/9ZY1icsPoZwj3kktlShrON8epaLP6
	crx+FR0NQ47/Vw20NqKDXC7fr/RMnT1plHPxfsdSetsqOZU/K5YI2MkICIbVQPnDsdC3Wj/TG7k
	ArvXyY7j8Ow5fu
X-Received: by 2002:a17:902:dacd:b0:2ef:fcd8:df75 with SMTP id
 d9443c01a7336-2f772328222mr97456975ad.36.1798137971037; Thu, 24 Dec 2026
 10:46:11 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261223190548.3010183-1-xmei5@asu.edu> <20261224041346-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261224041346-mutt-send-email-mst@kernel.org>
From: Xiang Mei <xmei5@asu.edu>
Date: Thu, 24 Dec 2026 11:45:59 -0700
X-Gm-Features: Aa3M54pN1IS6E2eLIgnlQj088JnKOnrXcYqsnQCYANB94CMzhcL5xmP5Hne6p7Q
Message-ID: <CAPpSM+ThfbCPiZFvXdugsHKX7H63uZA=EtYXuQN=0pPAwF8gOg@mail.gmail.com>
Subject: Re: [PATCH net] net: virtio: fix out-of-bounds read in virtio_net_hdr_tnl_to_skb()
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>, =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, netdev@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
	co+f9eeccae9ffdde11@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 2:16=E2=80=AFAM Michael S. Tsirkin <mst@redhat.com>=
 wrote:
>
> On Wed, Dec 23, 2026 at 12:05:48PM -0700, Xiang Mei wrote:
> > inner_nh is never bounded against the frame directly.  It is bounded
> > through inner_th, which it must not exceed, and inner_th is csum_start,
> > which __virtio_net_hdr_to_skb() -> skb_partial_csum_set() checks agains=
t
> > skb_headlen().
> >
> > That chain breaks because the two ends read csum_start in different byt=
e
> > orders: here with the caller's @little_endian, but the parsing below is
> > called with a hard-coded little_endian =3D true.  On a big-endian tun
> > device the two differ, nothing constrains inner_nh, and
> >
> >       iphdr =3D (struct iphdr *)(skb->data + inner_nh);
> >
> > reads up to ~64K past skb->data.
> >
> > The tunnel offsets beside csum_start in the same header are __le16, and
> > the UDP tunnel GSO features are above bit 63, so a legacy mixed-endian
> > virtio device cannot negotiate them in the first place.  Little endian =
is
> > the only consistent reading here.
> >
> >   BUG: KASAN: slab-out-of-bounds in virtio_net_hdr_tnl_to_skb (include/=
linux/virtio_net.h:518)
> >   Read of size 1 at addr ffff8880218a3ec0 by task exploit/198
> >   CPU: 1 UID: 1000 PID: 198 Comm: exploit Not tainted 7.4.0-rc5 #32
> >   Call Trace:
> >    dump_stack_lvl (lib/dump_stack.c:94)
> >    print_report (mm/kasan/report.c:378)
> >    kasan_report (mm/kasan/report.c:595)
> >    virtio_net_hdr_tnl_to_skb (include/linux/virtio_net.h:518)
> >    tun_get_user (drivers/net/tun_vnet.h:203 drivers/net/tun.c:1972)
> >    tun_chr_write_iter (drivers/net/tun.c:2143)
> >    vfs_write (fs/read_write.c:667)
> >    ksys_write (fs/read_write.c:719)
> >    do_syscall_64 (arch/x86/entry/syscall_64.c:89)
> >    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
> >   The buggy address is located 7872 bytes to the right of
> >    allocated 8192-byte region [ffff8880218a0000, ffff8880218a2000)
> >
> > Cc: stable@vger.kernel.org
> > Fixes: a2fb4bc4e2a6 ("net: implement virtio helpers to handle UDP GSO t=
unneling.")
> > Reported-by: co+f9eeccae9ffdde11@bugs.sh
> > Signed-off-by: Xiang Mei <xmei5@asu.edu>
>
> Right, this was in my patchset too but then I lost it.
>
> I feel my commit log is more readable without claudisms
> such as "that chain breaks", feel free to reuse
> if you need to repost, but it's no biggie.
>
Thanks for the review, and sorry I missed your earlier patch on lore
addressing the same issue. I'll reuse your commit message if a
revision is needed.

Xiang


>
> Acked-by: Michael S. Tsirkin <mst@redhat.com>
>
> > ---
> >  include/linux/virtio_net.h | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
> > index fc9667176f23..3135dae031a4 100644
> > --- a/include/linux/virtio_net.h
> > +++ b/include/linux/virtio_net.h
> > @@ -490,7 +490,7 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
> >       inner_l3min =3D virtio_l3min(inner_isv6);
> >       outer_l3min =3D ETH_HLEN + virtio_l3min(outer_isv6);
> >
> > -     inner_th =3D __virtio16_to_cpu(little_endian, hdr->csum_start);
> > +     inner_th =3D __virtio16_to_cpu(true, hdr->csum_start);
> >       inner_nh =3D le16_to_cpu(vhdr->inner_nh_offset);
> >       outer_th =3D le16_to_cpu(vhdr->outer_th_offset);
> >       if (outer_th < outer_l3min ||
> > --
> > 2.43.0
> >

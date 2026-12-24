Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798100116;
	b=fbyQMGoXD2DReAZxy4iFgGR/0kzzxHuswdYfC+fcwUNGZAOhdcITDuouQIRUSVPXjVDo
	 +xtxt80Eh7KmrRzKG+w+UatsIkmzRx/CjBX9i/RhQJuBloip33p790q2cmXRr2bZaWjKd
	 MHm8S8HHjVNDaxdWMz+QIoDKZ7IQGT3FNYaZNH3eF4GcpSo8Ay1SEe1yhKM12hY2Tnk2T
	 JDw0OC90DyTAs28j7la7/+XvPjUidaoT9HkGge9YKAsuQq2FmhOZdevNICy+aBSWvhMw6
	 GWSmXfB24wI1p1VrI7N41ZeWErY5T1KCkJIwy1QZpiuDVH8FqnHLOpU2iNJyb9DB5xQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dyn+rspP3K/OhIULuvHVB5tOBsISJTG6P9xhEkUIyks=;
	b=5CVc1HokLv18n4hkHyN6OqLBu+zRssv84R9v3eb6tk5hR1gKJTpbie7QrdAfT4cWoNvh
	 OtDmy6F05E/904IMyHRpFiyAyDM2qzaybKD9UnVvNPOWLvbCnUVF9IWhlu0MV21Vhb3fL
	 +Zsl2z2srmYrziAvtuij8ZIfTr1ao6Qka9Xn37FCIBOIYYKHTsHi36Rozvm73BLsWfUzh
	 kRw8o+MFfSOijFGwj/U8/8syF8z8gi8R45JUXRBGOyIJpaMal33wWIpFAQO+Ipg20Zl4F
	 dk2HhUvEfnKDla/sZ1xQ0wmgz7zG1/fkIVHLMJjFFIXRvF9eAV6E6SXdG0QcEPjzh5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fhnt8BUO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF22606A324
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 08:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EF22606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fhnt8BUO
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c56c8410f28so511653566b.0
        for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 00:15:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798100114; cv=none;
        d=google.com; s=arc-20260327;
        b=E1239AYDQmUxbCIFrLzNLB1817z5uFp33I2Zj30KCFMk5fq3kTMSPOaIxWkZ/jpk7a
         8ZJD5KbyuCt/1Me+TLS+z+5eZkWq60XKuURcjrEtDiixFrjqHm8HJ1B9XuPdsC3zDDNc
         rxVHA6+EKwjEgmgu+9YIHrLQrOmX30kAtkYdhHacY2NsM/FlI6syT9GzSL2PyfvYdWMy
         cUlbl7dvtlwYLQDnb1oy5MJIW8zTQbd6abW4URz8vhnDQTnEbRElJm5WHMgUk0CBBa67
         sXJ+byZ0rVcrAByLgny1gFxsLoqcaJ9kOHgPRWypeD/rvbibuNCka8rVBqZjGavmM8wc
         o9zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dyn+rspP3K/OhIULuvHVB5tOBsISJTG6P9xhEkUIyks=;
        fh=viygQ0fs/QhlnAtjmDoyqRtkmdt/1p7ykMXEUoPugyY=;
        b=GtYZV+othE5fbKvWn+DPoLRL8dcdz5M+OzG3XOS8KaQiOiMuB4apIRkZyvDdme9SWl
         wkf0ycnQqE5g5qR/iH9rrWI1uh/5jzLVctfEo9t0jypfRPW3PAy+ipq8f6MG4aWaDZXG
         R559+Ak0mrD926+hD3l1SbWvA7rwlveQYSbyqmrM4/oNdBBmgW6foRAfcSc3weP3VoGR
         IC59l4pyd1OXsi25gz9Gd2Zh173R70OWnkKCsDBxXn+nMmRRDzRNSI1pkFtK3c44FS7s
         S8Kd7OSu2VgPSq+7qjr2fOm9XVZkVHqbav60nJNGKTfhY5LWyf1scVlVFMdJL54BrOlI
         ZU8w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798100114; x=1798704914; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dyn+rspP3K/OhIULuvHVB5tOBsISJTG6P9xhEkUIyks=;
        b=fhnt8BUO2HCMf+5FJ469PXMLAr1DeR2foR5Hte28j+KsWJYCEAORB8ohFkJB7eFTDI
         0+Dt/eKAbeYYhjdjJhwhH0EtMQgG8SJXy38OtY8P71JtWUtq7Ak7TNo9gr2X615uy1HD
         DR/zLcjoshhUJhNGyVbI6OqVQ0YK6MiNvtfxfqQrfaSTLuBgFzJyoj+QkXvmFzJo5OU0
         vb0Cjb0plYuZEAz0ZOX8hzH732bfdvWy7XumxPba1rMPNCtNexpyPkyI08o0+vD6TnpN
         G7YLw6Pi9L8N+AnBdeBNXVtu7wvnTTvs2kl639AhnKkRmSEoebxE8Nid9jVXpXejSbrh
         U0yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798100114; x=1798704914;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dyn+rspP3K/OhIULuvHVB5tOBsISJTG6P9xhEkUIyks=;
        b=h0d9FavFDlJTOOyXMOJwKW2GGEy9Gx1Eh4QshXo6vCLjOlRKUaQRi08FCcUz4chU+Y
         vJfHOBVt409yYu3co2iN5hfQawvoY2deVY/IixCGr57stHw1ZMpQ7XcEWHvnE7khXEzJ
         OSJ6XnY0lKwiphMKmDw1BTSxedbBFg1C4lFiL0rcV4vdN2tkVVDE9v1P7sLaFLNYMmz3
         wZBywNavthqH0UcqDmydjfCwbQaCMdqb7Mk1dl7uzUrjBdAWTH65MccIxQ2wz4ppugX5
         rhOwCdbV+AYE5UkZGKg/2T2tRmb5OviUvXtlRUFqIZQ42wecElgM6vIy5+QGVjz3tutO
         EQsA==
X-Forwarded-Encrypted: i=1; AL+hErF0RTzV/x5pLqVFrMloEFEAQuNZszCb2lkH5ZwdcpkkTVuocOiKZiMzpZghZdWhOMuzDhEUdfOSRbLVSXfMOw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHA53ltIZGoeEqeZkZrHTNB4tWREL01S5E56ezDcd8NRjbtNptN
	votvAnz4G2kCqcWPid8YtugWiDBYdWA8EwlWomHR3NVoxfF6tyzmcwjn8V5vFhvX3sdmK5v968u
	JYOtg8/VzOpJ7uXIdndLiy799+p49trs=
X-Gm-Gg: AZFdTZf50PQAK0jrgDHSYEYppHI48peLn2ELJPHf1CYvp6X7X1UQ4Q3YIx9JAlYQQgw
	t2N24YmQvKjyFEVCKLTxavzLSX4eiI4medVPzxv1qacFIywfEFAyuk/S+f7nEIuHIAyxv22FCei
	F80VRF/VrZrdHpgOY7PXAahlu5FfsG1kLsrB9dTrtSaCg7hUqGhVSdrFEJ8q0G1oTh4SbmcOlHo
	12NOzOoBmxdH6TSp75Rk/2m7gNwhSM02zidwaIipYwLcasMDaDpahImnOQ+cHYNXteWq9ICCrOo
	+/IysQoQXQ2DV5IdbX5vrnPgABuAuxG2d/FTb9UTMrS4AUnqsUWeEhEqdXnoLvVBNq8bl1J81OE
	zBD5QIUVHVAyKN4FVxRDPpZ+SQVpxCMt4RY6xRpLEpumTbRd/qcU4prsd68f03t4XnFj6KkmzDO
	opvLRPXz9YTs74
X-Received: by 2002:a17:907:3ea5:b0:c56:5a5f:fa38 with SMTP id
 a640c23a62f3a-c59ea80c655mr523351566b.14.1798100113443; Thu, 24 Dec 2026
 00:15:13 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <861d40964ccb42293ddbb2e2396cd011e311652d.1798075773.git.quynhanhhh75@gmail.com>
 <1386b2c790650136ff995bccb2d2ef49970d6d6e.1798075773.git.quynhanhhh75@gmail.com>
 <fwcxf7kmfy4fwb74thn2uhdhw4dnyzx5ashn2kbtdulc4cqwtd@qewkccbmqf45>
In-Reply-To: <fwcxf7kmfy4fwb74thn2uhdhw4dnyzx5ashn2kbtdulc4cqwtd@qewkccbmqf45>
From: Anh Quynh <quynhanhhh75@gmail.com>
Date: Thu, 24 Dec 2026 15:15:00 +0700
X-Gm-Features: Aa3M54o6eHVz_7zeLzLjqVtKhHi0CjvXVVY7pxsDVi-9X8S7q3Z-rfjedoLKJXw
Message-ID: <CAOzJNUT8NytyE3=TX6dXoZ0XjKKcoTzw+r+s_RvcJVLzSLmeQw@mail.gmail.com>
Subject: Re: [PATCH net 2/2] virtio_net: whitelist the vq index in
 device-stats reply records
To: Janis Edvarts Lacis <janislacis06@gmail.com>
Cc: netdev@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-kernel@vger.kernel.org, mst@redhat.com, jasowang@redhat.com, 
	xuanzhuo@linux.alibaba.com, eperezma@redhat.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	gregkh@linuxfoundation.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lianjie,

I independently hit the same issues in __virtnet_get_hw_stats() while
reviewing drivers/net/virtio_net.c (ethtool path, reachable by an
unprivileged guest user via ethtool -S), and posted a series for them
earlier today which I have now withdrawn after Janis pointed me here.
I went through your applied series and it covers everything my draft
did:

  - 1/4 rejects records whose vq_index is outside the requested
    queues, including the per-queue netlink path where the rx/tx type
    also comes from vq_index (my draft only handled the ethtool path),
  - 2/4 zeroes the reply buffer, closing the heap info leak,
  - 3/4 keeps the record reads within the reply buffer,
  - 4/4 reports a failed stats command as an error, which my draft had
    missed.

Measured bounds with all stat classes negotiated and curr_queue_pairs
=3D 2, from a userspace mirror of the parse loop:

  - ethtool output array: 71 u64 =3D 568 bytes; reply buffer: 328 bytes
  - one record with size =3D=3D 0: p never advances, the loop spun 45.9M
    iterations in 2s before being killed
  - record vq_index=3D5 (TX): first write lands +32 bytes past the
    output array
  - record vq_index=3D0xfffe (RX): first write lands +3,145,312 bytes
    (~3 MB) past the array and faults there

For stable backports: the size =3D=3D 0 loop alone is reachable by an
unprivileged guest user with ethtool -S and needs no capability, so
2/4 is the one I would prioritize there.

I am preparing a boot test of the series with a modified device model
and will follow up with a Tested-by.

Thanks,
Quynh Anh

V=C3=A0o Th=E1=BB=A9 5, 24 thg 12, 2026 va=CC=80o lu=CC=81c 13:27 Janis Edv=
arts Lacis
<janislacis06@gmail.com> =C4=91=C3=A3 vi=E1=BA=BFt:
>
> On 24 Dec 08:42, Quynh Anh wrote:
> > hdr->vq_index of a device-stats reply record is not checked against the
> > vqs the driver asked statistics for. vq_type() maps every even qid to a=
n
> > RX queue and every odd qid to a TX queue without any bound by
> > curr_queue_pairs, and virtnet_fill_stats() then uses qid / 2 as the
> > queue slot in the output buffer:
> >
> >       offset +=3D num_cq + num_rx * vi->curr_queue_pairs +
> >                 num_tx * (qid / 2);
> >       ...
> >       ctx->data[offset + i] =3D le64_to_cpu(*v);
> >
> > The output buffer is sized from the requested statistics
> > (get_sset_count()), so a backend returning a record with a large
> > vq_index makes the driver write 64-bit values read back from the reply
> > far past the end of the ethtool stats buffer. With all device stat
> > classes negotiated and curr_queue_pairs =3D 2, the first write lands up
> > to ~3.0 MB beyond a 568-byte allocation; both the offset (vq_index up
> > to 0xffff) and the value are fully device-controlled. An unprivileged
> > guest user triggers it with "ethtool -S".
> >
> > Only accept records for vqs the driver actually requested: 0 ..
> > 2 * curr_queue_pairs - 1, plus the control vq (max_queue_pairs * 2)
> > when control-queue statistics were requested. Records for anything else
> > end the parse, the same way a malformed record is handled by the
> > previous patch.
> >
> > Cc: stable@vger.kernel.org
> > Fixes: 941168f8b40e ("virtio_net: support device stats")
> > Signed-off-by: Quynh Anh <quynhanhhh75@gmail.com>
> > ---
> >  drivers/net/virtio_net.c | 14 ++++++++++++++
> >  1 file changed, 14 insertions(+)
> >
> > diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> > index b2bf34a..9692950 100644
> > --- a/drivers/net/virtio_net.c
> > +++ b/drivers/net/virtio_net.c
> > @@ -5068,6 +5068,20 @@ static int __virtnet_get_hw_stats(struct virtnet=
_info *vi,
> >                       break;
> >
> >               qid =3D le16_to_cpu(hdr->vq_index);
> > +
> > +             /* Ignore records for vqs we did not ask statistics for.
> > +              * vq_type() maps every even qid to an RX queue and every=
 odd
> > +              * qid to a TX queue without any bound by curr_queue_pair=
s,
> > +              * and virtnet_fill_stats() uses qid / 2 as the queue slo=
t, so
> > +              * an unvalidated vq_index writes device-controlled value=
s past
> > +              * the end of the output buffer, which is sized from the
> > +              * requested statistics.
> > +              */
> > +             if (qid >=3D vi->curr_queue_pairs * 2 &&
> > +                 !(ctx->bitmap[VIRTNET_Q_TYPE_CQ] &&
> > +                   qid =3D=3D vi->max_queue_pairs * 2))
> > +                     break;
> > +
> >               virtnet_fill_stats(vi, qid, ctx, p, false, hdr->type);
> >       }
> >
> > --
>
> This series seems to conflict with
> https://lore.kernel.org/netdev/20261116092445.3391334-5-lian@is.s.u-tokyo=
.ac.jp/,
> Could you check whether the issues addressed in your series are
> already covered by that series?
>
> About the patch itself - the comments in both patches could be
> significantly shortened. Much of the explanation is already covered
> by the commit message.
>
> Per documentation (https://docs.kernel.org/process/maintainer-tip.html):
>   "Instead, comments should explain the non-obvious details and document
>   constraints"
>
> Best regards,
> Janis

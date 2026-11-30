Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028710;
	b=QkjCRkDSrmWOSv9tLiJYI5CvjI1qDL0lJnTLRpoOEgbqxWtMNI0P537/ASTQKoqhSd15
	 44+4ixhJLcXljtKFz6/G8yC0YZyTR1fHuX098WCyBeX7qoVHsF7adZEZdOz3FHfcP5zVz
	 G9zZcRvoCZuHPOeHPheEKalHh4iSq1sy/EwoBp+/PIvodeo9Gt/xy4JeN5cdvYEpZMjHu
	 jPll2JVl+NXTSRx1deveLZYHJWY04XqfWHNCCMEsojbqHch7dwPhAP0iJEh+W9k7miUaH
	 5Hk/qt15J4RHGEOAcA5wmhLlV1SIBHMAqqvM20neHrxONto0CuoXeZMxcCuqS6VWdkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028710;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=AZpTxJpJJbLySyXjgJnfOZs2QzAshPPMW1a5x/aOGl4=;
	b=QKf1Z7oi3yPre0Y4iqItV2u3V5B1n51bMXWVOkAoyREaCy5jrQ6eauQGX5HZ2cDbS+PR
	 WQglqqLUjW6QiP4ANEXOkPTojTF2wzJTSbB6iXDdTx20WHJkBCeBHoD/sGTuFb2y/G/4u
	 7wnOOWSuWGHzPzeB4tN9uP9BiA20dfeCvVN2ZDQLA1qSp5kM9wOaXEKrnG9vkHj3MIVlL
	 O8wB5YqezNjmz6hmgrWrVS0WYZ8csAd/3Lnkb/X8l6wsYhUYF2ghdct6y5f9YeX5P+4d8
	 ket+5quIHefGNiYcaRkaa/9D/7JwpQPcWVXPZiF6ez0Sd9vlgyco6eHuSLDMYlLw8+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cxgDGP+c;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2CC4606A320
	for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 08:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2CC4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cxgDGP+c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796028708;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AZpTxJpJJbLySyXjgJnfOZs2QzAshPPMW1a5x/aOGl4=;
	b=cxgDGP+cR70l6C+QjaSkVLAPaX21+24B0jqwtA/4NjhvYMYu/mdd1yheUMlSh3y56YBSAZ
	3nkCdg6f+UJm+4Ltak8TfrH8xBzaF+mFtiLTt67MRAtTRhhUfxCuVXthS+onv19cj8aKCq
	jhiJiGLe9iFgH2+HtZT/QS+bFIl8G3w=
X-MC-Rep: binary re single
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-76-hCTbVyY1PxmNx3xrc49Enw-1; Mon, 30 Nov 2026 08:51:47 +0000
X-MC-Unique: hCTbVyY1PxmNx3xrc49Enw-1
X-Mimecast-MFC-AGG-ID: hCTbVyY1PxmNx3xrc49Enw_1796028706
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-836c416b236so154757177b3.0
        for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 00:51:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028706; x=1796633506;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZpTxJpJJbLySyXjgJnfOZs2QzAshPPMW1a5x/aOGl4=;
        b=O+FWP+DKA14D8i//Qnh5vzB1UFK5VwkWzLKCj+Alg1ZUXYE1j9dUk6ft7lfpxWIH+f
         N1ziwEnjE7sqPra6DPZw/cdDBYp14PiFW5ux1q/Jj0ugaClZ+bgeOihplWDq0JAGy0hT
         zQyuSGR+HcipH9MiXN9xfXrOQMYNtpvkAp4p5kLCvDW9il/4cWtAoeKNtpxC2HFVYKQ3
         lsNgh33wzmmY4XOnHaRwO+Q9+3DwVX2VjILA5dJqhhRTFQS7UH8RNbW5THdZqNPz8ldZ
         +rqotwKlMUm5RgBuTFfWAH2VNctHJlWthzNYd78BqTPMf4wJzWviuqlNuPjTzBQ+gckE
         q5ew==
X-Forwarded-Encrypted: i=1; AL+hErEbYNeg/WQBihzDA32eXvS1IWBu6WQlYZbu9vxSiTbTP8xqZnLW7RNhgdD5X5IgFumMiEzxaC5iY/Y0p+ukGQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/KMVuxJ9HjbZQXtEJNH4PJi/NNsepiYn0mnWlv73gzMeFELjMy
	2WYUCJjjpZ2bffuagdd6uhEM8UOryBkeVbamyADyGP/rDYX6oOsBFdiWvGK3c0SIDzo+Nd5myy+
	tQeISDNobb04Df2RO9SVOSUQ5Jex1IByOd1nDkusmh4emT721NJ3gDSG4pg5OoInrQs5LVlKH1u
	IN+3qBRScd0Yz0LZIwc2fMx7joeXlUh8UEdfYhTEzZEJg=
X-Gm-Gg: AZFdTZfn2AdFb8yWWLlHL4RTbP/VU9lA4SfBuS5ZY/1kYpz8HOG/h0llCkxiIPP04ds
	0DlxU+mTPkyIVrYaiHSYpXOnlOe56/tWxaqM7K923C6q/kVh82G7jvyVsdF8WrRwOevhHe+F6uU
	X1JhycmZ3UC2sS+H3EZxDxztCIJ2g3TmBrKUBkts+sZshhu8lfV2jg+vvJdi3u3ne5eVusjGAnE
	3Wlu0FhlE5NnxMH4rFVlj5fyiufA2XVeimf2GfVb6se2UfStF3S8gZlmNE=
X-Received: by 2002:a05:690e:12c1:b0:67d:c0d2:d1a4 with SMTP id 956f58d0204a3-67df43f2946mr12685152d50.24.1796028706458;
        Mon, 30 Nov 2026 00:51:46 -0800 (PST)
X-Received: by 2002:a05:690e:12c1:b0:67d:c0d2:d1a4 with SMTP id
 956f58d0204a3-67df43f2946mr12685141d50.24.1796028705892; Mon, 30 Nov 2026
 00:51:45 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261126080209.2898344-1-love09010224@uos.ac.kr>
 <CAJaqyWdLXzosXuFs8iafx0x1moGsOZuWuAQCJqCQUrOt++FCBQ@mail.gmail.com>
 <20261126032258-mutt-send-email-mst@kernel.org> <CAJaqyWcJe+sSudFs8aNvzLn5YR1wvCYTDRT3AhdPgfMQTRLCzQ@mail.gmail.com>
 <20261126062833-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261126062833-mutt-send-email-mst@kernel.org>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Mon, 30 Nov 2026 09:51:08 +0100
X-Gm-Features: Aa3M54q2nTl492ntEzkEdw5pq4SDYhTCEFmyi-Sd-Rj-iHZM5Q2zRDUHds7hmeI
Message-ID: <CAJaqyWc5wOnAoub2eUS5aSML6ZGockMUBxBitnF1Cp024WnShQ@mail.gmail.com>
Subject: Re: [PATCH] virtio_ring: reject unrepresentable split indirect tables
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Seojin An <love09010224@uos.ac.kr>, Jason Wang <jasowangio@gmail.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, virtualization@lists.linux.dev, 
	security@kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: UoMbVVTLRDr_CBna3QIfk9JaPsQSDMplRXA7nl25H40_1796028706
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 12:29=E2=80=AFPM Michael S. Tsirkin <mst@redhat.com=
> wrote:
>
> On Thu, Nov 26, 2026 at 09:41:31AM +0100, Eugenio Perez Martin wrote:
> > On Thu, Nov 26, 2026 at 9:24=E2=80=AFAM Michael S. Tsirkin <mst@redhat.=
com> wrote:
> > >
> > > On Thu, Nov 26, 2026 at 09:14:36AM +0100, Eugenio Perez Martin wrote:
> > > > On Thu, Nov 26, 2026 at 9:02=E2=80=AFAM Seojin An <love09010224@uos=
.ac.kr> wrote:
> > > > >
> > > > > Split descriptors store the next index as u16. alloc_indirect_spl=
it() can
> > > > > allocate a larger table, but virtqueue_add_split() feeds the trun=
cated next
> > > > > value back into its construction index. With more than 65,536 SG =
entries,
> > > > > the index wraps and later entries replace descriptors at the star=
t of the
> > > > > table. The device then consumes a chain different from the caller=
's SG
> > > > > sequence.
> > > > >
> > > > > Reject split indirect tables whose entry count exceeds the repres=
entable
> > > > > index range. Keep the existing compatibility policy that permits
> > > > > representable indirect chains longer than Queue Size, and leave p=
acked
> > > > > indirect descriptors unchanged.
> > > > >
> > > > > A virtio-gpu render client can reach this condition with a vmallo=
c-backed
> > > > > EXECBUFFER. In a no-vIOMMU QEMU/virgl guest, the resulting comman=
d
> > > > > substitution provided guest physical read/write and initial-names=
pace
> > > > > uid/euid 0. The virtio-gpu producer needs its own Queue-Size chec=
k because
> > > > > its current queue error path warns about an add failure but advan=
ces
> > > > > pending state and reports success.
> > > > >
> > > > > AI tools assisted the source audit, reproducer construction and p=
atch
> > > > > drafting.
> > > > >
> > > > > Fixes: 9fa29b9df32b ("virtio: indirect ring entries (VIRTIO_RING_=
F_INDIRECT_DESC)")
> > > > > Reported-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
> > > > > Reported-by: GEONWOO HAN <gunwoo9643@uos.ac.kr>
> > > > > Cc: stable@vger.kernel.org
> > > > > Signed-off-by: Seojin An <love09010224@uos.ac.kr>
> > > > > ---
> > > > >  drivers/virtio/virtio_ring.c | 14 ++++++++++++--
> > > > >  1 file changed, 12 insertions(+), 2 deletions(-)
> > > > >
> > > > > diff --git a/drivers/virtio/virtio_ring.c b/drivers/virtio/virtio=
_ring.c
> > > > > index f683a2d6a2002..ad9e52584fb52 100644
> > > > > --- a/drivers/virtio/virtio_ring.c
> > > > > +++ b/drivers/virtio/virtio_ring.c
> > > > > @@ -686,9 +686,19 @@ static inline int virtqueue_add_split(struct=
 vring_virtqueue *vq,
> > > > >
> > > > >         head =3D vq->free_head;
> > > > >
> > > > > -       if (virtqueue_use_indirect(vq, total_sg))
> > > > > +       if (virtqueue_use_indirect(vq, total_sg)) {
> > > > > +               /*
> > > > > +                * The core historically permits an indirect chai=
n to exceed the
> > > > > +                * queue size.  Preserve that policy, but do not =
let its 16-bit
> > > > > +                * split descriptor links wrap within the allocat=
ed table.
> > > > > +                */
> > > >
> > > > Seems like the same code path in the packed vqs also needs this che=
ck?
> > > >
> > > > Also, a question for everybody: is it really too late to forbid
> > > > indirect tables bigger than the queue size? It is not guaranteed th=
at
> > > > the device will be able to handle it anyway, should we just add a i=
f
> > > > (total_sg > vq.split.vring.num) return -E2BIG?
> > >
> > > It's not too late in that the spec forbids it.  But a bunch of driver=
s
> > > are broken, so for now the best place for this check is in the driver=
.
> > >
> >
> > Doesn't it make sense to add in virtio_ring as hardening? Fewer places
> > where we can miss the check.
>
>
> We can't because we don't know what will break.
>

Ok, what about spanning the change across two releases?

In the next release (7.5) prefix each individual call to add_sgs and
similar gets prefixed with the sanitization in individual patches, so
we can catch and revert individual drivers in -rc window. Then, move
the hardening to the virtio core in the release afterwards (7.6).

Would that work?

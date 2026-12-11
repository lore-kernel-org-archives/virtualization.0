Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972442;
	b=WDj3gj/mUd0KzwBo27iNDvDoM6SN4DkwlvoFpr/G6c+iz4p7c45th3mPHsIxrak7yimo
	 PNZGSGL8wUe77KQeN29EFUVQMi2YzN+QkJTyoe1OBBKkjj1w1Y+BtYgoaHVjMbRkHqFo8
	 PC8R1F70D1ae3mZLnUoW9te7jnjoAeJ/rpZQwkDVOAIkyxrAHDpoZVWHaCsxiZ5PvvAcx
	 AGTqBiwlbDwF1BMrTICAl9Y0Pb9lbiLOFC8MCS1OyjOgz0HAJoap07ePRZZM6V66AISjx
	 HyApc4ctw+oSoXdIbJqeKKaEJHqOqY//ivqBVNSC68sbT88+J+1OEY4U4SgFCzGoOCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972442;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=x8ftAYRaJoO987bHhirfIyFUpyPiAjzwZQSPxh/0Z+U=;
	b=HOHdhlmj2dP7nOft5Y/NVKLkWVFMP15mnxoJ/ph77E8NWU6NtLvGIiG5GBvCZXOEojeS
	 ydaXkNfl90rU/vlp/STnH/qG61gu8ixvkvKzwdjZb0UMJA0X81KHAWVcgLsp9TwTBwQPr
	 oB9BJyfST9/iZK9XegXEPFaQ1mHSZeX3wVHnp815MHQaSYNFOjmqUeXKfr9i82SE6tASv
	 sis4sBy+htPjAy/lBHZSAlyuiy/aAaU4+27V/urX3bE6UYH93t+AsI6yL973FP/nSt9Q4
	 4NiHGIryENnm0FKfqYUvK6qTG9riT7nXXY5JvrwcFCeZyKBMBQ56DFjIywx6lc8byrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bXckeuQL;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8099F606A31A
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 07:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8099F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bXckeuQL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796972440;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=x8ftAYRaJoO987bHhirfIyFUpyPiAjzwZQSPxh/0Z+U=;
	b=bXckeuQLh17t/8z4UD8yTO37pBvXX0W3TCZi9F2x3DvN88nE1/7OWUn+ZCzCYR3K2XVgB4
	t/OqmPGqxQ302ny0Xu3/0K5aIz00CKA9jNpn13TuKhhsfMH6aMfyrSTzIZnVQ29lrxul1W
	MjSgH1TTFgO3ogXyLj09vgRyjwWc+DA=
X-MC-Rep: binary re single
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com
 [209.85.167.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-517-A4No_DmVOoKIOhVOtgMrHg-1; Fri, 11 Dec 2026 07:00:38 +0000
X-MC-Unique: A4No_DmVOoKIOhVOtgMrHg-1
X-Mimecast-MFC-AGG-ID: A4No_DmVOoKIOhVOtgMrHg_1796972438
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-574f8578e48so844106b6e.2
        for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 23:00:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796972438; x=1797577238;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x8ftAYRaJoO987bHhirfIyFUpyPiAjzwZQSPxh/0Z+U=;
        b=J8u2z94JfcCyVl1uvH2Sl0h/sgPrKzyvgG7NgBTxx2CNZT8eIPuB136+3lb2M6wHcm
         HaJkMRdIl7PKNyuEaCa14cTWxIM/SvVNMv4HKXk/Zt9Fy0hKg/7iOxyHRC84fs84TJN8
         8vXbJlRnGJtemh2/OaOYcgz5gjlPMQjwwGjHB6EfY4xs29iuZI/VoE7LHHu1aigkPTtM
         wxtAtatHF3ehFV+evzpA4RBLZt2JmHJtO1psKf/SiKDUcostzUdQ2c8u+pWNtQtoBTuD
         6BGBKCveC20mYpAkKpyoNFdFnGCicB1ZU+tBPHQdy0/a9JN2SWF0S5TSjXUZYciWn+g3
         KM1A==
X-Forwarded-Encrypted: i=1; AL+hErEYJDQCJ+uH6U66q3wyDKdQv2JkuOcTj4r+vrgiYtspxgHXCjCBNqr62WGB8/aCGSou5eSC87ZXRNgrVpaW2Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z+5OPhMZ4TfxRMuYS30oeeVcYztVKRfzhYqL1nxWzF7xXVhE3WX
	m+owORYbOX5l7Yp5isnT0tmi/G6IREc6hnmlbPdG3sEDhl8crPsVZMn10k0u0fEcGaZuzKEgnX2
	Fr+AeOUKUpTU5lcP5PSWNBWawWRFJhc1MYF5g+PzAzwcSJetJmlc7U1gw5Em7C+71Yfxtd/ojrb
	LKObc5JtY/6tiFk0CluNTSUG1y5D6RS84QO4OZduvGTKU=
X-Gm-Gg: AZFdTZc20I5moIn9w0RcUdbb5faL8bkLhDKMrEJomBmtsSdVkr+lNyGrsaqqbgAFWQd
	MOG56x6X5TF+J5dLI5QS4AxrHswEUOrm2EXInC0TYAYdhFE6G8YVW/dMmfXsj32h2j9kWl+mZ2a
	2giozl2E97jVtPUAAOrcPEUPWREbm6OtZvc0TDJO2pvEKOF/wd/UnyBRjWxVeEZCPWm+1lGfq/g
	HwezzfyvZheIgD4
X-Received: by 2002:a05:6808:19a5:b0:55c:7ce:cb77 with SMTP id 5614622812f47-57fc6310dc7mr2010002b6e.36.1796972437967;
        Thu, 10 Dec 2026 23:00:37 -0800 (PST)
X-Received: by 2002:a05:6808:19a5:b0:55c:7ce:cb77 with SMTP id
 5614622812f47-57fc6310dc7mr2009974b6e.36.1796972437470; Thu, 10 Dec 2026
 23:00:37 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125083947.263216-1-afaria@redhat.com> <20261125083947.263216-2-afaria@redhat.com>
 <axcP1YaWJJ-6UrjX@redhat.com>
In-Reply-To: <axcP1YaWJJ-6UrjX@redhat.com>
From: Alberto Faria <afaria@redhat.com>
Date: Fri, 11 Dec 2026 07:00:00 +0000
X-Gm-Features: Aa3M54qOEAgfxIJCSugN7DQm35WrxN61pT_N7ed217iy7yWYlClR27iCxhj_NZI
Message-ID: <CAELaAXy52=SP_gfkyRA4CFwQykuojE9VdTVszMed50uCbL5Pyw@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] virtio_blk: add fua write support
To: Kevin Wolf <kwolf@redhat.com>
Cc: linux-block@vger.kernel.org, virtualization@lists.linux.dev, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jens Axboe <axboe@kernel.dk>, =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jason Wang <jasowangio@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: vawHYhtRqgakt_oIqQSBUjfZU91mzTNt8W-toZuhozY_1796972438
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 7:58=E2=80=AFPM Kevin Wolf <kwolf@redhat.com> wrote:
> Am 25.11.2026 um 09:39 hat Alberto Faria geschrieben:
> > Add the new virtio-blk request FUA flag uapi definitions and
> > corresponding virtio-blk support.
> >
> > Signed-off-by: Alberto Faria <afaria@redhat.com>
> > ---
> >  drivers/block/virtio_blk.c      | 29 +++++++++++++++++++++++++++--
> >  include/uapi/linux/virtio_blk.h | 13 +++++++++++--
> >  2 files changed, 38 insertions(+), 4 deletions(-)
> >
> > diff --git a/drivers/block/virtio_blk.c b/drivers/block/virtio_blk.c
> > index 2b462005cdb68..7ee2e6a6a591b 100644
> > --- a/drivers/block/virtio_blk.c
> > +++ b/drivers/block/virtio_blk.c
> > @@ -248,7 +248,10 @@ static blk_status_t virtblk_setup_cmd(struct virti=
o_device *vdev,
> >               return BLK_STS_NOTSUPP;
> >
> >       /* Set fields for all request types */
> > -     vbr->out_hdr.ioprio =3D cpu_to_virtio32(vdev, req_get_ioprio(req)=
);
> > +     if (virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS))
> > +             vbr->out_hdr.flags =3D 0;
> > +     else
> > +             vbr->out_hdr.ioprio =3D cpu_to_virtio32(vdev, req_get_iop=
rio(req));
> >
> >       switch (req_op(req)) {
> >       case REQ_OP_READ:
> > @@ -258,6 +261,11 @@ static blk_status_t virtblk_setup_cmd(struct virti=
o_device *vdev,
> >       case REQ_OP_WRITE:
> >               type =3D VIRTIO_BLK_T_OUT;
> >               sector =3D blk_rq_pos(req);
> > +             if ((req->cmd_flags & REQ_FUA) &&
> > +                 virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS) &&
> > +                 virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS_OUT_F=
UA))
>
> These two conditions repeat a few times. If you have to respin for some
> other reason, maybe worth having a virtblk_has_fua(vdev).

Will do.

> > +                     vbr->out_hdr.flags |=3D cpu_to_virtio32(vdev,
> > +                             BIT(VIRTIO_BLK_REQ_FLAG_OUT_FUA));
> >               break;
> >       case REQ_OP_FLUSH:
> >               type =3D VIRTIO_BLK_T_FLUSH;
> > @@ -1151,10 +1159,17 @@ cache_type_store(struct device *dev, struct dev=
ice_attribute *attr,
> >       virtio_cwrite8(vdev, offsetof(struct virtio_blk_config, wce), i);
> >
> >       lim =3D queue_limits_start_update(disk->queue);
> > +
> >       if (virtblk_get_cache_mode(vdev))
> >               lim.features |=3D BLK_FEAT_WRITE_CACHE;
> >       else
> >               lim.features &=3D ~BLK_FEAT_WRITE_CACHE;
> > +
> > +     if (virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS) &&
> > +         virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA) &&
> > +         !(lim.features & BLK_FEAT_ZONED))
> > +             lim.features |=3D BLK_FEAT_FUA;
>
> I don't think it causes any practical problems, but in case someone else
> knows that there is in fact one, I just want to point out that this code
> can in theory result in the unusual configuration of advertising
> BLK_FEAT_FUA, but not BLK_FEAT_WRITE_CACHE. The pattern in other drivers
> I looked at suggests that they would make BLK_FEAT_FUA dependent on
> virtblk_get_cache_mode(), too.

BLK_FEAT_FUA should get dropped afterwards in
queue_limits_commit_update_frozen() --> queue_limits_commit_update()
--> blk_validate_limits() if BLK_FEAT_WRITE_CACHE isn't advertised:

    int blk_validate_limits(struct queue_limits *lim)
    {
        ...
        if (!(lim->features & BLK_FEAT_WRITE_CACHE))
            lim->features &=3D ~BLK_FEAT_FUA;
        ...
    }

Thanks,
Alberto

>
> Both of my points shouldn't lead to incorrect behaviour, so:
>
> Reviewed-by: Kevin Wolf <kwolf@redhat.com>
>

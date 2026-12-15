Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797306427;
	b=fx9MJlO6J1COfNcEABTfqwHpZHlG5qelj7g8ZuIlPuDhmhE90Qd+QiPmjR1nQOv4i3m7
	 49GMcoppEjpymaLuTM0b+wIMw24kTYzKcePaHOXaeJEMU7751C2kbYt0et6BhxVrpm+2E
	 9Fu2nliaWs+xRDR36Lhs2Qu3r0Er7cWmeqUrGHR67eGdHBGg8LgLc9Whhvy9i0tlD/KNm
	 5Nr0Ha1R4kZ1T1tfznsIS2SEkRGIkJFyKoTCr/l1WhxcRBuXwOPAddQRw6Mxkc9bCkrEj
	 Jxrvvxs467/vfJh16d5NUWOtw5f5nXWJzal2edIVgEFv8cL1adwLHkQAzeVgk9xSIeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZGPuFADxQAaa4mn8231KJsLQMEVe85Jtem05vtzywOk=;
	b=IUwodtktWEuoUN+sf54jCkHq7kJZZ6/cs5t4a98FApXupVZEoS7AXC72Vyq5J2N1xGCr
	 eevfFie/OWQwtSzb7YDgRrhL6fhE/qvvz+H+oovQspt6nwx/tTBadD2swetxtX6kSRsjg
	 2omxgtsvC1/pw3rJY3I9Ce2fDjy/bj2crD1Y2olRp7x+f9WSecKJf+Fm02l5lth3PDVEZ
	 cWcR/C7DV3XAoLvFrTU2YkvyDRstiI//GTNM1fuG2T3tPHXvCOMhlQImK4Hvd+7bqRRWX
	 k5PaHxvgVNUIXNB8wWpsMAX7qe7080kEbneeEY+6aCBQ3a/C1qtbfwAYsVAt0sN1oOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DL0Lp6W8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A74F606A322
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 03:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A74F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DL0Lp6W8
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55c7445cf85so152751cf.1
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 19:47:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797306425; cv=none;
        d=google.com; s=arc-20260327;
        b=jUoiBzYAFxOgmvhNdJPsgsmND5AAn6VsHSLa1R+zZi3sDyYgM3IDH1QRpUaPuBxveN
         cPcKoPdGMkNX5ncJ9z7odQZr99bIZaPFqupATmz/kemkspN3RGAdoj6MnFPFez6FzLYD
         /K+DYZKydg9UI2HI6wKFfcO0uIch9WVlA7aLEb7ytvRLujtd6xglqfhXepubHYZq5LX2
         3gFps3ctb3EB1vAaWrLdj2dbE3hNVy2YHLuduDMNjuWHll7NllhxN/taorSKvW+UiUrU
         2BSOVnLMP/RfsImxpum/R/HKLMcij6yFNDTvwaiy1vvvHxaQdUjcFUxryxBSqE182i5S
         vVPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZGPuFADxQAaa4mn8231KJsLQMEVe85Jtem05vtzywOk=;
        fh=281uIgdEBcUmwgXAc++T1eN7Ll9t8hJsjNBrPmvqSes=;
        b=UUCwMiuyGD7KZL1V25ZnrQ/65YKl4wIMnGdoPTB5RfPhr8VgjT1mi5zpqT31IE+RXJ
         6XfKTs/t/iY9BcFTzMtlpsCQd8CevGJpN5rx3a4vERUBS5N+DS3BbozyoJxgb881fUZy
         SBmYu1g5HQeBCh2VEkFkkPupBU8vVSxozUoObTNJjDW6S7ULdhw0UjSDzudNrDpwOOuU
         sJCQ7LfuiI0bJHooxP86grBX8qsL3L6jMCZOIdfbkHgqnFc2rbArsQaOz6a2+wI7YkHE
         yl0fpgobNldpq/wgnaAMKQQ7ZpgtBurRtYgX0bRYi9J4cw/VB1bIAOwLcfzqIfBnSj9S
         GTsA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797306425; x=1797911225; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZGPuFADxQAaa4mn8231KJsLQMEVe85Jtem05vtzywOk=;
        b=DL0Lp6W8oxpqSVR8jMxPBX3LBQqiCT/PCjl3E8jP3heSEkMpPns4jnWyOXX5en3tZC
         +RUSRGVwsSEN/i4UJ/su9IqstRksVuqvZyPk5uby9X1N8PSEhr6zIgMZmekzAE0SWRSg
         anJVKbg+es5pBGVjpdApTcjzIcg7VaiaWltm0d/4Mq8e7y+PZPY1AquopDufId0m9Si0
         9pG0je0pgop4DJMDVqkLde2fw7PRQY7NgW3BT781C9krDNZSQOQGXgACFDWjF320vTCt
         2FsLvjdXbftpgqCRC4aMGc6U0JOYh/X8/72RCAMlSYDa5I95+f+iX+4ZzoJwBCqFuBt2
         K4Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797306425; x=1797911225;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGPuFADxQAaa4mn8231KJsLQMEVe85Jtem05vtzywOk=;
        b=VyUBABkA88zJpqYoONQGJBgdeXciTSibIduRxzDCgpxee7K82RMkYHLwpjF/3gGFT2
         d70ruV/IDhlVWEt63+x0ALcND4AyS3BnW0BWbwf2wZJnsI2iAhVHOzDnJeRGApb6Kao0
         FmwlQQuAOceB7Of0Onszg6uCmD1m1AwOTWlHLiO8kJwQ6CaDq66T9u2+iOT3twe4OVZV
         O9kXqfOrTdMCJtG1umFubqabdhZZQ1aTRS+IEih+wZuoGyyoMhYBWvw2V/ZZfvSyx8r9
         Hrbq2vf6QAXKtPnmEW+X5n5F7qdRYNP0d34VZ7NlhhfWhWsNupgbFYIY6a8phx5u3szL
         H7HA==
X-Forwarded-Encrypted: i=1; AL+hErFfBTakdom3huPYVpsMXRBdyLy4xwU4yA2Y76LFz65tpjl8gcZYGxtNBfPO8FYi1nUPkKyZRDdLH3nlZ22k0Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z+EQ+r9lBYsB9RMUQTH7y5yrQF6g9S2N3kQ1LAyUIcpAtCOI9lz
	DxKtsUa0PWIK/keuhn6DVyB8XjN+Up9sycntC+d8ldJMB/VCQgMXfKtRm8+JVuPLnbwR9azlU8H
	mLToIJOQIaVw6a8PrWpnQUa7Rfk7Gm7IOc1hjuCie
X-Gm-Gg: AZFdTZcavnBnQ90wy04L6tvjcn0H6N7kpShNTfoEANcTe9tK2Yvh7jUxrFwrq8RSdNf
	eLgC3QZ3ruACqkk3FxPyNmsKEv8ie6k6G2M3r+hYK/58zUF8YMyDT70+mNNLBK0r/XStDtJxPWI
	K0VhLa6vucjsGYc/jXfoIWGSC+VJ5/2jaTe8JLJ9nMwkxu6RNwrWhZ+2jjdYxCqWWyoD+lzuT6r
	/2UWjPtJFUNQo8N0IUvQB7z6nik2nr5i5rq0TunokZmyOl60s0pNHXELkNC5iLKJyPPlJfrDaYn
	PR7035qoLLPYtAo8nS1+fOcMJAjRBe+J7hsQ9esXO0U9HF5L14SiHGL8fNGtdPnU9loW/VNZfXG
	bOA2ATsK4Khp4b18aErT0vGmCWSBX5bvWkbfiocwIU2l2sc52Ig2AjvE+x9sp08zpOBSOJoTw4d
	doLn3oUbD/m0or9UiWQ9oGtzP4og3FU5z+UAGU+B0bCrhXkA==
X-Received: by 2002:a05:622a:992:b0:55e:369e:5cdb with SMTP id
 d75a77b69052e-5602f3acd0cmr6019451cf.16.1797306424799; Mon, 14 Dec 2026
 19:47:04 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
 <20261214030448.2826328-5-souravpanda@google.com> <20261214162237-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261214162237-mutt-send-email-mst@kernel.org>
From: Sourav Panda <souravpanda@google.com>
Date: Mon, 14 Dec 2026 19:46:53 -0800
X-Gm-Features: Aa3M54o1Vjxn-evnOxdHY9-W5Gwj5_1pSlgIQzXy-9cZA0eQEmOHwN3Tw9G5kEc
Message-ID: <CANruzcRZB-kmLP=VWMR4cakSXWB8imVquJAcX+OAaxB886PEJw@mail.gmail.com>
Subject: Re: [PATCH 4/7] virtio_pmem: add VIRTIO_PMEM_F_DISCARD
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, iweiny@kernel.org, jack@suse.cz, 
	xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 1:23=E2=80=AFPM Michael S. Tsirkin <mst@redhat.com>=
 wrote:
>
> On Mon, Dec 14, 2026 at 03:04:45AM +0000, Sourav Panda wrote:
> > A virtio-pmem guest can ask the host to flush the region, but it cannot
> > tell the host that part of the region is no longer needed.  The host ha=
s
> > to preserve every page the guest ever touched for as long as the device
> > exists.
> >
> > Add a discard request, negotiated with a new feature bit
> > VIRTIO_PMEM_F_DISCARD.  The device advertises two config fields:
> > discard_granularity, the alignment in bytes that offsets and lengths
> > must respect, and max_discard_extents, the number of extents it accepts
> > per request.  A request carries a count followed by {offset, len}
> > extents relative to the start of the region.  The device validates ever=
y
> > extent before it releases anything and completes the request once all
> > of them are released, after which the guest reads zeroes from those
> > ranges.  The status word, so far only zero or non-zero, gets named
> > values so the device can tell an invalid request from an I/O error.
> >
> > The driver does not trust the advertised values.  A granularity that is
> > not a power of two or is smaller than PAGE_SIZE, or an extent count of
> > zero, turns the feature off, both when features are validated and when
> > the config is read again in probe.  A discard status the driver does no=
t
> > know is treated as -EIO.  Flush is unchanged and still turns any non-ze=
ro
> > status into -EIO.
> >
> > Discard requests go through virtio_pmem_submit() like flushes and are
> > serialized with them by flush_lock.  A call with more ranges than the
> > device accepts is split into several requests, so a failure part way
> > through leaves the earlier requests applied.
> >
> > The request is installed as the discard operation of the nd_region, so
> > device-dax can use it in a later patch without knowing about virtio.
> >
> > Signed-off-by: Sourav Panda <souravpanda@google.com>
> > ---
> >  drivers/nvdimm/nd_virtio.c       | 81 +++++++++++++++++++++++++++++++-
> >  drivers/nvdimm/virtio_pmem.c     | 31 ++++++++++++
> >  drivers/nvdimm/virtio_pmem.h     |  5 ++
> >  include/uapi/linux/virtio_pmem.h | 49 ++++++++++++++++++-
>
> Please note any changes to this file need to be
> accompanied by a virtio spec patch and sent to
> virtio TC mailing list.
>
> We do not want feature bit conflicts, they are way too painful.
>

Yep, my apologies. Thanks for the guidance. Here you go:

https://lore.kernel.org/all/20261215034222.3075178-1-souravpanda@google.com=
/

>
> >  4 files changed, 163 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/nvdimm/nd_virtio.c b/drivers/nvdimm/nd_virtio.c
> > index b99679611f5c8..1b13d68f2ca0c 100644
> > --- a/drivers/nvdimm/nd_virtio.c
> > +++ b/drivers/nvdimm/nd_virtio.c
> > @@ -38,7 +38,7 @@ static bool virtio_pmem_req_done(struct virtio_pmem_r=
equest *req)
> >
> >  static void virtio_pmem_complete_err(struct virtio_pmem_request *req)
> >  {
> > -     req->resp.ret =3D cpu_to_le32(1);
> > +     req->resp.ret =3D cpu_to_le32(VIRTIO_PMEM_RESP_TYPE_EIO);
> >       virtio_pmem_signal_done(req);
> >  }
> >
> > @@ -128,7 +128,7 @@ void virtio_pmem_host_ack(struct virtqueue *vq)
> >       while ((req_data =3D virtqueue_get_buf(vq, &len)) !=3D NULL) {
> >               virtio_pmem_clear_inflight(vpmem, req_data);
> >               virtio_pmem_wake_one_waiter(vpmem);
> > -             if (READ_ONCE(vpmem->broken))
> > +             if (READ_ONCE(vpmem->broken) || len < sizeof(req_data->re=
sp))
> >                       virtio_pmem_complete_err(req_data);
> >               else
> >                       virtio_pmem_signal_done(req_data);
> > @@ -138,6 +138,22 @@ void virtio_pmem_host_ack(struct virtqueue *vq)
> >  }
> >  EXPORT_SYMBOL_GPL(virtio_pmem_host_ack);
> >
> > +/* Translate a VIRTIO_PMEM_RESP_TYPE_* wire status into an errno. */
> > +static int virtio_pmem_resp_to_errno(u32 ret)
> > +{
> > +     switch (ret) {
> > +     case VIRTIO_PMEM_RESP_TYPE_OK:
> > +             return 0;
> > +     case VIRTIO_PMEM_RESP_TYPE_EINVAL:
> > +             return -EINVAL;
> > +     case VIRTIO_PMEM_RESP_TYPE_ENOTSUP:
> > +             return -EOPNOTSUPP;
> > +     case VIRTIO_PMEM_RESP_TYPE_EIO:
> > +     default:
> > +             return -EIO;
> > +     }
> > +}
> > +
> >  /*
> >   * Submit one request buffer to the device and wait for the host to co=
mplete
> >   * it.  Takes ownership of @req_data and drops the caller's kref befor=
e
> > @@ -282,6 +298,67 @@ static int virtio_pmem_flush(struct nd_region *nd_=
region)
> >       return status ? -EIO : 0;
> >  }
> >
> > +struct virtio_pmem_discard_request {
> > +     struct virtio_pmem_request base;
> > +     struct virtio_pmem_discard_req dreq;
> > +};
> > +
> > +/* virtio_pmem_req_release() frees the allocation through &base */
> > +static_assert(offsetof(struct virtio_pmem_discard_request, base) =3D=
=3D 0);
> > +
> > +/**
> > + * virtio_pmem_discard - ask the host to release the backing of ranges
> > + * @nd_region: region created by virtio_pmem_probe()
> > + * @ranges: physical address ranges (inclusive end), validated by
> > + *          nvdimm_discard()
> > + * @nr: number of ranges
> > + *
> > + * Sends the ranges in requests of at most vpmem->max_discard_extents
> > + * extents.  The host releases all extents of a request, or none if it
> > + * rejects one, before completing it; the ranges then read back as zer=
oes.
> > + * A failure leaves the requests sent before it applied.
> > + *
> > + * Return: 0 on success, -ENOMEM, or the error reported by the host.
> > + */
> > +int virtio_pmem_discard(struct nd_region *nd_region, const struct rang=
e *ranges,
> > +                     unsigned int nr)
> > +{
> > +     struct virtio_device *vdev =3D nd_region->provider_data;
> > +     struct virtio_pmem *vpmem =3D vdev->priv;
> > +     struct virtio_pmem_discard_request *vreq;
> > +     unsigned int i, chunk;
> > +     u32 status;
> > +     int err;
> > +
> > +     for (; nr; ranges +=3D chunk, nr -=3D chunk) {
> > +             chunk =3D min(nr, vpmem->max_discard_extents);
> > +             vreq =3D kzalloc(struct_size(vreq, dreq.extents, chunk),
> > +                            GFP_NOIO);
> > +             if (!vreq)
> > +                     return -ENOMEM;
> > +
> > +             vreq->dreq.type =3D cpu_to_le32(VIRTIO_PMEM_REQ_TYPE_DISC=
ARD);
> > +             vreq->dreq.count =3D cpu_to_le16(chunk);
> > +             for (i =3D 0; i < chunk; i++) {
> > +                     vreq->dreq.extents[i].offset =3D
> > +                             cpu_to_le64(ranges[i].start - vpmem->star=
t);
> > +                     vreq->dreq.extents[i].len =3D
> > +                             cpu_to_le64(range_len(&ranges[i]));
> > +             }
> > +
> > +             err =3D virtio_pmem_submit(vpmem, &vreq->base, &vreq->dre=
q,
> > +                                      struct_size(&vreq->dreq, extents=
,
> > +                                                  chunk), &status);
> > +             if (err)
> > +                     return err;
> > +             err =3D virtio_pmem_resp_to_errno(status);
> > +             if (err)
> > +                     return err;
> > +     }
> > +     return 0;
> > +}
> > +EXPORT_SYMBOL_GPL(virtio_pmem_discard);
> > +
> >  static void virtio_pmem_flush_work(struct work_struct *work)
> >  {
> >       struct virtio_pmem_flush_work *flush;
> > diff --git a/drivers/nvdimm/virtio_pmem.c b/drivers/nvdimm/virtio_pmem.=
c
> > index 3e06ff34c4afc..f654c4b0af283 100644
> > --- a/drivers/nvdimm/virtio_pmem.c
> > +++ b/drivers/nvdimm/virtio_pmem.c
> > @@ -45,9 +45,22 @@ static void virtio_pmem_del_vqs(struct virtio_pmem *=
vpmem)
> >       vpmem->req_vq =3D NULL;
> >  }
> >
> > +/* Read the discard parameters; false if the device advertises unusabl=
e ones */
> > +static bool virtio_pmem_discard_config(struct virtio_device *vdev,
> > +                                    u64 *granularity, u32 *max_extents=
)
> > +{
> > +     virtio_cread_le(vdev, struct virtio_pmem_config, discard_granular=
ity,
> > +                     granularity);
> > +     virtio_cread_le(vdev, struct virtio_pmem_config, max_discard_exte=
nts,
> > +                     max_extents);
> > +     return nvdimm_discard_granularity_valid(*granularity) && *max_ext=
ents;
> > +}
> > +
> >  static int virtio_pmem_validate(struct virtio_device *vdev)
> >  {
> >       struct virtio_shm_region shm_reg;
> > +     u64 granularity;
> > +     u32 max_extents;
> >
> >       if (virtio_has_feature(vdev, VIRTIO_PMEM_F_SHMEM_REGION) &&
> >               !virtio_get_shm_region(vdev, &shm_reg, (u8)VIRTIO_PMEM_SH=
MEM_REGION_ID)
> > @@ -56,6 +69,13 @@ static int virtio_pmem_validate(struct virtio_device=
 *vdev)
> >                               VIRTIO_PMEM_SHMEM_REGION_ID);
> >               __virtio_clear_bit(vdev, VIRTIO_PMEM_F_SHMEM_REGION);
> >       }
> > +     if (virtio_has_feature(vdev, VIRTIO_PMEM_F_DISCARD) &&
> > +         (!vdev->config->get ||
> > +          !virtio_pmem_discard_config(vdev, &granularity, &max_extents=
))) {
> > +             dev_notice(&vdev->dev,
> > +                        "invalid discard config, disabling discard\n")=
;
> > +             __virtio_clear_bit(vdev, VIRTIO_PMEM_F_DISCARD);
> > +     }
> >       return 0;
> >  }
> >
> > @@ -66,6 +86,8 @@ static int virtio_pmem_probe(struct virtio_device *vd=
ev)
> >       struct virtio_pmem *vpmem;
> >       struct resource res;
> >       struct virtio_shm_region shm_reg;
> > +     u64 granularity;
> > +     u32 max_extents;
> >       int err =3D 0;
> >
> >       if (!vdev->config->get) {
> > @@ -133,6 +155,14 @@ static int virtio_pmem_probe(struct virtio_device =
*vdev)
> >       }
> >
> >       ndr_desc.flush =3D async_pmem_flush;
> > +     /* The config is read again here, so it is checked again */
> > +     if (virtio_has_feature(vdev, VIRTIO_PMEM_F_DISCARD) &&
> > +         virtio_pmem_discard_config(vdev, &granularity, &max_extents))=
 {
> > +             vpmem->max_discard_extents =3D
> > +                     min_t(u32, max_extents, ND_DISCARD_MAX_RANGES);
> > +             ndr_desc.discard =3D virtio_pmem_discard;
> > +             ndr_desc.discard_granularity =3D granularity;
> > +     }
> >       ndr_desc.provider_data =3D vdev;
> >       set_bit(ND_REGION_PAGEMAP, &ndr_desc.flags);
> >       set_bit(ND_REGION_ASYNC, &ndr_desc.flags);
> > @@ -219,6 +249,7 @@ static int virtio_pmem_restore(struct virtio_device=
 *vdev)
> >
> >  static unsigned int features[] =3D {
> >       VIRTIO_PMEM_F_SHMEM_REGION,
> > +     VIRTIO_PMEM_F_DISCARD,
> >  };
> >
> >  static struct virtio_driver virtio_pmem_driver =3D {
> > diff --git a/drivers/nvdimm/virtio_pmem.h b/drivers/nvdimm/virtio_pmem.=
h
> > index 81082a4a215b3..82377a1ffe902 100644
> > --- a/drivers/nvdimm/virtio_pmem.h
> > +++ b/drivers/nvdimm/virtio_pmem.h
> > @@ -68,10 +68,15 @@ struct virtio_pmem {
> >       /* Memory region information */
> >       __u64 start;
> >       __u64 size;
> > +
> > +     /* Extents per discard request, set if VIRTIO_PMEM_F_DISCARD is u=
sed */
> > +     u32 max_discard_extents;
> >  };
> >
> >  void virtio_pmem_host_ack(struct virtqueue *vq);
> >  void virtio_pmem_mark_broken(struct virtio_pmem *vpmem);
> >  void virtio_pmem_drain(struct virtio_pmem *vpmem);
> >  int async_pmem_flush(struct nd_region *nd_region, struct bio *bio);
> > +int virtio_pmem_discard(struct nd_region *nd_region, const struct rang=
e *ranges,
> > +                     unsigned int nr);
> >  #endif
> > diff --git a/include/uapi/linux/virtio_pmem.h b/include/uapi/linux/virt=
io_pmem.h
> > index ede4f3564977d..2698f7a7410a2 100644
> > --- a/include/uapi/linux/virtio_pmem.h
> > +++ b/include/uapi/linux/virtio_pmem.h
> > @@ -17,6 +17,11 @@
> >  /* Feature bits */
> >  /* guest physical address range will be indicated as shared memory reg=
ion 0 */
> >  #define VIRTIO_PMEM_F_SHMEM_REGION 0
> > +/*
> > + * Device supports VIRTIO_PMEM_REQ_TYPE_DISCARD: the guest can ask the=
 host
> > + * to release the backing store of ranges of the pmem region.
> > + */
> > +#define VIRTIO_PMEM_F_DISCARD 1
> >
> >  /* shmid of the shared memory region corresponding to the pmem */
> >  #define VIRTIO_PMEM_SHMEM_REGION_ID 0
> > @@ -24,12 +29,29 @@
> >  struct virtio_pmem_config {
> >       __le64 start;
> >       __le64 size;
> > +     /*
> > +      * Valid when VIRTIO_PMEM_F_DISCARD is negotiated:
> > +      * @discard_granularity: power-of-2 byte alignment (>=3D PAGE_SIZ=
E) for
> > +      *   discard extent offsets and lengths.
> > +      * @max_discard_extents: maximum number of extents per discard re=
quest,
> > +      *   1..65535 (virtio_pmem_discard_req.count is 16 bits wide).
> > +      */
> > +     __le64 discard_granularity;
> > +     __le32 max_discard_extents;
> > +     __le32 reserved;
> >  };
> >
> >  #define VIRTIO_PMEM_REQ_TYPE_FLUSH      0
> > +#define VIRTIO_PMEM_REQ_TYPE_DISCARD    1
> > +
> > +/* Host return status (struct virtio_pmem_resp.ret) */
> > +#define VIRTIO_PMEM_RESP_TYPE_OK     0
> > +#define VIRTIO_PMEM_RESP_TYPE_EIO    1
> > +#define VIRTIO_PMEM_RESP_TYPE_EINVAL 2
> > +#define VIRTIO_PMEM_RESP_TYPE_ENOTSUP        3
> >
> >  struct virtio_pmem_resp {
> > -     /* Host return status corresponding to flush request */
> > +     /* Host return status corresponding to the request */
> >       __le32 ret;
> >  };
> >
> > @@ -38,4 +60,29 @@ struct virtio_pmem_req {
> >       __le32 type;
> >  };
> >
> > +struct virtio_pmem_discard_extent {
> > +     /* byte offset relative to the start of the pmem region */
> > +     __le64 offset;
> > +     /* number of bytes, non-zero */
> > +     __le64 len;
> > +};
> > +
> > +/*
> > + * VIRTIO_PMEM_REQ_TYPE_DISCARD request.  Offsets and lengths must be
> > + * multiples of virtio_pmem_config.discard_granularity, and @count mus=
t be
> > + * in 1..virtio_pmem_config.max_discard_extents.  The device validates=
 every
> > + * extent before releasing any backing store (e.g. fallocate(FALLOC_FL=
_PUNCH_HOLE)
> > + * on the host file) and only completes the request once all extents h=
ave
> > + * been released; subsequent guest reads of the ranges return zeroes.
> > + */
> > +struct virtio_pmem_discard_req {
> > +     /* VIRTIO_PMEM_REQ_TYPE_DISCARD */
> > +     __le32 type;
> > +     /* reserved, must be zero */
> > +     __le16 flags;
> > +     /* number of valid entries in @extents */
> > +     __le16 count;
> > +     struct virtio_pmem_discard_extent extents[];
> > +};
> > +
> >  #endif
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >

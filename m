Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971970;
	b=TnlH4CZVtyMrDlgFx2LzW149VQ6m4focRfJYIzuJSYDhWyaJyD8Lb1ou6q5o3KmixQOf
	 R2DvPTJPcEwgLgyn+QihTbkqESP84l0fFKGr0vODEvu+UgdyExF9L2u0cHrt330AA4YCx
	 qmJNEV2Iecdpc7XjQcz8G0KO7aQ8QAL7MsV+LPVPojY/KUltPs9PnGINJdFt8qAon5RlF
	 aSXmW4J1F/n77NYt//dK4axezZGV84vk4f8iFIksABBL90DwqhzKxRLOxJ4GtK5j7gu6W
	 6zujGE/bQMbhJt+VnMV6zzFzm0euSUdGgIC93W6O5zAXFkJql/Q1aS6Os/cdasg7gTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971970;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=HBfxKyCjlqMBhgavACwafXwePRnrBX/NL4bGKbD4Fsk=;
	b=ywGpesWggy6sSbxfCLuexzB4a96czxhdA+DYwbimdXpC5HOX+9N+6vQoGmNhGbv5wh5a
	 fXnACy0yqK/CUUr/oE+SqjEmzL30Al85GqvaXtFUqd1dqEr5/CWlwuwXUtv06PfAI5EIB
	 AmWNyup2IZ8iAS6PA5glVYqGQ6v0y1l/+G0D9x03B0Wf81ZJ348jvswd2a89qwuKNNDFQ
	 qJQ/MtPFxxeAVoatVN7YY2l47PHQFjuafMdhZSjWgo4fe88tMVbGEtGlHm5xBFvRI8jg4
	 CH4c8Oj3CwbcYN1nXMjj2B4M6fsY6Ya7ocKQ7mR7cKjyC75FPEOuVXy5N7F7q17SEkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UTlkZlTy;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE5E2606A31A
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 06:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE5E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UTlkZlTy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796971968;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HBfxKyCjlqMBhgavACwafXwePRnrBX/NL4bGKbD4Fsk=;
	b=UTlkZlTyY2CMIG6d61tBMU38aUJuY4G7gxUu+uzupoPf6vQNid1OiC47OU/z8yqps58Y3y
	3/l18Iz7evlKJwJBjMxf7gXTwr4TpNhkPHRwndh62m82KWIj73BcMdvvaGshheyAB7dD9i
	puJ5jXe08w1ndY05Znghjb1dMlbs0+g=
X-MC-Rep: binary re single
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com
 [209.85.167.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-596-WsS9ZeXkPh6ITpHKTTHX7A-1; Fri, 11 Dec 2026 06:52:46 +0000
X-MC-Unique: WsS9ZeXkPh6ITpHKTTHX7A-1
X-Mimecast-MFC-AGG-ID: WsS9ZeXkPh6ITpHKTTHX7A_1796971966
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57e3f40cc16so537769b6e.3
        for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 22:52:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796971966; x=1797576766;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HBfxKyCjlqMBhgavACwafXwePRnrBX/NL4bGKbD4Fsk=;
        b=Fxr4TBjBET1D6ynaI0llEbhvAciD+d9Tt2Y06jom/M7jSAieZjSb7So2vWGDzAKi8S
         EPw/iFWAnF9oaLtM6PIhHF3VfsNWvyuXeKQCygFsHGSRT0hKMi6eUNeLu8bZRaZisjxA
         Lx/ToATO1y/JJIPK8/lOEWu5lCcSpfd5qDH2XbLNZ28/uZZO+pJ1RHZ53fEmJ5FzvONt
         K7lieK6szFRsaJLsY9WTZI5B2qQE6BzeR2Ht9ATzOVSzA5r4wHiQgurp8rPg8l/9To1h
         apH3vQjCLybrwBNORUVZ1lMeO3GpBFiOzO1SHSSDhghrinT7rTQsM9Slx2GB6YYtJOxu
         Prpg==
X-Forwarded-Encrypted: i=1; AL+hErE3RgpuGC7yvcxX62sOsHLfDAzCL2w90Dvan3oXJ2CsGJalL8gqOQ0zJhVrdP7eDYgFD2J5t6dTcpMmx8XY+A==@lists.linux.dev
X-Gm-Message-State: APuU4Z/ZwdNcz2392QOvFkMOyQH5S4nRpfRv1I8OkAhWlPaMoO64cP7Z
	90aB8jz62Ea5/vgf22UUknOSbjqk7nFJ6FJLqMAfyjZZ1KDkQ9HinlhifZ/zPDfgW3KuEXOt6kE
	bjULjYMNrHYx3vZYwgh7cyYT2z+gqZ/+a0E1vVk13CTKgeAgCgRtj3L7aSpr0U7jmX9wKaZ+CHw
	q6iF8zLJe5vIPlmfiYyBv9f0dmPBkMLYMR8Ja2yoqCXbs=
X-Gm-Gg: AZFdTZejkC5phezixuon5nHP8kw2KR8Zp54shdm7RQJilZ++NNq0Y/7CvsZqUgg42Qe
	7b9ZmeqdaN5pEk2jprfxYUF91LPFf3A+5RfaRfa/LYTMs3+Ql77CdnYtE+t6zFp4mIpIRBa89S4
	QJ03fjn7/gSkHBPfrpMt/bX9DOAfSjFwpi9WRb/4+gyE3/0j3G3Olb/AfZldoXuq0GVNRFkwDll
	lXJoiJioL2loDQE
X-Received: by 2002:a05:6808:6717:b0:573:4ad5:7e4d with SMTP id 5614622812f47-57fc6321094mr1806738b6e.35.1796971965777;
        Thu, 10 Dec 2026 22:52:45 -0800 (PST)
X-Received: by 2002:a05:6808:6717:b0:573:4ad5:7e4d with SMTP id
 5614622812f47-57fc6321094mr1806723b6e.35.1796971965370; Thu, 10 Dec 2026
 22:52:45 -0800 (PST)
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
 <ad36d8e4-27af-4c6a-b3af-984118434797@wdc.com> <CAELaAXwH8-gn+nuD96gDSeKZMgKZjX22Q-hVywXbQL8si6S1Pw@mail.gmail.com>
 <6c33dae1-2f63-4583-b322-bc4c4139e25c@kernel.org>
In-Reply-To: <6c33dae1-2f63-4583-b322-bc4c4139e25c@kernel.org>
From: Alberto Faria <afaria@redhat.com>
Date: Fri, 11 Dec 2026 06:52:09 +0000
X-Gm-Features: Aa3M54pEVOoyxXrZof9GfBwMhH3zS4UOYrXzh2AxfZixL1YiLqUWJ5roZ4VjbpQ
Message-ID: <CAELaAXwVLR98E=YrpBpcgcyhb3-PGw6V7zrkJnf98sztHLR6fQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] virtio_blk: add fua write support
To: Damien Le Moal <dlemoal@kernel.org>
Cc: Johannes Thumshirn <johannes.thumshirn@wdc.com>, linux-block@vger.kernel.org, 
	virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jens Axboe <axboe@kernel.dk>, =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jason Wang <jasowangio@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: eCuSrxIxe3OZb1MtIE2EGSNXxdiDb4F0zsuG-3HjR94_1796971966
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 10:03=E2=80=AFPM Damien Le Moal <dlemoal@kernel.org=
> wrote:
> On 11/25/26 18:16, Alberto Faria wrote:
> > On Wed, Nov 25, 2026 at 9:07=E2=80=AFAM Johannes Thumshirn
> > <johannes.thumshirn@wdc.com> wrote:
> >> On 11/25/26 9:39 AM, Alberto Faria wrote:
> >>> +     /*
> >>> +      * Do not advertise FUA when the device is zoned, since we
> >>> +      * would not be able to handle it on REQ_OP_ZONE_APPEND.
> >>> +      */
> >>> +     if (virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS) &&
> >>> +         virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA) &&
> >>> +         !(lim.features & BLK_FEAT_ZONED))
> >>> +             lim.features |=3D BLK_FEAT_FUA;
> >>> +
> >>
> >> Can you elaborate why?
> >
> > The virtio spec currently only defines FUA for OUT requests, so there
> > would be no way to pass on the REQ_FUA to the device on a zone append.
>
> Still very confused. What does OUT requests mean ? Is it the data transfe=
r
> direction (device to host)? If yes and an OUT request indicates a "read",=
 then
> why single out zone append? Why not all write commands?

I meant VIRTIO_BLK_T_OUT reqs as defined in the virtio spec, i.e.
regular writes. I'll improve the comment.

Thanks,
Alberto

> If on the other hand this flags indicates that the command cdb is one way=
 only
> and cannot return data (e.g. the written location that zone append return=
s),
> then OK, I understand. But the comment should clarify that.
>
> --
> Damien Le Moal
> Western Digital Research
>

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114167;
	b=zgjMIQoVv3ZRZv57Ws7wK8GUv/by5lg2tnmtNu9oWxIlgcUIxYP4jNjs3/dnByClQA2n
	 Zta/FEhQwvacDZU0WGV0sjNkr6C/JEn+QBTtFsZ0AIKvlZlIDuhNeJlbBFinn43UBUe5L
	 LiWCiKbPPIFyioScB1IgAGIqoXUYuwBYQG1uJQJF3O/Xo7wkTg52S/DclVLO6xAs0a3Py
	 3WnYJmfXzR+tQTXIRCX8hPGnZje4gMfCHUzEASJ9jbtVclFI8eI1Xt2x6T5wSNgg9hYeG
	 bgRaCzPaf6+7rGhzfukyzk3FqPPo/cdM0pSyOMK5Quwi+fZiiHoasyz3e+bZDckDAug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114167;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=cuNeQi7CkYmaE3H+K9DSIw3LGRQegNpl/B/9V2g0MaU=;
	b=toj415yIRRqySmeChWU3O/cDRN7ZnIK9dtbSWgnPvKElV0Xmk9EoSTYGpoMxizEvtaHp
	 Ubr9d8kmE30hNLvl0RGUSkRfW5d3Q8Vb9FCVT0qa2ve2fKaXsiw3qMkijjtnKvgCqdOvQ
	 OCdu4neTSBoDdt/0ni0O7RLNcYwcSgGByABpGxZj82Nn12HhWkfbyFZ4pgrEejiFtRK7g
	 hCQLuO85yYCzbk4vpEM+dYJMUGUtzLTLtPOuuH6Rhsc3IEI8EpHPY3FQ7JUKJNu48eTqH
	 cGpCWBZxEuc47JhzovBBLyhEzsk/k0Y+H9v8GEYY1CfvfMtbx17C+urVy0l+Ecx57vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QW2kb9k1;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3321606A31A
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 08:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3321606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QW2kb9k1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796114165;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cuNeQi7CkYmaE3H+K9DSIw3LGRQegNpl/B/9V2g0MaU=;
	b=QW2kb9k1BHB3nWitEkhb1l0gxs0umBRkoXfylf2IIKlkdBvAQ9oY4//ymrIC/fqzrF6lE3
	//Lf6F8jHJDv9n7Ppcus4bh3gQhZWZGyi8sw/sM6fNvSrpiX0M1mswpqEvDavXOh2wrX1P
	2JDGEtiFTEF1i1X1hMu1kJ3iUpp3r4g=
X-MC-Rep: binary re single
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com
 [74.125.224.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-596-5b4XVXFRP0y3CHpYm0ivUw-1; Tue, 1 Dec 2026 08:36:03 +0000
X-MC-Unique: 5b4XVXFRP0y3CHpYm0ivUw-1
X-Mimecast-MFC-AGG-ID: 5b4XVXFRP0y3CHpYm0ivUw_1796114163
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-6768601940bso18441219d50.1
        for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 00:36:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114163; x=1796718963;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cuNeQi7CkYmaE3H+K9DSIw3LGRQegNpl/B/9V2g0MaU=;
        b=wHfNDrl9jRi8JR7N2VUM1RvCTU3OU0IZ0CDzeNGDkz58UpCcfXosNUZyxo6rSbe83C
         f8MgrQNL/yT2tvsQrnWBYGwdXkqEyjlh5ooeRcSatVubO3Xb9+aEO7TDvHrI17nV7D2H
         aKr4jKCWJCdKo1sMuzxGzh7TjMiK5oOfV0Bab//0c6nKWenwsFw1gjlTsfyucZs7tyV2
         MlbeeOFqhts++1oh3IgrYOT/v2ZMpBF1qe7KjeR0aYvIxCuWH4WWYenBbImy9qa9ALk/
         /+vTJdScf329VAdvhD6O6tg/bYGXIxKBWeJIceHh592pyewofSPMfvIW8UTpWy28FGP9
         PiXg==
X-Forwarded-Encrypted: i=1; AL+hErHsQ30XBB7oUQZMyo4DPxmzeVQIAc6l9/y0EoxcflOMvySWJzxjjswsyZQYIsR54OvDMSmbyni3+Vq1paNxrA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9LcUihMejewHPtP5fycqMyCYjteth4hdKQTxpHdmeL20AzaQ5Q
	iA7ASvt/DXeUWg0LbcoNvpnmmKXIB2YSZq2VmOR3fwOLU4StRh+xvyE73QCPHYlmiHqRRY5tSa+
	9fgVJYUGrGXnxv/TAvHdoOreahJDGpRJCWtmQ+Y8ftOQk6wgjWl5LT30adbL6KJjdeGbZ6XltgL
	EuGOn8J+J4z7YWnMrdXJ4Be7WerEnfY2ZUcdpBWWc7fOM=
X-Gm-Gg: AZFdTZdBsH+5B9fTel3kUtcjGAeb6BthimsZ34BS03bE+uUe/hJE0g54pEcQrzAlj1S
	G8//peccA1tEER8ADcZoXWj//Ctr7/hFC99FyzHW4rLJwIeEIHDhUxKPQZKT5N89nRTWlW9lhUd
	Wcif7bgKXeSeQOIZeRf1saJpk6Jxhrv1Mr4lsxOGGc6XIluvFco0xaPTpL4qFXDYtR7/5TAWHaf
	/EErcl2Zj+K/2+pz6cCI+C/yQlD/LmE8j1ErLsVyO79xTWK4WMztiM7ByI=
X-Received: by 2002:a53:ac82:0:b0:67d:b155:883d with SMTP id 956f58d0204a3-67dec41d0d0mr13832504d50.16.1796114163188;
        Tue, 01 Dec 2026 00:36:03 -0800 (PST)
X-Received: by 2002:a53:ac82:0:b0:67d:b155:883d with SMTP id
 956f58d0204a3-67dec41d0d0mr13832496d50.16.1796114162710; Tue, 01 Dec 2026
 00:36:02 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <0f51918f-88c9-4930-ae5a-616bbe73e7cb@nvidia.com>
 <20261028085839-mutt-send-email-mst@kernel.org> <808a6e4e-085d-4723-9489-f17f023949c0@nvidia.com>
 <20261028110041-mutt-send-email-mst@kernel.org> <ffef2498-eaba-4349-bdf5-7b035052ae80@nvidia.com>
 <20261130121224-mutt-send-email-mst@kernel.org> <847d703c-2a77-46d3-9fa8-365072af627f@nvidia.com>
 <20261130155200-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261130155200-mutt-send-email-mst@kernel.org>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Tue, 1 Dec 2026 09:35:25 +0100
X-Gm-Features: Aa3M54p-0kaiHrKNUZJIkFjkIM4I6Ou6mbelShDrpay5xC9bDkQxtByQsuTXVPw
Message-ID: <CAJaqyWf_7ZhjfNLOKegBPVGCR4BzSbW6V_gcp_naSbLT0eVaWA@mail.gmail.com>
Subject: Re: [REGRESSION] vhost_iotlb: bound map allocation in add_range
 breaks vhost-vdpa on hosts with fragmented memory
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Dragos Tatulea <dtatulea@nvidia.com>, Linfeng Sun <linfeng.sun.dev@gmail.com>, 
	"virtualization@lists.linux.dev" <virtualization@lists.linux.dev>, Jason Wang <jasowangio@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 3WqvTBq4EKfemJquhxDLIG3hkbUkSfOW1ox7A-JI3C4_1796114163
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 9:53=E2=80=AFPM Michael S. Tsirkin <mst@redhat.com>=
 wrote:
>
> On Mon, Nov 30, 2026 at 07:25:25PM +0100, Dragos Tatulea wrote:
> > On 30.11.26 18:16, Michael S. Tsirkin wrote:
> > > On Fri, Oct 30, 2026 at 02:47:13PM +0100, Dragos Tatulea wrote:
> > >> On 28.10.26 16:17, Michael S. Tsirkin wrote:
> > >>> On Wed, Oct 28, 2026 at 03:46:05PM +0100, Dragos Tatulea wrote:
> > >>>> On 28.10.26 14:05, Michael S. Tsirkin wrote:
> > >>>>> On Wed, Oct 28, 2026 at 01:44:30PM +0100, Dragos Tatulea wrote:
> > >>>>>> Hi,
> > >>>>>>
> > >>>>>> We've started seeing regressions for a while in our verification=
 CI for
> > >>>>>> vDPA Live Migration tests. Occasionally the FW returns a syndrom=
e
> > >>>>>> related to invalid mappings during device reset.
> > >>>>>>
> > >>>>>> We've narrowed this down to commit 1ed35ac7f3fe "vhost_iotlb: bo=
und map
> > >>>>>> allocation in add_range" which limits the iotlbs to 2K by defaul=
t. On a
> > >>>>>> host with fragmented memory you can get easily more than 2K entr=
ies.
> > >>>>>> This results in truncated/incomplete iotlbs mapped to the device=
 and when
> > >>>>>> the rings happen to be outside of the first 2K mappings the FW w=
ill complain
> > >>>>>> because it got addresses that are not mapped.
> > >>>>>>
> > >>>>>> I'm not sure how to fix this though:
> > >>>>>>
> > >>>>>> - LLM suggests setting the 2K limit only in VA mode and using 0 =
as
> > >>>>>>   before in PA mode because PA mode is limited anyway. Does this
> > >>>>>>   work?
> > >>>>>
> > >>>>> Well no, we do need the limit in PA mode I think.
> > >>>>>
> > >>>>> But we should maybe  bound from what's actually being mapped rath=
er than
> > >>>>> a fixed count. e.g. X entries per pinned page?
> > >>>> You could have many 1 PAGE_SIZE mappings though. It wouldn't help
> > >>>> then.
> > >>>
> > >>> it still mostly is 1 entry=3D1 pinned page
> > >>>
> > >>> sharing is possible but uncommon
> > >>>

I found in SVQ that VGA overlap maps indeed :(. I think limiting it
that way is a valid idea; perhaps N=3D5 is generous enough for starters.

What about accounting the IOTLB maps against qemu VM / RSS memory?
That way it's the userland process is the one that gets killed because
of OOM, similar to how QEMU itself could OOM due to its own IOTLB
tree. It may seem like hiding the problem under the carpet but I think
it is the best approach for the problem.

> > >>>>> Bounding by bytes instead of entry count is another option.How to=
 get this limit from userspace though? Would RLIMIT_MEMLOCK
> > >>>> be an option? Although `ulimit -l unlimited` would need to be
> > >>>> capped to some value...
> > >>>
> > >>> guest ram no?
> > >>>
> > >>>>
> > >>>> Also, if the entry limit is still there some kind of precedence be=
tween
> > >>>> memory and entry limit needs to be decided.
> > >>>
> > >>> I'd steal a page from rlimit then use that for the entries, when ou=
t of
> > >>> that - steal another page.
> > >>>
> > >> Do you mean something like this [1]?
> > >
> > > I worry about poking at mm internals like this. No nice helpers
> > > to use? Maybe add some? At least pls Cc mm people.
> > >
> > This is a rabbit hole I don't want to get into. This issue is similar
> > to the old issue when the user didn't tune `ulimit -l`. The only diff
> > is that this is less deterministic (depends on system state + config).
> >
> > So basically the user always has to set max_iotlb_entries to some
> > value.
> >
> > >> Remaining questions:
> > >> 1) Is it ok to delete max_iotlb_entries? Or keep it initialized to m=
ax?
> > >
> > > then we need some other limit, no?
> > >
> > >> 2) Is it ok to delete the module specific max_iotlb_entries param? F=
or
> > >>   example mlx5_vdpa_max_iotlb_entries. I don't see much use for it .=
..
> > >
> > > you are the guy for mlx5. I thought it bounds some other resources?
> > >
> > It was added for mlx5 CVQ (wasn't CCed on the original patch).
> > I don't see why it should be different than max_iotlb_entries.
> >
> > >> 3) Shouldn't the core or the driver track holes encounter due to
> > >>   incomplete mappings? It would be good to not give bad addresses
> > >>   to the hw/fw...
> > >
> > > Big issue is userspace isn't really prepared to handle
> > > mapping errors.
> > >

Do you mean if QEMU batches the maps, which is the case for mlx? Or am
I missing something?

> > Right. So let's not go further with this. The user will have to set
> > the knob accordingly. Do you disagree?
> >
> > Thanks,
> > Dragos
>
> I don't know that users know what to set it to, or even get any
> guidance about that.
>
> Can a failure in the middle maybe fail the whole mapping?
>
> --
> MST
>

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797488353;
	b=2jG7+NK7+x7G/LuHLnXcH17sS3K+K5s4JEDchyZjSXICsTrSlLv3FdfwIU8YhLh6aKBu
	 nxmdljFPyZQ3J3am8O1fCMiy5U4hg8dCkh0hLCSAnM0bxFxSkfurjC8Rxt9fiE5RtKb/v
	 /8o+OSeMocDhI5KQyVyUR0efqyL3jJ2hwO/OEfLvOpFinq6apCQMnZvy1S5kSHlSyZgm6
	 CsZI9jSPPTJO9Q+8PaWA2ARu/kbXcaGViJBnvZi+OGClLWu2YarXWFwomVcnMMsJvmDOt
	 AR+iwCwP4kKouGLCt0PeJyM19uW5lHztJyBF9vY5Q9y3w2+jSE+fobRjpm0abuEYjUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d1OMuCdbrHwpi2L7pl+xpY+3ccG1ftxhTbKqoA43/ds=;
	b=ZZbJzY3kmjansViVtJ/X3baw/zHdYYChNM58G8cHhmUh2HjCEM7iQX1lxaAr9lhhPzP3
	 +Z87rEUy3mwKmJkureLNPuqJewUS7q6gfbyANDq7R/H8GCUmCsXTIenqO2Jsw0lsSVVQG
	 daOLhVVT9GUQuGPQkHPnuHtYG1M2vH0/ii8tBfCVHpFHdFyfwzOp7ekp7b/mT0orp5Rrj
	 B1Yj0JGFsQn9/0gL2Va98D60E8gKDxrXugMIHVE1yd1oMcja3y/8xcxwCemhgSWxjxASN
	 wIJy5HvnaU+jboT3m8F/1ttlXBJWMf6YwwFiCTUiplGwW1OFpsLwdQT8EY76DPlqhkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Lz9hGWhi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA92606A320
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 06:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AA92606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Lz9hGWhi
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-56020306a65so167381cf.1
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 22:19:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797488351; cv=none;
        d=google.com; s=arc-20260327;
        b=sykGlDavz8MBj20WEZAH/JzSYGAecNDkXiV1JN2eeTmilhehOniFglLy55Bwnh2KMC
         wiuXjVUclzL6/nxmZSUd1B1ycEbkO48g14SHdIeZ5aUuq2nEY2PbAqzjlonaiOgj+Xiq
         H1d/GQ0wV0xmSNQmUWLLQawCRYARa7iOBD1mWLGzi/iZKOxCZFm4BxSAEaeZAq6UHSbU
         Y6eiaX88vXvFHWTBx+VV4DdReQPVv2YjQIsClulrgtpsE3daRYrObIk8s3fjINwEh7pj
         z1YmwwqOjJGtIk1UDD8A6OwMujmIdvioPNaVQVXE+I3SDYTttuQY510mJW2AyRk+EibC
         JFPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d1OMuCdbrHwpi2L7pl+xpY+3ccG1ftxhTbKqoA43/ds=;
        fh=K96nE2BFZ+g1smQzpoxTC3J8nSxG2DwLh82j4igXGVU=;
        b=PVWT2+r7d53cqHLeUeSb5doNqiYUsH9PZRyYWgl7O+CDJ252F83HKagZGQglT2ZxDq
         DRG5ryaPew7UFZsrZEhBF+JNpGvwLiltecpCzy+Vp27xjjUTjGApgqUo1EL1v6Rkg/Ah
         h4Pdx0+RO7S8Tw1XFRwPBYRGmyXqQYT7VLnYJhTH9VhELGmRZpfE6UcnTb7q0deT/+QK
         L6TpWyR+WymZB30nwviKjWyugtBh7QJEdwCJUDyPObvtl82Zo7eSxlXO6Ghm7A5bfZfK
         U5qqXmM5olkXsXIgEZ/qltKFyNz5PDjl0d+OYdJGs1lAgSCODlXygFXyRpDhzUqzmwhT
         B9Ww==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797488351; x=1798093151; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d1OMuCdbrHwpi2L7pl+xpY+3ccG1ftxhTbKqoA43/ds=;
        b=Lz9hGWhibqKHjJnuxZ91hYo/nQbkNNr6lriwYYoNGFu630bEeJBYX+AVW44oZqFB9g
         9RnzSU2hUDFK45St72f/1F5KqeBYDSBH/xivrqEEoD6xyiztiYueAZlfBSc9xy65EiQC
         nBn78/d8a26e8HIWiV5p1afdawo2RwEkQyYbzeygCgth5H7iHgwRROu642zHYBwBmcAP
         pa9GCdbKL4jabkZQldodup0Z424YG+cRM8leRBeJzWNdCUMH8AnfhjmZaiz1VhJCu4uc
         msA+fZqmUyuBOy3KrEhOno4sUshc3YWxZf6/S/FvfccVTv+dPB3lK7Gsy2uL+2XPUUfr
         nVjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488351; x=1798093151;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d1OMuCdbrHwpi2L7pl+xpY+3ccG1ftxhTbKqoA43/ds=;
        b=pgBfnW5ExKI1Qygj6HOSFQOsuTXZuxkkJDcjbH4pSG7xTiiFtEfXGaFUU+ruU1T5jr
         gkWQHgVYlaNtRzUronJfNS1BfwzHKTDDTAvmiNWf3Lzro4tKqBwHOxg0jbunX2rfMjdV
         C+wiKQJvzs85VPgBgm8aMzwO8S88u9ZxtF6Qkro7x/sRW7bnuDsioJJEpTQPMwaJEdRL
         k58yFy2Mr3oE78pC6XAskGp080kKyO0ne6FI5FdIkuKaxyRlb2SQr5HyhFS7U/UyAJ5z
         B+VVw40CwXdF2QCkFN1u33pFieCIKbjTDFOpbuk8idcRB6o9UUO1pUygI2gAyRAF6g+5
         6TAg==
X-Forwarded-Encrypted: i=1; AL+hErFB8N82cpyCgFWABtY3AVvbkpEmHm2XFPn0Wmhbdh0MMYYX23zxnIWAp3WEH7uqcfbU/pQo7HTH9p2EPS3qOA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFlp5MF7jGsf+1ujIPDJHs/CjB3x/xDzyghD8UlBc6LLMhRdrnr
	uqyZDkcWJTVufLkuSCXRi0nnkEZfvUVwgou92lbgi81TZCUjPxqZqaqEg58NCsx1CdtYT7W6qr9
	Fl9Xyi/HW4DkiR2hv6/yQRy1rcPep/ox3O1uKEVII
X-Gm-Gg: AZFdTZfqPAkHn14sOLX5dYNGMJQfoHfR/iB0778o2s+jyXhj0tauI/K9pY3gMrJYoY4
	gUyXPs0JpgfpPAOXMKaODeuEiXnzmmeZm8ZXPnughOeWjLLggyv2YVq51MfNO5vRH9f9EEOf8J0
	Er6uhGu1CeOwJNj7RrRFdt7t5G1t/+uPnnnTcawAqVTCwhtbGvKwQG1zlCv4X0x4tG+ag3YboV9
	QdpK+c/Wrr3My8n/xdhinP0L2YTyMeIPrGqGpxvNDDGnfJA9OctMj0Xou//V9h+K3NNk69OBTUD
	UinCp33twr79w2CQPqwuHml9YkY1YVh5i8O8AJB6X+rnfHJpsnSwFrQ/u2kUMo4RSNjIVSYmsWA
	h7k8CrhDFynhUw/Jjq6NwzRWjK3MgvM46dUk0K75ShZj6vJx96Ru5+gIL72En2Rf5Fc1Pf6g1Xf
	kBPrkzVuUqvqfULKhObYjZ/ilh80N/eQP1JPyG56t6O+MR1jw=
X-Received: by 2002:a05:622a:408e:b0:55e:3713:54d6 with SMTP id
 d75a77b69052e-5604aef3253mr6924801cf.28.1797488350769; Wed, 16 Dec 2026
 22:19:10 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com> <CAM9Jb+hB97Z6Rr2seusZKAw1it-MnqW0Jg_8VaHX7oOonaYWHg@mail.gmail.com>
In-Reply-To: <CAM9Jb+hB97Z6Rr2seusZKAw1it-MnqW0Jg_8VaHX7oOonaYWHg@mail.gmail.com>
From: Sourav Panda <souravpanda@google.com>
Date: Wed, 16 Dec 2026 22:18:59 -0800
X-Gm-Features: Aa3M54qFqSjVAO2twF4q2IOeoN1dC94a0cH6xdqMxgNTVCPePf8D-h4nEaaOjNU
Message-ID: <CANruzcSRf7KGq7fJEJs70EOL3mSwztW4oj6TfDEdZE0K+wVCEw@mail.gmail.com>
Subject: Re: [PATCH 0/7] virtio-pmem & device-dax: host-backed range discard
 via fallocate() / MADV_REMOVE
To: Pankaj Gupta <pankaj.gupta.linux@gmail.com>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, mst@redhat.com, jasowangio@gmail.com, 
	eperezma@redhat.com, viro@zeniv.linux.org.uk, brauner@kernel.org, 
	iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, shuah@kernel.org, 
	david@kernel.org, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:54=E2=80=AFAM Pankaj Gupta
<pankaj.gupta.linux@gmail.com> wrote:
>
> > Device-dax on top of virtio-pmem is a cheap way to give an application
> > in a guest a large heap.  With 1G alignment the guest spends about 4K
> > of struct page per GiB instead of 16M, the mappings are PUD entries, an=
d
>
> This is interesting use case.

Thanks for reviewing Pankaj.

>
> Is there host side code (QEMU or another VMM) to try this with?
>

Yep I had it locally, now posted it as a QEMU RFC:

https://lore.kernel.org/qemu-devel/20261217042552.1929711-1-souravpanda@goo=
gle.com/

Other than that, I have been testing with CHV.

> The RFC said the virtio side needs a spec change that would be sent
> separately. Has that been posted somewhere?
>
> Thanks,
> Pankaj
>

Here you go:
https://lore.kernel.org/all/20261215034222.3075178-1-souravpanda@google.com=
/

Thanks a lot for your review.

> > the guest physical layout never changes.  What it cannot do is give
> > memory back: fallocate() on /dev/daxX.Y fails with -ENODEV, so once the
> > application has touched a page the host backs it until the device goes
> > away.
> >
> > This series lets userspace punch holes in a device-dax instance, with
> > fallocate(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE) or
> > madvise(MADV_REMOVE), and passes them to the host through a new
> > virtio-pmem discard request.  The host frees the backing, for example b=
y
> > punching a hole in the backing file, and the range reads back as zeroes=
.
> >
> >   Guest
> >   userspace     fallocate(PUNCH_HOLE) / madvise(MADV_REMOVE)
> >        |
> >        v
> >   vfs           vfs_fallocate()                              [patch 5]
> >        |
> >        v
> >   device-dax    dax_fallocate()                              [patch 6]
> >        |          1. block page faults on the device
> >        |          2. zap the align-sized mappings covering the range
> >        |          3. -EBUSY if any page is still referenced
> >        v
> >   libnvdimm     nvdimm_discard() -> nd_region->discard()     [patch 2]
> >        |
> >        v
> >   virtio-pmem   VIRTIO_PMEM_REQ_TYPE_DISCARD {offset, len}   [patch 4]
> >   =3D=3D=3D=3D=3D|=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >        v
> >   Host VMM      punch a hole in the backing file
> >
> > The granularity of a discard is whatever the host can free, 2M for a
> > hugetlbfs-backed region say, and has nothing to do with the size of the
> > guest mappings.  Device-dax only has mappings of dev_dax->align, so a
> > discard zaps the entries that cover it and lets them fault back in at
> > full size.  Guest mappings are never split:
> >
> >   guest mapping   |<------------------ 1 GiB ----------------->|
> >   host backing    | 2M | 2M | 2M | .. | 2M | 2M | .. | 2M | 2M |
> >                                         ^^
> >                     released to the host; zero-filled on next touch
> >
> > Patch 1 fixes an existing bug in the mmap() offset check.  Patches 2
> > to 4 add a ->discard() hook to the nd_region and the virtio-pmem reques=
t
> > behind it, patch 5 lets a character device implement ->fallocate(),
> > patch 6 is the device-dax side and patch 7 a selftest.
> >
> > Changes since the RFC:
> >
> >  - Patch 5: let every character device through instead of only those
> >    that implement ->fallocate().  One without it now gets -EOPNOTSUPP
> >    instead of -ENODEV.  (Jan Kara)
> >
> >  - Patch 7: the selftest no longer defaults to /dev/dax0.0.  It
> >    overwrites device data, so it now skips unless DAXDEV names the
> >    device.  (Sashiko)
> >
> >  - Patches 2 to 4 were one patch.  It is now split into the nd_region
> >    hook, a refactor of the request path and the new feature.  The
> >    ranges are checked in one place, nvdimm_discard(), which also
> >    refuses a read-only region.
> >
> >  - Patch 6: reject misaligned requests before taking the per-device
> >    lock for write, clear the device_dax binding flag before waiting
> >    for readers on unbind, and fail a request that the ranges of the
> >    device do not cover contiguously.
> >
> >  - Patch 7: use 64-bit file offsets on 32-bit builds, and skip on a
> >    device that is too small.
> >
> >  - Rebased on current mainline.
> >
> > RFC: https://lore.kernel.org/linux-mm/20261130012354.1894611-1-souravpa=
nda@google.com/
> >
> > Sourav Panda (7):
> >   dax/device: validate mmap offset alignment against dev_dax->align
> >   libnvdimm: add a discard operation to nd_region
> >   virtio_pmem: factor request submission out of virtio_pmem_flush()
> >   virtio_pmem: add VIRTIO_PMEM_F_DISCARD
> >   vfs: allow fallocate() on character devices
> >   dax/device: add fallocate() discard support
> >   selftests/dax: add devdax_discard tests
> >
> >  Documentation/ABI/testing/sysfs-bus-dax      |  10 +
> >  drivers/dax/bus.c                            |  42 +++
> >  drivers/dax/bus.h                            |   5 +
> >  drivers/dax/dax-private.h                    |  17 ++
> >  drivers/dax/device.c                         | 195 +++++++++++++-
> >  drivers/dax/pmem.c                           |  15 ++
> >  drivers/nvdimm/nd.h                          |   3 +
> >  drivers/nvdimm/nd_virtio.c                   | 153 +++++++++--
> >  drivers/nvdimm/region_devs.c                 |  45 ++++
> >  drivers/nvdimm/virtio_pmem.c                 |  31 +++
> >  drivers/nvdimm/virtio_pmem.h                 |   7 +-
> >  fs/open.c                                    |   3 +-
> >  include/linux/libnvdimm.h                    |  19 ++
> >  include/uapi/linux/virtio_pmem.h             |  49 +++-
> >  tools/testing/selftests/dax/.gitignore       |   2 +
> >  tools/testing/selftests/dax/Makefile         |   3 +-
> >  tools/testing/selftests/dax/devdax_discard.c | 259 +++++++++++++++++++
> >  17 files changed, 818 insertions(+), 40 deletions(-)
> >  create mode 100644 tools/testing/selftests/dax/.gitignore
> >  create mode 100644 tools/testing/selftests/dax/devdax_discard.c
> >
> >
> > base-commit: 368c8aaaef5e76664339c54d364cd65e0a1970b0
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >

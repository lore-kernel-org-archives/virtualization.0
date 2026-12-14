Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797278062;
	b=lG3pzJd1EA7C3SVg+gw8HrW3DlzVNIb35niWbgMRTIAaDnEicB77YHUZAtWt9UEoP7RG
	 2/btke2cJyBRe/ADH/joCm3OOzhs+g2kpQssW3/FhE1NohIfk863VscxCh7dnIx/IfeWF
	 A7nNBsl13sHgdk9jf6THm4D4AD2Drl6u67URfAWgFFQmgLBPnjuxwpTp/C/Mj6Hj0Yc0r
	 N8dDrSaxYiAk3B9P974+yhtmMAloAhjmDzdirpLbjowuNha6QllYC23T/bMfMvE15iDe1
	 o47CMMeUoPaFnl4dSCSfUZ9PnE0SUHlSfR+gbNr+wId0UPolVCUwfkmAD0MvAJtrltw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
	b=1LgWbeNAXIo83nTlckb5mBwuM3FrHJudzY4mkS6wG8bs2gbFiLM4PknLZCSdiRkqrvAz
	 9G8Zg+uowGP8vxms88e6qOUA0GCoJ0pWadCGeh74VWri65+31GgLCQhdOlUH+ffnLIOUw
	 26gjSTkpE4ktuGSw32QeLI3js2cxNO88Xf4FuJgQ+KjTGz32c19K8q9kUH7MOFB8mXaJy
	 shzkmvv2/f7u27cSddg6krE783O7ILWudxKG4knK8NOAFg8yJnVvBo4L/Ig9D4KNbuy3c
	 uryIbS4yE/WrN4RqERrduYqb62GKerG1Dky+Zp5ygFZ2y6s9yVXsEnt9c7tEiFPl2ZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rvHcQkkV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87DF7606A327
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 19:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87DF7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rvHcQkkV
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-46556b9e02cso341204fac.1
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 11:54:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797278060; cv=none;
        d=google.com; s=arc-20260327;
        b=K1iuTUfcQHMGoPa+mVeiPy9Bycy1sq6SGTPw1d/zVOWlxJVGAiOp7lOiYjkJLUfTUR
         TYStEs1YgnuIDz35Lx3PDRARQO9H8S6cCvfdz5I2OxOTSkPLEHRPUZJ3lifP6tPkC1u2
         lbaPbunfIDbANAVo+7qamH88/cgSQlzkrBCJZ1CXeeCIpozgqQMHAST7/2SItepxq4ZE
         Szg8dA5Z+YIdUBWAzhoHTTl+7pte7NCLHXQ2x2eNd5t00DAd3DsT+VVg+n5Wk8nDLoP7
         1prruSI0V6vIuZj2Usxd3DZyQ7N/rZYydMB6kB1/UcwNOrsGskah9OXy53kypUzt0ydO
         hqRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
        fh=l0USqZq9AyQGe/j8nGy9PT+1ielZY1yo95Idoam1MBs=;
        b=Icp6hFoZVmDYeKNSf2mrSRGWSqHoByZy6ZVaqzFFxRAJEjo0JoYz1JPKM0JiO+0Ir6
         OQuCyYfiQMphjqv+xhNU6aBMe/r+HiQe0rB/UkJc2xN3vbEhZzEMUX9dQ0ln8Z2t2SSZ
         7xvmXZ/WiDYg8ca9Yp7U9HU9jsjHCizVKLMBbkv30HJ74AeUTct+A2gnZXHoNOsGF7vJ
         3tvAzZaw2wJiotB/h6SGKraAg1yrVi1AHcnhBITaBWM6TA6zSCzACSp31F8Yg5UZ5QQc
         I18/F/b4xo6eAtbLRYnp0NlqZD99c875VcfoYSVgiLH2PWAPww2FxwZh5EAEwXXhb83h
         aC4w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797278060; x=1797882860; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
        b=rvHcQkkVYOqpj/dUS5CCqfLeP5q2/7KkzF9SJdXrFNvMEjVJEBGfGq9a6ezJpGWDHF
         io+wrpb31+98ZnKeE7IGUTssHNA/afOAYHMnuyYthodRNT/obgP/mSgCBp1+YFj9YgEg
         8uexSIIH7yj/xtugQ+fYEyssWBD/V4QQEJ9ea+Qzm8svANEwC3x7D8dD2K59RgBCPZ//
         t14FUAeOqqJD/Gj0GPSJVG8zRHswwRy6OdRORAIbauCdm9UxOeAqXsnr/z/DHfHQK5jy
         5U8ZU9r/CjKGAlwWQcFqMzCKKJABWH586xrEMpZ4xVWb8GMPs3+Fd1sDuR2k+GxMNvCy
         n/5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278060; x=1797882860;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
        b=TDq8C+o1cpCpVfwRo2yDADLkDToMzd6qDiQxdIBpa71rl8GTbsnSopQhY4Y4BV7N4/
         IhTaNqBGDzww/6HkBl9v25YbkprchIDwCjaqQR60LytkzM+H15j9P3pCKImqrDUgmCcr
         HP63SgyXTQMqVh9GOCQiE1idxH9qDxWGs4xyjFnD2S+isgpvigEbOW4Wb5Sio/JJGqC7
         E6GasYJEGBJKEVKaBVjNznfzSqtRhgaa9SGef2fmx9WCK4zSNo24Vw5M/pPO0gWY5VoD
         CP0dcXontFE5r7Q7H+JRfT9KFbnce7a6Jvx87TsWX64Iwo318mIDcd1lMEFGK5C4LO70
         2RSw==
X-Forwarded-Encrypted: i=1; AL+hErFd/WpCQnETQuz6FJuvR2f3kFhTauIIBupXMctiD6HuGDxOaPFjl3EErey6+wgo/vSXjoip6U7lAFF7JsGChA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGPQ11rUPBu3PZ2VF9+cQJeTonaq3AaM7uSB/jx3VgRNY55ggi3
	pM+pTdGYCs3qfydfYy5kRSCPSAyHGSsJobi8SmKkuoYrV0FklMWj6NNiC7DUZFPtcotIR6o10aA
	/8hbaAGBoHS6JIp5FHeRf2g1yw+MiFkE=
X-Gm-Gg: AZFdTZf1QH1+t26227UO2ItGxX7rI0GzhL6IUKpFKwaKAHvOPlK4qHNtGvSQEXX8pdF
	5t0+Cf7jtEKVugbl5yERk6D95PcrqCKDm9yCL+pYGHJk3ZFPK+lTFZmq941u8baPfLBU7S6AtOh
	+I4ZgtZjtGN6rEMBkGQBr5ggUlNvI7jcpKK/+5GOxqA1dzcueYd3A6XnRqtKUaBezn2MyxzX43r
	fOiNfkK8JG8lHFMOCNCEj8RdRbeymGYD3BSJqXxtN0JU86SgUXCb3A0dX7Ic1rd+QlJyviora8C
	UEOaZuvdtmBLKltnUov7Owlu7TapPFUODxcWtdAqcCPwbj736ZiIuIxqwra4Yor8NJQ5V44iLUl
	VIWeJnPiqt7iksqgARVhYvMLXm4w4VapSesgxLsnO
X-Received: by 2002:a05:6870:610a:b0:4a7:1eed:e440 with SMTP id
 586e51a60fabf-5064d71934bmr13216fac.42.1797278060406; Mon, 14 Dec 2026
 11:54:20 -0800 (PST)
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
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
From: Pankaj Gupta <pankaj.gupta.linux@gmail.com>
Date: Mon, 14 Dec 2026 20:54:08 +0100
X-Gm-Features: Aa3M54q96tM2bYagFaWSFPwtIA8JkImyBarIzKcm17Wo_qKB19kEuUnbEOx4u6E
Message-ID: <CAM9Jb+hB97Z6Rr2seusZKAw1it-MnqW0Jg_8VaHX7oOonaYWHg@mail.gmail.com>
Subject: Re: [PATCH 0/7] virtio-pmem & device-dax: host-backed range discard
 via fallocate() / MADV_REMOVE
To: Sourav Panda <souravpanda@google.com>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, mst@redhat.com, jasowangio@gmail.com, 
	eperezma@redhat.com, viro@zeniv.linux.org.uk, brauner@kernel.org, 
	iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, shuah@kernel.org, 
	david@kernel.org, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Device-dax on top of virtio-pmem is a cheap way to give an application
> in a guest a large heap.  With 1G alignment the guest spends about 4K
> of struct page per GiB instead of 16M, the mappings are PUD entries, and

This is interesting use case.

Is there host side code (QEMU or another VMM) to try this with?

The RFC said the virtio side needs a spec change that would be sent
separately. Has that been posted somewhere?

Thanks,
Pankaj

> the guest physical layout never changes.  What it cannot do is give
> memory back: fallocate() on /dev/daxX.Y fails with -ENODEV, so once the
> application has touched a page the host backs it until the device goes
> away.
>
> This series lets userspace punch holes in a device-dax instance, with
> fallocate(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE) or
> madvise(MADV_REMOVE), and passes them to the host through a new
> virtio-pmem discard request.  The host frees the backing, for example by
> punching a hole in the backing file, and the range reads back as zeroes.
>
>   Guest
>   userspace     fallocate(PUNCH_HOLE) / madvise(MADV_REMOVE)
>        |
>        v
>   vfs           vfs_fallocate()                              [patch 5]
>        |
>        v
>   device-dax    dax_fallocate()                              [patch 6]
>        |          1. block page faults on the device
>        |          2. zap the align-sized mappings covering the range
>        |          3. -EBUSY if any page is still referenced
>        v
>   libnvdimm     nvdimm_discard() -> nd_region->discard()     [patch 2]
>        |
>        v
>   virtio-pmem   VIRTIO_PMEM_REQ_TYPE_DISCARD {offset, len}   [patch 4]
>   =====|==============================================================
>        v
>   Host VMM      punch a hole in the backing file
>
> The granularity of a discard is whatever the host can free, 2M for a
> hugetlbfs-backed region say, and has nothing to do with the size of the
> guest mappings.  Device-dax only has mappings of dev_dax->align, so a
> discard zaps the entries that cover it and lets them fault back in at
> full size.  Guest mappings are never split:
>
>   guest mapping   |<------------------ 1 GiB ----------------->|
>   host backing    | 2M | 2M | 2M | .. | 2M | 2M | .. | 2M | 2M |
>                                         ^^
>                     released to the host; zero-filled on next touch
>
> Patch 1 fixes an existing bug in the mmap() offset check.  Patches 2
> to 4 add a ->discard() hook to the nd_region and the virtio-pmem request
> behind it, patch 5 lets a character device implement ->fallocate(),
> patch 6 is the device-dax side and patch 7 a selftest.
>
> Changes since the RFC:
>
>  - Patch 5: let every character device through instead of only those
>    that implement ->fallocate().  One without it now gets -EOPNOTSUPP
>    instead of -ENODEV.  (Jan Kara)
>
>  - Patch 7: the selftest no longer defaults to /dev/dax0.0.  It
>    overwrites device data, so it now skips unless DAXDEV names the
>    device.  (Sashiko)
>
>  - Patches 2 to 4 were one patch.  It is now split into the nd_region
>    hook, a refactor of the request path and the new feature.  The
>    ranges are checked in one place, nvdimm_discard(), which also
>    refuses a read-only region.
>
>  - Patch 6: reject misaligned requests before taking the per-device
>    lock for write, clear the device_dax binding flag before waiting
>    for readers on unbind, and fail a request that the ranges of the
>    device do not cover contiguously.
>
>  - Patch 7: use 64-bit file offsets on 32-bit builds, and skip on a
>    device that is too small.
>
>  - Rebased on current mainline.
>
> RFC: https://lore.kernel.org/linux-mm/20261130012354.1894611-1-souravpanda@google.com/
>
> Sourav Panda (7):
>   dax/device: validate mmap offset alignment against dev_dax->align
>   libnvdimm: add a discard operation to nd_region
>   virtio_pmem: factor request submission out of virtio_pmem_flush()
>   virtio_pmem: add VIRTIO_PMEM_F_DISCARD
>   vfs: allow fallocate() on character devices
>   dax/device: add fallocate() discard support
>   selftests/dax: add devdax_discard tests
>
>  Documentation/ABI/testing/sysfs-bus-dax      |  10 +
>  drivers/dax/bus.c                            |  42 +++
>  drivers/dax/bus.h                            |   5 +
>  drivers/dax/dax-private.h                    |  17 ++
>  drivers/dax/device.c                         | 195 +++++++++++++-
>  drivers/dax/pmem.c                           |  15 ++
>  drivers/nvdimm/nd.h                          |   3 +
>  drivers/nvdimm/nd_virtio.c                   | 153 +++++++++--
>  drivers/nvdimm/region_devs.c                 |  45 ++++
>  drivers/nvdimm/virtio_pmem.c                 |  31 +++
>  drivers/nvdimm/virtio_pmem.h                 |   7 +-
>  fs/open.c                                    |   3 +-
>  include/linux/libnvdimm.h                    |  19 ++
>  include/uapi/linux/virtio_pmem.h             |  49 +++-
>  tools/testing/selftests/dax/.gitignore       |   2 +
>  tools/testing/selftests/dax/Makefile         |   3 +-
>  tools/testing/selftests/dax/devdax_discard.c | 259 +++++++++++++++++++
>  17 files changed, 818 insertions(+), 40 deletions(-)
>  create mode 100644 tools/testing/selftests/dax/.gitignore
>  create mode 100644 tools/testing/selftests/dax/devdax_discard.c
>
>
> base-commit: 368c8aaaef5e76664339c54d364cd65e0a1970b0
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>

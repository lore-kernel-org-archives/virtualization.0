Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797868374;
	b=gYvDtcV13+2dp0hgy/OvE/fw+v3c1Ee4X6Lxfnzpxs2esyIdC0z+fRyDqX6g2dVBqxzc
	 ToUWn+dvG7IH90WY7K+50+qK9jsJcGBK23RwgU3g8hitv4ffNjksf9zePmsqHMq22JHOD
	 8wVZM4dUBjO4MVnJM6lr23CY5aWRADaULdHgSwuqFjoSXbze0WI16lt1NSn7DcPrNRT4/
	 cRfzQcHZSgaI4n63V4YIunOH4eudzeU2CAg/TrYzN2oEqAoXjEWW+61dod66Mp5/AZpvs
	 UjCnKcgh2F1uakcAa7dw2l+o8gRMkPhqfw7Ke646n5tmpNG2jbKrYXx24mfD+nQaqpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=8WpJDgzr0sYA3hYLQH5j4zPUh53R5MbI9LKQrgURQU8=;
	b=V6KM2BtoM5uCY1fNE61AQ0rJnEgJP9MwEqX8g1+4YllVNuH1gGyqk9+PTKSctE+BTZxU
	 WDqiA9DjrGkyUXc8uWRlh9ojj9xSich+YP2RjGpTzSWdPWagASAcz3MmWlg2LyU5PzOM3
	 X8T9UZ5YM6RGInY0aHVf9Uzqhnkk+yHt7oxXwXG8GuAPhtVUrBSu9rSjHHYQGI/yOzvPv
	 yFNCYGy+OG8jvNy85yJQZ+18nwlLrW6jGssZpcfkNOtdf6YkcwK+G+RGlM6g4vxqeBi0i
	 RVP8O6Wk707M9rObqwXYNeytKEAB+4b71OGOIcFyhJ9ApYTAr7aGUWJnO9XjmT/0H5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JRW4g8+m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F31606A333
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 15:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9F31606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JRW4g8+m
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3974c774fso2920056e87.3
        for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 07:52:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797868372; cv=none;
        d=google.com; s=arc-20260327;
        b=fcRuhSkrnvCH4KssHhqTF7q3rTLCvL/7u3wbsGHW8dDGkIgECJbX/3TpMhc3htfUXU
         g6V10zYtUB1mbXwLLSbSWsCy9cF3EuV8FJg6ttmCnXpJkx/Z6Sf0dIyA6etDQsU8ckM8
         59BuxxaIktmwuAmwEwwOSo3XPLtYl3wZR9RgCHDXbAkqiIPG4QBQ35gr4XO0Z7Myx6Uk
         Zn6K7E1PtXfYmjiygpj0Hdl0DQHCnrGP1o/Owjj84X7cTMpRPnvm++y7+QLpwec1/iq3
         FBXV3iEeBG9yg7ZyrvGtnOSfaN3voEoE0tBRGX1oJzenpHWdk0FlzIo6/DUV4Dp3xtWr
         prQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=8WpJDgzr0sYA3hYLQH5j4zPUh53R5MbI9LKQrgURQU8=;
        fh=z/52YdtC1Ck+RZow61/dTX/fjIbgsMzQzeNh5x5HWfI=;
        b=nAk8BtILTyh30is3BYZel+58FNUoGgAv3LJDwHpR7+00YZ9OqCFxlZv/bPT77EpJl4
         NCYHweOZu31OyD3K/lrQk5VXM4SZi5O3zYqBVzbMTSL1iSKH8+xsqHt7aL5qeQ9rS/kj
         MW0j+gPLTso1eJhCJ/LczvSd8ny1JYcxb+aExcPEgeVEI5THi8cE+DDYQ/pDZaovE4hR
         H/Ps0YjUo18hM/W/o50ADGu8Zq0GjsufFauNfi1y+BP0W9hEGO66N6FRG8QKL2UxoVC/
         /t0Oh8FVOnRBx2usla5kGBQiXR8FgjgtE1RIm6HpzdVOpMHPMLRPwKkVHC+OA+uk0+if
         kmzg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797868372; x=1798473172; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8WpJDgzr0sYA3hYLQH5j4zPUh53R5MbI9LKQrgURQU8=;
        b=JRW4g8+mHTGt4TialKmuk7DgOSRtMmSrX9aanVdFLVTGUT+K7j2XLj/8rUl66hEgJe
         ZRPlxabBH+NDq+WrV2UD5PC7hK2kfjrrxh17yq/gZitrf14anJeebqF8yGdyqUpNkJbE
         KoVAf1lJW36FSKIjLIYPOfDiv6aeo2KI2fjeUg+l7lp8WIrEtjDsO4r+me8YycvsBol4
         iuE7VnqvJJNddIwlTGFdOuimfrBwKW7x3apqU6Au7rzq8EKyQwS18LWzzUwwhKNhmH33
         cL2Nk20HfNUn0FNNNsx/EDIE2XabkyykT5+YX0rvJSYS8ZKpGACV5ES2DleNmSlNJdi/
         hjPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868372; x=1798473172;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8WpJDgzr0sYA3hYLQH5j4zPUh53R5MbI9LKQrgURQU8=;
        b=DzxktO8dSRKnuLuDTvZSJ5ULp/f+Hq8E+gMTpGm4qzHiuTaiTsnyw4OONMFPG318vq
         81SEXUqT3LqJ0p76i37R05PaJzY4CzA/0ssRlAd3RqwJWzfRQYhA87S1d2WJhOVBFCGj
         /sM1ALE/Jj8aPx5rshdI62VoLNuD0GYEh1tHtTrI4vgzfAkYeNL9zIT5TUFcasw6AbXe
         aQeOmlWLK9cQaD1HCI17fqq8QE6XmEs401BpQqLuFhn9DAJUDoFcuxk38xDbtbMr76XI
         FAHYqqBVnZfBSX+cySWR+St6VI5QbO5JXXoneWLPImIq8SagUnlG95r1/RTVPzllc1Yc
         k4Nw==
X-Forwarded-Encrypted: i=1; AL+hErGk+rv71qUoj4Schtzy8IgTTNGbkz1/dQ+5pqnCcBNVDkqIie98CabW/GLkCFv8mRX5F8dl1uJyfPReNUyIpQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uH6v3PmCbwr/xeQZ1AdMhaFY6WqL7URrYVA199hwXpLYQDNn41y
	hXDrk5trUGTNKOoAPOySqtkNc5dswxSJ1fD1B+130Hp95w8NRumoNfodlT5inQiXKMxeD8wsDR7
	WFa6L0v8k5hlYXtwbwik1W/3aTHZPA+8=
X-Gm-Gg: AZFdTZfsewFWx80uCGpCiBTvD7Yyby0OAlUfig5sdl5cxfgbZ26Uo+ZcnefeggIZYqa
	XA4SAIoabiB0zFPJPrN3a22F08vHMcRjecmslQxRuUi0r64QK9d52g1rQe/EudA/nKixVj2rGbW
	Y6SHpucadx2IhPh2w1betvVQJdsrFLKekCgYOcYDIHxGgIIV5gUov36AG5dlZN9Rr1Ufsh7yrKr
	B7NUAnulnC/Sasp1X4L/Th6Kjs1Av/Qrw2/0pD95lzPqBeRzUENV88zIaL231UGacCcup43GrbE
	lqJV4fFah+CVWXktP70xeme+vtf5TftLnrME+NLMCpvi5cZ3VfIIv0+9V8rThQmY/pfQ+x/FQLJ
	9zTcDc6yTRKiaX3cvZMukTjJVDKEyzGUKcStHt2Jp1woO3v/YNQFXk60Wealn00mRQWeesgeDi+
	n5X95j4GWk0lDpYCbAqoTGwsMdjTDHpppIzn0=
X-Received: by 2002:a05:6512:31d0:b0:5c1:5976:1d30 with SMTP id
 2adb3069b0e04-5c580ac09demr1718878e87.57.1797868371874; Mon, 21 Dec 2026
 07:52:51 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: James Widner <jameswidner2@gmail.com>
Date: Mon, 21 Dec 2026 10:52:39 -0500
X-Gm-Features: Aa3M54oG-NVk5Hpsley2l87n7Lrsu2UPoHRVGryJ589oGGBkavb5lG3ejo8hMzA
Message-ID: <CANY+HFcgEaF6dioxZ+77PkKxysj2sNh2bD8pS+R4_2aPA7HmXA@mail.gmail.com>
Subject: [PATCH v2 0/2] virtio: validate admin results and clear migration buffers
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Yishai Hadas <yishaih@nvidia.com>, Alex Williamson <alex@shazbot.org>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Shameer Kolothum <skolothumtho@nvidia.com>, Kevin Tian <kevin.tian@intel.com>, 
	virtualization@lists.linux.dev, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Patch 1 checks the length of an admin result. It returns an error if
the device reports more bytes than the driver submitted. Patch 2
clears new and reused VFIO migration buffers. This prevents old data
from appearing in bytes that the device did not write.

In v2, patch 2 also syncs the zeros for DMA and yields between pages.
It accepts a result that fits the submitted buffers if device state
grows after the metadata query. The code in patch 1 is unchanged.

I built an x86_64 kernel and tested the VFIO save path in a QEMU/KVM
guest. Five cases passed. The test checked an honest result, an
oversized result, a new buffer, and a reused PRE_COPY buffer. It also
checked that 5984 unwritten bytes were zero after the device reported
a 6000-byte result. I did not test physical virtio hardware or a
noncoherent system.

James Widner (2):
  virtio-pci: Reject admin results longer than the submitted buffers
  vfio/virtio: Clear device state buffers before DMA

 drivers/vfio/pci/virtio/migrate.c  | 57 +++++++++++++++++++++++++++---
 drivers/virtio/virtio_pci_modern.c | 22 ++++++++++--
 include/linux/virtio.h             |  1 +
 3 files changed, 74 insertions(+), 6 deletions(-)

--
2.43.0

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270707;
	b=Wz6AZ5XDnH+bAscpBtHb3dKJX+jsI+YabV+ME7u2JCcvINpEQbS3OPhaJGtPWfmsOy/y
	 J3EdF/3+4wf/aEMmfudkJMk7GmwyClycp4e06AgEHLE/LIjhpmNbYU5lHX8x5Fj82Ii/w
	 dM0xxaeJpVjO2vy9MXEVR5yvMTPYJqs4Q0sUpLzGZbECK6msZcfPGU4lUEIB1rZYYLNY5
	 FI8pUEvPwdBkd8GNSMmrpZvBplN8wJn0eOxnnx9MZ3GkGrAbybHUd2xP82jVrBFFPdqjk
	 1PvONoJheRRW0rY6SwewB5b6Ch5ruiXHrp8HkNuAQurnV92cmuZUcSNr+TXUWXCBQjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270707;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=pMAwP9Y3++Ka8AK0tr8pZJs5vkry6jz69LAJcMzpgBQ=;
	b=JCpiZt3CH8pL3d7WiEryyEr4cr/U+nlWkuTLDvgGBmo86XKH/RSnNf3BuX2vBt3fzIES
	 0xjl5Axb3xPtaf1fIZuxBTtpmUMzZcAlXOWjFTIhW+z21WCFvUmtkPmI2EmiF0nzkr7GQ
	 k/OOn7l4qr47uGmAGpl/v56a95hwPBfhqEZRyGhzjhfBisaSKqKT+nPrDGrM6GneuO0KY
	 qcsoS1kwJLzIihlGL5i+iRCGJYuRn+YtjmDknRpzEY0kEmvIg069yaVqn5v7DhU0QGDhg
	 pN6b/T12lvY7ZRlIoktpmCreYcIBlplw5OK0q5kflTtqFzt1KWeGZK9Wv/Zv9jAVvOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Uc9eTcIQ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 560B7606A331
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 17:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 560B7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Uc9eTcIQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797270699;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pMAwP9Y3++Ka8AK0tr8pZJs5vkry6jz69LAJcMzpgBQ=;
	b=Uc9eTcIQL1VSjeFYJWF0PTfZi5CtOhK3/BjqBXEiSeW7P2aRDxnuUBJ0fhJxeMA05XIJAD
	rB23+Gllh4MZcrQzVMaigKVyylcSFB54848S/rOji4Uaz4ooPIQMa0Vzh/ovpuwUmt3qX7
	XXu1GuOrWrTn62JdR1XUcSNnbCwxD+E=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-539-ZNIcDul7NMO3uoc6BLY_UQ-1; Mon, 14 Dec 2026 17:51:33 +0000
X-MC-Unique: ZNIcDul7NMO3uoc6BLY_UQ-1
X-Mimecast-MFC-AGG-ID: ZNIcDul7NMO3uoc6BLY_UQ_1797270690
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c55f02be983so84769766b.1
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 09:51:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270689; x=1797875489;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pMAwP9Y3++Ka8AK0tr8pZJs5vkry6jz69LAJcMzpgBQ=;
        b=09EEToiOOpqmtgNSvzTH3IWPGg7/UAX9FfjGrK5oRjS42PaTomffB4lPOuExsmrSbR
         5nxhAkiqmVjB1+Wluw+k5DwontpNAkUNGUWh2AdjsvXsC+ZPjVskaacG9lF8F9ctOtZo
         Z9wC2ev4NUiUWn+OyBpDm61e6FUn/zkd5bNPELzlFUYn3xKfuzk8QKORWsDg9B2XvdvA
         jq+wHdMOaw84T0SFjat89UGWiZkMKG94QnAT+sV4fgvJWvhgQEsoHRvFApO53PAguIgR
         Qnl54HTTYvyIDnuEIDNXkBJ4LmJnIkV/CPZUHq3f/QHXwzu2qoHXpDkBLxldMHTbmRcR
         /bPg==
X-Forwarded-Encrypted: i=1; AL+hErEuuQMGsIE+b5WAZ7wrYFbGPDCeiLWt3Z6o7JWqNG5muKzLzKjTSlytXhAgBUzkwz5qQO5Svyh/fK/iU2/ryg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHanR33XEAPvK+e2ItdH+xnc3otSEENkR/OZhD6eog1hrtcp9FX
	jPQkoIyDAfsKMGjvLQZ2eZ4yHBonSdFemqX1Ad6kKfxoIWsgO07HrYvF5XLsZlecNWMc7WDK4R/
	moykef/6Q2H/flPaj+MlrCBEF6adblsu6QDSWW90V1CgTPJuDCMe+liPKuA5A8I2eXqsy
X-Gm-Gg: AZFdTZeqy9ZL76Lg89JNwAmLytZcJEc69048Nf3o94Tbpz4xWj93Kf8fcmGfylVgLHT
	3TGhU0uBcl71Ywp4GOQN3At5nZOnkM7l6TUxl6TdslNj7XJNs+ECnTU7cgE3sn+CbRLrs721kJX
	Pl5c5OEIpRIXiF2rFoI0hIEVnJLcPUIk4pxXNn/Z0fVGdYsRAmbtJ4m85SnfUfoYcjSHGCvpvUa
	ILkSrVNoJkADHnqjoCkzPHIhS7Ae7IwCW+KFacmr9hYC5E8GTakyoV1q5B1WSmlTDmNmihnoB4z
	/jOUKsUiVxLSKsLKrS16dG0CDU7HgaKNYDKIRDfJWB8PSMiwOHxpWunJot5xft/IcrMBko05OSz
	zgINpq1cHF74arrkRuzvT6FRR01wPat9ceapU5WkLbQ==
X-Received: by 2002:a17:907:3f18:b0:c51:5589:355f with SMTP id a640c23a62f3a-c55f363fa8amr441131966b.5.1797270689150;
        Mon, 14 Dec 2026 09:51:29 -0800 (PST)
X-Received: by 2002:a17:907:3f18:b0:c51:5589:355f with SMTP id a640c23a62f3a-c55f363fa8amr441128266b.5.1797270688478;
        Mon, 14 Dec 2026 09:51:28 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560181710esm207629066b.81.2026.12.14.09.51.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:51:27 -0800 (PST)
Date: Mon, 14 Dec 2026 12:51:24 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Brendan Jackman <jackmanb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Jason Wang <jasowang@redhat.com>,
	Andrea Arcangeli <aarcange@redhat.com>, Dev Jain <dev.jain@arm.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>,
	Gregory Price <gourry@gourry.net>,
	"Huang, Ying" <ying.huang@linux.alibaba.com>,
	Lance Yang <lance.yang@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
	Magnus Lindholm <linmag7@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	Miaohe Lin <linmiaohe@huawei.com>, Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org, virtualization@lists.linux.dev
Subject: Re: [PATCH v12 00/11] mm/virtio: skip redundant zeroing of
 host-zeroed reported pages
Message-ID: <20261214125029-mutt-send-email-mst@kernel.org>
References: <cover.1796055726.git.mst@redhat.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <cover.1796055726.git.mst@redhat.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 5Eygqo7oP6ilHiJel9i2s7tz9hefr6MjrSTAzYsvrms_1797270690
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 14, 2026 at 09:02:39AM -0500, Michael S. Tsirkin wrote:
> 
> Many hosts immediately discard each free page guest reports.
> This means that re-zeroing them in the guest after allocation
> is redundant.

Ugh, looks like the decision to make "minor" tweaks at the
last moment before posting was not so clever (.
Pls ignore will post v13.

> This series lets a page reporting device advertise that its completed
> reports guarantee zero contents. It tracks that state through the buddy
> allocator and uses it to skip clearing freshly allocated user folios.
> 
> The series is based on Linux 7.4-rc3, commit 666539eecdf4d.
> 
> This is the first part of the project. Further hugepage support, along with
> the init_on_free and FPI_ZEROED additions suggested by Matthew Wilcox,
> is left for follow-up work if this series is merged.
> 
> Patches 1-2 add PG_zeroed tracking and the page reporting device's zeroing
> guarantee.
> 
> Patches 3-5 skip redundant zeroing in the PMD THP, order-0 (including
> x86), and mTHP anonymous allocation paths.
> 
> Patch 6 adds VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED to negotiate this
> with host.
> 
> Patch 7 adds a flush parameter with an approximate reporting budget for
> deterministic testing.
> 
> For a 512 MiB anonymous allocation using MADV_POPULATE_WRITE in a 2 GiB,
> one-vCPU KVM guest, ten samples per mode gave:
> 
>   task-clock              feature off          feature on
>   PMD THP                 229.0 +/- 20.0 ms     74.7 +/- 35.8 ms
>   order-0                 336.1 +/-  6.5 ms     99.2 +/- 19.3 ms
> 
> Assisted-by: LLM
> 
> Changes since v11:
> - 4 new patches 
>   virtio_ring: add virtqueue_enable_cb_delayed_max
>   virtio_balloon: submit reported pages as individual buffers
>   hibernation: clear reported free pages before saving the image
>   hibernation: clear zeroed free pages before saving the image
> 
>   to address code review issues. The 1st 3 fix existing issues and have
>   been posted separately, including here for completeness.
> 
> - Fix DEVICE_INIT_REPORTED with page poisoning and init_on_free.
> 
> - Make the flush only accept 1 as a value, avoids integer wrap arounds.
> 
> Changes since v10:
> - Rewritten along the lines suggested by Matthew Wilcox [1].
> 
> [1] https://lore.kernel.org/all/aiePVsiV-w-IZ8A4@casper.infradead.org/
> 
> 
> Michael S. Tsirkin (11):
>   virtio_ring: add virtqueue_enable_cb_delayed_max
>   virtio_balloon: submit reported pages as individual buffers
>   hibernation: clear reported free pages before saving the image
>   mm: add PG_zeroed page flag and buddy merge tracking
>   hibernation: clear zeroed free pages before saving the image
>   mm: page_reporting: support host-zeroed reported pages
>   mm: skip zeroing in vma_alloc_anon_folio_pmd for pre-zeroed pages
>   mm: skip zeroing of pre-zeroed order-0 user pages
>   mm: skip zeroing in alloc_anon_folio for pre-zeroed pages
>   virtio_balloon: add DEVICE_INIT_REPORTED feature
>   mm: page_reporting: add flush parameter
> 
>  drivers/virtio/virtio_balloon.c     |  78 +++++++++++++----
>  drivers/virtio/virtio_ring.c        | 127 ++++++++++++++++++++++++++++
>  include/linux/highmem.h             |  31 ++++++-
>  include/linux/mm.h                  |  29 ++++++-
>  include/linux/page-flags.h          |  15 +++-
>  include/linux/page_reporting.h      |   8 ++
>  include/linux/virtio.h              |   2 +
>  include/uapi/linux/virtio_balloon.h |   1 +
>  kernel/power/snapshot.c             |   6 ++
>  mm/huge_memory.c                    |  11 +--
>  mm/memory.c                         |  10 +--
>  mm/page_alloc.c                     |  43 ++++++++--
>  mm/page_reporting.c                 |  33 ++++++++
>  13 files changed, 347 insertions(+), 47 deletions(-)
> 
> -- 
> MST
> 

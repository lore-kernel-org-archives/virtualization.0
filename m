Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256964;
	b=Do/wMwuz/hfKcVgehzeOplkntw5J4Kxs0UyjB+TD1QtbAJHIgw8dfjV3SHDNcDa+k3m/
	 Nj/+qwQTu7h11k13kn5tF52KcTWmvzuM39CW7gI5exi+qGU9C7lIdgDeqvWFaSX2bQ2v6
	 R8pVghnEp3vC6tOkNlp+E+nKfQLgZD3c49th4Gq+0uX5/+EbMxiBcSjmu1jPjQ4F+5oCh
	 OAnYWF7elU95JNZWyNsPAFLgwbylAQ60DLE/4S3xfRD4SRItComwem9ND9petEfRl1Hhs
	 78OZYeb54GwSHqSwrGVidRrDXtUXlmJ7oF0TCnLmJPwjS8hrAEYew0XgyKv7FCeoeiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256964;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 X-Mailer:X-Mutt-Fcc:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=QQNrCLhDNqonQAaWiIVnTJl6W8fYejXbUeaRJVQldMA=;
	b=xXtqPtNAjL6ycs1roN8wb6eNDX3pYC65ob0JR0zuHIYoyeRCpqS0E3PsQFXm2hdLj2X6
	 tt6/HyRdPMbj7+Xe9gJNdwFz5HOOLUIR2YMl1Yn+fBZTzmtYA9+8nuT0ipgvgwTu1iMzF
	 ydgXe2oejjAqVC5iwYwXLJ5wtgTFMS4c5anTYLJwiEGnDx41AWav6JyWSwXLg6PM29bvm
	 x97mxJcNhk51XM4e/ER4EtLsZiKv8EL2qhZdV5XyP584KSr6m/UW/gCubqp0VOW4YdA1A
	 ih4gttjOubrv0OzVIGpBtsU2ulho836ZzeGZ2tsrKXnbQj36wh6HGVu/8v4spXHJZgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dF28Yogo;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43986606A31D
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 14:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43986606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dF28Yogo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256963;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=QQNrCLhDNqonQAaWiIVnTJl6W8fYejXbUeaRJVQldMA=;
	b=dF28YogocCl6pJttcPHTDcaKlFw9ghC7i29wcH/CTshc/v8vJyvhe81q1rVIjO7RK33oT4
	Z2Hpz5PNduEZTh7XhHRidVifRf0v8Vx0O6dpsU7vTiG5qcLIg71e9e/86rSPiJkhIpC33K
	jaiBLTZbze2focW1JlsO1+uaoGY7nJY=
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-626-l77Au1-7MPK12rnlnZJLYA-1; Mon, 14 Dec 2026 14:02:41 +0000
X-MC-Unique: l77Au1-7MPK12rnlnZJLYA-1
X-Mimecast-MFC-AGG-ID: l77Au1-7MPK12rnlnZJLYA_1797256960
Received: by mail-lf1-f69.google.com with SMTP id 2adb3069b0e04-5be5c404468so1282470e87.0
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 06:02:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256960; x=1797861760;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QQNrCLhDNqonQAaWiIVnTJl6W8fYejXbUeaRJVQldMA=;
        b=BTneA4gYbn1ejDE96VmtTnB8dxQDw4lKazzlG5Y9gvpFtdEquAKa4/79b16AGsUhGT
         iz2xpRh0gmY5HhETkmEJy9C5wO7iDD4KKXVRKvKjRMu3WjrirWik07mpsMMBdKaAgJGj
         IUuSzHQwgJn1J3Vj5PVXx01xGRZfoU4r9hWop8RuvRjzUwqKFM6k/aoVaZoAPC6UX0fb
         0JJPAA8DqTPjRaRP8c60UApmgsjLttC2kipy6rQNJrd+E+DFBEW9mjQCRLtySEpM18zz
         GneQDQX/E+JRJRyB+qTv7jQ24Bzmw/FE2mDyGy+UDMeliitmKVhHW/mPpyqWJ9fHiySY
         Debw==
X-Forwarded-Encrypted: i=1; AL+hErEV7CTLtvd2WLNf3VfAX/eF5cMc/j3L5TyTu7+vIFjFfvH9W2gXL+4b4MRX2g1cQc9Gw0QxG5KTliQJuaD3uQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uF4yB5bvfS+EkhJaF46bK2zWRK70wG3WPoV+DUcwG6mv4pn5Jtx
	5wwWFFVof5FVLUote8073jdbjFfszB6UZWPKizTfXX3+ShtNhjRRfarqSSDf97uGc9scx956Jod
	Wc22VJWSYTlEyR9WT6BKOQESrYVoFmsn32UkczgDTg5vAgDbl4eJDYf9kEPdz9HoKry7I
X-Gm-Gg: AZFdTZc05rAXnze9G+xM0jsGA+afa4NObz7VulIyhJuC3QD+2W3rUclGwyaWDtyO4dZ
	cmZoAgrD9r26bAJbRCBCNLLoXqYOAuKQhUvXgB5FMm5GjiqNoiK1bkYvnNo7He42vWtUawzt/Tz
	em44sOPLUKAqIF0bJVg0KKtMzZj4jjrDJqRXBFemARtg3SWxVFydooNB04/AKOcA9NEXPicSeM3
	I8Dp1h2JJWfqccJYWuwtqi3zF6h1WYbCPJuuM+nspaBBGBGPm5EP8w+2gMrZUEtAdOOjiDyp4Xg
	vDA7MJoi8s0Fu0DVb6YhRJIGvfOpz7jOxmTOXOblCRb0VEweF0YVot5bLj1FBjggVB6ckG7av8C
	9f0dEGQED4yWf0kRRSA7AybozNlkjQbZf4LobMKHHxw==
X-Received: by 2002:a05:6512:34c1:b0:5b8:f0d9:98cc with SMTP id 2adb3069b0e04-5c52cd4f507mr572532e87.61.1797256960132;
        Mon, 14 Dec 2026 06:02:40 -0800 (PST)
X-Received: by 2002:a05:6512:34c1:b0:5b8:f0d9:98cc with SMTP id 2adb3069b0e04-5c52cd4f507mr572465e87.61.1797256959430;
        Mon, 14 Dec 2026 06:02:39 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d16cf51sm9773734f8f.45.2026.12.14.06.02.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:02:38 -0800 (PST)
Date: Mon, 14 Dec 2026 09:02:36 -0500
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
Subject: [PATCH v12 00/11] mm/virtio: skip redundant zeroing of host-zeroed
 reported pages
Message-ID: <cover.1796055726.git.mst@redhat.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Nk58l8bI4D7Lc2wG-eO_JkdCF5JGpKNnru7pjNICHJU_1797256960
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline


Many hosts immediately discard each free page guest reports.
This means that re-zeroing them in the guest after allocation
is redundant.

This series lets a page reporting device advertise that its completed
reports guarantee zero contents. It tracks that state through the buddy
allocator and uses it to skip clearing freshly allocated user folios.

The series is based on Linux 7.4-rc3, commit 666539eecdf4d.

This is the first part of the project. Further hugepage support, along with
the init_on_free and FPI_ZEROED additions suggested by Matthew Wilcox,
is left for follow-up work if this series is merged.

Patches 1-2 add PG_zeroed tracking and the page reporting device's zeroing
guarantee.

Patches 3-5 skip redundant zeroing in the PMD THP, order-0 (including
x86), and mTHP anonymous allocation paths.

Patch 6 adds VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED to negotiate this
with host.

Patch 7 adds a flush parameter with an approximate reporting budget for
deterministic testing.

For a 512 MiB anonymous allocation using MADV_POPULATE_WRITE in a 2 GiB,
one-vCPU KVM guest, ten samples per mode gave:

  task-clock              feature off          feature on
  PMD THP                 229.0 +/- 20.0 ms     74.7 +/- 35.8 ms
  order-0                 336.1 +/-  6.5 ms     99.2 +/- 19.3 ms

Assisted-by: LLM

Changes since v11:
- 4 new patches 
  virtio_ring: add virtqueue_enable_cb_delayed_max
  virtio_balloon: submit reported pages as individual buffers
  hibernation: clear reported free pages before saving the image
  hibernation: clear zeroed free pages before saving the image

  to address code review issues. The 1st 3 fix existing issues and have
  been posted separately, including here for completeness.

- Fix DEVICE_INIT_REPORTED with page poisoning and init_on_free.

- Make the flush only accept 1 as a value, avoids integer wrap arounds.

Changes since v10:
- Rewritten along the lines suggested by Matthew Wilcox [1].

[1] https://lore.kernel.org/all/aiePVsiV-w-IZ8A4@casper.infradead.org/


Michael S. Tsirkin (11):
  virtio_ring: add virtqueue_enable_cb_delayed_max
  virtio_balloon: submit reported pages as individual buffers
  hibernation: clear reported free pages before saving the image
  mm: add PG_zeroed page flag and buddy merge tracking
  hibernation: clear zeroed free pages before saving the image
  mm: page_reporting: support host-zeroed reported pages
  mm: skip zeroing in vma_alloc_anon_folio_pmd for pre-zeroed pages
  mm: skip zeroing of pre-zeroed order-0 user pages
  mm: skip zeroing in alloc_anon_folio for pre-zeroed pages
  virtio_balloon: add DEVICE_INIT_REPORTED feature
  mm: page_reporting: add flush parameter

 drivers/virtio/virtio_balloon.c     |  78 +++++++++++++----
 drivers/virtio/virtio_ring.c        | 127 ++++++++++++++++++++++++++++
 include/linux/highmem.h             |  31 ++++++-
 include/linux/mm.h                  |  29 ++++++-
 include/linux/page-flags.h          |  15 +++-
 include/linux/page_reporting.h      |   8 ++
 include/linux/virtio.h              |   2 +
 include/uapi/linux/virtio_balloon.h |   1 +
 kernel/power/snapshot.c             |   6 ++
 mm/huge_memory.c                    |  11 +--
 mm/memory.c                         |  10 +--
 mm/page_alloc.c                     |  43 ++++++++--
 mm/page_reporting.c                 |  33 ++++++++
 13 files changed, 347 insertions(+), 47 deletions(-)

-- 
MST


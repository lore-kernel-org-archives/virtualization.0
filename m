Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256993;
	b=jrtRvS1yTzak8dSGsJtVgqfKhE82qOCQRzKAbCVtQFNclUgnfBYLzmxL0LYIl/el3p6t
	 fvg7dtUyEffeVwIO2XhcYfqXU3F5eI8EJnXKh3PWlJxgZJCRld2LOxW0zE30jCKW9cEBo
	 LZikk+6g+W0EJYSGGGAMV3Df31AEphm+HOAAQcKzEmSMkOsM1WOyvb1W58LNaV+LHwZ6V
	 RPdJQOL6w+83NlD3BtegH2wjU4j1D8cY94Z1MY9M2efXj5XiqQn0SYJnD/t7RBw0v2O4D
	 iOleMsL8rU7rVMgrD6RK5cfGfxh9XQHJXcrXRrMcw7tuf5zQS+Dk8I8eQ5AjiKR3uSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256993;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mailer:X-Mutt-Fcc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=A4AW+1r5ioYbTqiBhF66CNLfZpJFNCdMJyMeafN4jyY=;
	b=Y881qCuaCpkFffnLDhMWi+o3bx19WwWjG7WoZT3TLFBGyEAO8Y7xwgYMtD7xOyZab99Z
	 tsjUEnMXDcy45bqL7wgJuuI52poMBkWudmxIlCN0rSSei1XesNzsCaKE6s1TQ4XVAP89j
	 6UmDfgHF2WtP0+d99vlmUG6PN4GmpqGO0gzL7bBJkDPnVtS+9zQIeariEu3Fi7A6tQXzv
	 eppk1Xic42I7mP5CtflilU1vRLk1bWLjqyQs5p4teHXeAJp7RwB1nFIHis/80gsnC+qCN
	 //NKEzoTBdode02uSlMhS9qaJbNQIsb6szErOYVFB59bHMdKL+7t4dlnWzQDNU0gZIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GkbUq57Y;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E233606A31D
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 14:03:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E233606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GkbUq57Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256992;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=A4AW+1r5ioYbTqiBhF66CNLfZpJFNCdMJyMeafN4jyY=;
	b=GkbUq57Yj3/iIYmjRGYQcEn6yb7E12iUJPfzKdeQg81q+ZiUKaRY/CC+yhPg9rEPTB3Et5
	h/ZEcAJZhVGNiSQZMo75XOwJdcLjEj/87jWKt7Z1KdzP6SRc3cyxLdR05M+L5IEga9n9DM
	GzDWBUp79IeTolW68V5jZ9Emu9sGUWo=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-513-znKrWTQJMm6S2uWNh_IrIg-1; Mon, 14 Dec 2026 14:03:09 +0000
X-MC-Unique: znKrWTQJMm6S2uWNh_IrIg-1
X-Mimecast-MFC-AGG-ID: znKrWTQJMm6S2uWNh_IrIg_1797256988
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4aae099f5baso1929358f8f.1
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 06:03:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256988; x=1797861788;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A4AW+1r5ioYbTqiBhF66CNLfZpJFNCdMJyMeafN4jyY=;
        b=NLevmqtcYOnAwgSGvUGUXgzvRYoCmWGweNpRoVBzeZ38K79NHBqul/k540KIF8Ywsx
         J1Jl8tHTgaoXKSMR+KRLdn72TD/h8qaGOX+N3nnzmTGCoz29CJMqrSmDQeK9l3Nht8eD
         ba/cnE/mRSHo81DlkpX1eTZ7c1vphnivpaKVnChjvYiC/fsvdID8XxYohiSdCPIShROO
         DPpXdmBUgnJOlgLUqAv9bseovKrRYzmDrneb9bvelhZVM49Yzvezsxo4YqlHfflObEDg
         xERNPUlb7rUC0szl8IGgbBd7YRZ+lx3WO5+fWTJLvNLPQH5GcxKs8AVBKDFNFkI8StYE
         Rp8g==
X-Forwarded-Encrypted: i=1; AL+hErEnUlgrcD6Cf96kWaCm17024u5Rj2VYTJN0QS5yQo1EdQNVaMX6eyHsWCQ+gLN/fxJTM8jyncg1swSjH0ig3A==@lists.linux.dev
X-Gm-Message-State: AB4q+uEvFzrD0OT9LEnWtWnm5Lo0Vw3S29HEy4b3d9nh4mVTs/QfGu0N
	A8L3x5tWLqXHybzVpAVKIfDZSkOR+cXFo2TcjizJjYS3hWABP2wX5dNnjfdA4plTqdNTjX5i4cv
	9kgaGoHh7AZ5ts8hCUwkzh3EsH9J2tzPmQoWTCtEs9R6uHthOtLWtQFfWAKWTexTtjzri
X-Gm-Gg: AZFdTZezK/4iPLYJUFySoDD31dS+qsEbEOdDTTAxi+UObRIBxrEEQPAeSksi0l7newL
	0yTEjElKfJw4Rfd5efr3tCwcXNChGYsvREJSVtEVifPqHhQgI1nkZnya/ABQoXdse4oz5HcUvi9
	f7BZ0Z3DGQGlOc/J2czmhYtJQRONK38TfAfP2WyKXYh/OjOAnMygu7uYr1UxPcS+tmTBZD6RxQB
	7LFeKCaAHu8BDdvNdjYuUp4YiuL7IV4f8u/WbU4SIGvHq8xF0fcf8EzBlYyVtjYJklAU7WhSwiA
	JDP9Jn8/vLtYYZc9mY/VgYetcTemx5EchgThCL+dqd7SUcnk/hTIgrLL/lFgjIxodZVNJ6Lc9sn
	SpLJZRM+aN7OKpWuzO42I5fEyM7dXh1fLe4gYBdx0Rw==
X-Received: by 2002:a05:6000:2ad2:b0:4a4:f208:6a46 with SMTP id ffacd0b85a97d-4e4e6c7fe29mr8547897f8f.13.1797256987848;
        Mon, 14 Dec 2026 06:03:07 -0800 (PST)
X-Received: by 2002:a05:6000:2ad2:b0:4a4:f208:6a46 with SMTP id ffacd0b85a97d-4e4e6c7fe29mr8547821f8f.13.1797256987043;
        Mon, 14 Dec 2026 06:03:07 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2091ecsm10633630f8f.9.2026.12.14.06.03.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:03:04 -0800 (PST)
Date: Mon, 14 Dec 2026 09:03:02 -0500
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
	linux-mm@kvack.org, virtualization@lists.linux.dev,
	"Liam R. Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>
Subject: [PATCH v12 06/11] mm: page_reporting: support host-zeroed reported
 pages
Message-ID: <1c2c52ea64dad1bc839dc217b7a471c2f7e44754.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: r3qrDvfgCp9KtvMTaLxaxElBRRZxsY4FbXmURa9SvYM_1797256988
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Add a host_zeroes_pages flag to page_reporting_dev_info, allowing
page reporting devices to declare that their host zeros reported pages
on reclaim.

On successful reporting by such a device that guarantees zero contents, set
PG_zeroed.

Note, that hosts zero the pages for guests, safely, even on
architectures with aliasing data caches, and even without knowing the
guest user virtual addresses.

Specifically, ARM64 data caches behave as PIPT; KVM handles cache maintenance
around stage-2 mappings and invalidates the whole I-cache when it aliases.
On aliasing MIPS, host unmapping flushes the whole D-cache, and slow GUP
flushes the host aliases of replacement backing pages before KVM maps
them.

Any host that can't handle this, will simply not set the flag in its
page reporting device.

No driver sets host_zeroes_pages yet.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Assisted-by: LLM
---
 include/linux/page_reporting.h | 8 ++++++++
 mm/page_reporting.c            | 3 +++
 2 files changed, 11 insertions(+)

diff --git a/include/linux/page_reporting.h b/include/linux/page_reporting.h
index 272b1274efdc1..49adfc5d45804 100644
--- a/include/linux/page_reporting.h
+++ b/include/linux/page_reporting.h
@@ -13,6 +13,14 @@ struct page_reporting_dev_info {
 	int (*report)(struct page_reporting_dev_info *prdev,
 		      struct scatterlist *sg, unsigned int nents);
 
+	/*
+	 * If true, the host zeros reported pages on reclaim.
+	 * This includes any architecture-required cache flushing or
+	 * invalidation, especially on architectures with aliasing data
+	 * caches, so guest accesses observe the zeroed contents.
+	 */
+	bool host_zeroes_pages;
+
 	/* work struct for processing reports */
 	struct delayed_work work;
 
diff --git a/mm/page_reporting.c b/mm/page_reporting.c
index de587be178010..841dcd64777d1 100644
--- a/mm/page_reporting.c
+++ b/mm/page_reporting.c
@@ -127,6 +127,9 @@ page_reporting_drain(struct page_reporting_dev_info *prdev,
 		int mt = get_pageblock_migratetype(page);
 		unsigned int order = get_order(sg->length);
 
+		if (reported && prdev->host_zeroes_pages)
+			__SetPageZeroed(page);
+
 		__putback_isolated_page(page, order, mt);
 
 		/* If the pages were not reported due to error skip flagging */
-- 
MST


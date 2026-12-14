Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256987;
	b=OZkM+5JWzMq+GudXffSnUQkTut3RBY5rmqURodzzha734o2RuW/n7nruzFqjkcq/4NCj
	 cRUX4CJfzAHu7v3ehbwswW+xSoBpYxsb1jVP/1XGeWavEaD0iyhGQ71DWx5gxHVctHKWf
	 8FpEWuEaTcCVO4nVTF2gLo6hMy+l7nw4AXwCGE5SjU/qjv9g0Hu5PqI626sqLjtspF93O
	 bTJH0brKXPbrwCzSDXVQWxTAysOlujx34jQRNHE1SU/FrqdrbKbl1m01mO/G1YCAXkOYn
	 g4V4qj2gBOzu/EOCLxbwtOKjbH070X1l0coR4W1UeyU9hIkBUWL39eGTICLmEj/RmIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256987;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mailer:X-Mutt-Fcc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=/WNWBbfTiCIvzcVZW1jzL342oWuTTbrZZ1Tt7wUTL6Y=;
	b=uuJTMD5g6UgwT268ygr89+Z4fjx9jcBcQ/6EbOzWjxIlQH7/kFLr+EveQaCqPyMHIFsq
	 bLsCJeF/lCCdlpw4PL6NRWjrXnCtYPz6XtmYoc1p8YhVjQteoo6m/ocoEWv3WAc/rgxdr
	 HEUmfrZZf3eUpwAS6SM5RQe+u7BT+v7jc0daibh5gGLVVDF34T5MobCyB6TSvL+KeEl2T
	 yPJ05UILg5bWmoQlAihC+6F1oedPUgJX3HAEbFluQj3Bk4uHgrHQjNtBI+0gGGOOud50o
	 IqHDQykHY/014GT5TP4SmCMThw5N8SnTqo3HpmH6MDw0c47Ki62clJfmBIfc8DjgiBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MbTH6+8L;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3945C606A329
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 14:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3945C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MbTH6+8L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256986;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/WNWBbfTiCIvzcVZW1jzL342oWuTTbrZZ1Tt7wUTL6Y=;
	b=MbTH6+8Ll9//mursZ8f6wjr5PWzGigrVc1sm5a1c7YtLdmxlwNN4ht+KupCcafwTIrtIPV
	IthnJdn5e1kWlBeKCii47WIXklA57qgTZIYTZD5zkUf303TQFTHjAX+b3plDDEWoPGcCNB
	zRxRr+Yvpb8vzz/xD7xZ/qDer/GEw9I=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-275-O497LYluOe-1NyaejM2ESw-1; Mon, 14 Dec 2026 14:03:03 +0000
X-MC-Unique: O497LYluOe-1NyaejM2ESw-1
X-Mimecast-MFC-AGG-ID: O497LYluOe-1NyaejM2ESw_1797256983
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a009f82bedso26743735e9.0
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 06:03:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256982; x=1797861782;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/WNWBbfTiCIvzcVZW1jzL342oWuTTbrZZ1Tt7wUTL6Y=;
        b=omG6MUhipbwo08UDZKTd9L3FOFOWBAP7ML8jZklGX4FwPEVQAxvcXGsyLc1kPsdrRz
         woaHiR9fuUNnRWRurFMT91f5Bj2HUPwbu+5R5XoPo9Mp+nJgvm867JI+AHnglYM4rYIY
         AtrEg++W77fbwgS94conJy3kGB4yybcQEL45kir1Pa+E4TuJ7oQalaKUtGo1BOvyDnEV
         e+Xz2XXrxDEybW+Eg+2f8BWD8qiiDMVEym1U9rfwefZb5vFo57vyyh1BbSTxIXzD44K1
         4x1IlEQirlCHAbPeZ1RgBDFy30H5j/uSZjwfoEbtIRNzP3bxwE5+xwX9Pc0w18f8kkVT
         Vxrg==
X-Forwarded-Encrypted: i=1; AL+hErFYAU9qSmP0tmz5N3HQi9J1XKCiDWqpdnP8UcOUJUaYMr7XQ/fK0yAmiY3U3rrtABupFOgCPI1vO3xUVfVsiQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/AisWABSNpFDgUhjTAsgixYJP0f6D6hj/w1vJKWL7R9u90JSdU
	hOEM3XV3OIfN41j0nt+2IQgmWGlw/PpSYNn7ptN7oJnIaqAGj88i1A8jx7IBv9ibuMZD3kaNkvc
	axFCthAg/V/cKRl3eNv0HyQxgz7506Q6o5idhQYoKBu6yhQrHWnfPICwbtouRtNLtLsCE
X-Gm-Gg: AZFdTZfUcnIc7FRNvyl+6oN5q+HGryB51nBwdLAhQ0QpSEfHbYdQrAMcbep948gCB4U
	ofOMIyhDlg9xuxkf3ZVBP0dme4a1YF4P4R/TbzILoBofMJSmjFk8zSDal/agBQh0gu3KXjts1gM
	OvHHLsPDbiXU7wQZDm5QKHJWg/qNW99piFnFj9oNkXXv/qppByKCA1dcPlLOw3Td6+jxBSEjdbS
	TGTiwJ3aB5zKV/xvnkcNRUJQ5dBJ0X+ODf3SPPwnovFqx7ZuxyuTI8YmYdksDJmTFu/ufVPu6gV
	gZYnm2ouVyqdsnW8QNMdyoNisRFFntrqqGuX1bOzRskXVxxYP1sCNvB4OGsG6Zh7Vx3yCethFOI
	i2IzVMldTIOFHXk+La/lz2sVDDQ9+Cu0d+7hfKlgX5w==
X-Received: by 2002:a05:600c:19c7:b0:4bd:83a7:2ff4 with SMTP id 5b1f17b1804b1-4bd83a738dfmr46491685e9.11.1797256982519;
        Mon, 14 Dec 2026 06:03:02 -0800 (PST)
X-Received: by 2002:a05:600c:19c7:b0:4bd:83a7:2ff4 with SMTP id 5b1f17b1804b1-4bd83a738dfmr46490875e9.11.1797256981893;
        Mon, 14 Dec 2026 06:03:01 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm259628925e9.5.2026.12.14.06.02.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:03:01 -0800 (PST)
Date: Mon, 14 Dec 2026 09:02:58 -0500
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
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Pavel Machek <pavel@kernel.org>,
	linux-pm@vger.kernel.org
Subject: [PATCH v12 05/11] hibernation: clear zeroed free pages before saving
 the image
Message-ID: <ab55971b5287e9714ae928b53f488f65882919f7.1797256779.git.mst@redhat.com>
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
X-Mimecast-MFC-PROC-ID: 14BwE7Q_RzaiYKU6mudrk1RgIkI4mQjUKEOhJ7SyA6Q_1797256983
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The restore kernel can use free page frames as scratch memory. Their
contents are not saved in the hibernation image, but their struct page
entries are. Preserving PG_zeroed would therefore make the restored
allocator think the modified pages are zero.

Clear PG_zeroed alongside PG_reported in mark_free_pages().

Assisted-by: LLM
Fixes: 9be4649ee477a ("mm: add PG_zeroed page flag and buddy merge tracking")
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
---
 kernel/power/snapshot.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index 2b32d882da5c4..15e308cd3e9af 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -1278,6 +1278,7 @@ static void mark_free_pages(struct zone *zone)
 			 * Free page contents are not preserved across hibernation.
 			 */
 			ClearPageReported(page);
+			ClearPageZeroed(page);
 
 			pfn = page_to_pfn(page);
 			for (i = 0; i < (1UL << order); i++) {
-- 
MST


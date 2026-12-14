Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257009;
	b=p+3+W584XbnGyf/iy+szHx36V9567bAd8l4Nx64uV2Hvx2VqadeaI1ZJStFAaxsFlntz
	 o+Vnht3QI5m4qRO/A4Mtj3GUz5HQNRLd5ybXoWFUaHc7zhIyzI8qPr0Moe1XPfzAJmHoR
	 nrwO2QFdkoOTc29BOnzdSbPKQc29OS8Xmo+AQk1vxv/FQJjFUviJTieRvMCjCxq3Fe4+2
	 ScVMQuoWaKxlQZ3g9PEomp++ntnvFHKOrxuThTknGAXcPuO92WjFGfXTiGRW1qNMs1nLV
	 cDyiD5pitnMVPOJe6nj3DuaueEfFeHn44ZnhdcwqD/mvA1IqA/WKsqLwf/Sc+aS1EWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257009;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mailer:X-Mutt-Fcc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=7LlD6JOOvMq1xqCZn/XtstVotcjBU50FyX+aDkSy/sc=;
	b=u5FSnb1LYGiKQHaUlFl0t+/1qozdhQV7hVOn5VVE8E1i18ZZSvFYbktSjucLZMpzNm8W
	 QrUgB6Lo5fBXTI+WHOhQL5kLtXrmNqI7Y9DOT8o5gCfyzCd4lhulCzL65Q3Hriq9rsV9r
	 8oM618Dd7quJ8u5MKNLYjwgLThkYdg0pHEv5oEbp0lyEAlu8wcl4c6+A8E87vPcinos3D
	 T9UVZ6/t1AkEAf4S/O24q1Ym8fCDbuWNFfCYAm4qQDEnnW0GOfmHGCPm8YgvmH72H2MVl
	 vrOYdp8YbHjYzKQG4PK1XLV+8bPsvuLiVyXK1Dr96sjoAfze1TN0R74pobVwUL9cHlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=C2zrwScY;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF30606A327
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 14:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DF30606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=C2zrwScY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797257008;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7LlD6JOOvMq1xqCZn/XtstVotcjBU50FyX+aDkSy/sc=;
	b=C2zrwScYkWEo7PBViZ2j3v2hHKF8E9stbsK41aljU+5pr4qSVN8OTAR3MuXDmIEWPQV50j
	Ab9mbsaQZxMlFaA7axdJ4/oiwg23eFXtVeEhaWr4VdsEj+dQ/ZADYtnWfK2jUXoqJqpTE3
	GeiLk6ncn+OjQmlf/P3ypza1hTMsXIA=
X-MC-Rep: binary re single
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-280-KKcc4jRlOTaY3FL7ee5wMA-1; Mon, 14 Dec 2026 14:03:26 +0000
X-MC-Unique: KKcc4jRlOTaY3FL7ee5wMA-1
X-Mimecast-MFC-AGG-ID: KKcc4jRlOTaY3FL7ee5wMA_1797257005
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4c6ed3aad4cso2111651f8f.1
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 06:03:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257005; x=1797861805;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7LlD6JOOvMq1xqCZn/XtstVotcjBU50FyX+aDkSy/sc=;
        b=HjLoNx9wbRoUGmwR2dsD/kY7DlEVxur7IrL4AeuT+ujASuS6KU7ymtrDSfnpOlccuv
         Yfm60k2z8vbqgZHOFUTKH7cwXvEAWoqMBGJ+u5/xB9TyDZ8q5GrBrYFeUhsdCDU7QDD/
         HDUw+/Fiy5UjkEHanprBe3KREClMvL0S0sxmULlyze1WadAVX09hOj+AWdheYkTBrPsk
         IDDXuHX7enUxWaeu1gC1L9PQe2BEo/CGo7FyAJ3TeH3tMNOULzXoAepgnc8X62BIyK59
         6Z3SRDWn1P2tBDZsSvMKjV8mYzMllsCeMARQaVlKbocxH+2kWi7snDxIdJqgp9+flPTF
         o7Vw==
X-Forwarded-Encrypted: i=1; AL+hErEzD1dhO1nHSYQg0BIB7j0+fFwtalXP79EL3o8d3SS0DEzFj6Y7l7YMg2ssRfTAWouBtuCYfCBbgMrQhlkRRQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uH6IzsusN1V/W7/gzEyMCoLroTpFC/J7Z64C608RTa2d5jr/N0p
	K4q4Xhu8t+YYEYLTe04Weak2dxjJQwREGYJJWx1ig4fL2JZqDPO6A8rW/e0769/d65xrYNaMpvB
	zSjgjPxM1BYjf6EJGJuS+ztvQhHoidVTc26q7cEl+g28gSdw0yk4JiJBvHZHn7d7JSptv
X-Gm-Gg: AZFdTZcOWl5xwj/gzDhU/Vp/P/DjKUCxOxJM6uLMtAPryS7vtQTyQlm4hPKClbLjVzm
	jqnHWYkwTch3DIuApGOwhlmwKfE3W1LCeNJeDWcNxSkMOFSDjzJXw3nRJWXQ6JTjQqRtJJbbrEo
	qzvptMH9T3dU23/V9JZztwOnJMib9LXD/yPNpLiULnqxQn+/YMVgf9nmgSQ0vfmORZFL5pib1nO
	06mEYp9XlR0Sl6EcP7J4dwYsyN+LedOs+bWyXueXsJs0QrcNsyf6SAk2rrEY/YqPl/VYQhqPWzS
	I4SmUs3wXk3K8SA4tvLR+FvIUz57+8752FtKL7y2LEC+MYteVecHlgEbLxPNC+oTqqCdwiLHFtl
	8FRI7hmcRYzQL5pESxTvp5oFYV6ggChTkA3ZtjRHPQA==
X-Received: by 2002:a05:6000:40c9:b0:491:68e2:bf2f with SMTP id ffacd0b85a97d-4e55a8ce57bmr10286171f8f.52.1797257004442;
        Mon, 14 Dec 2026 06:03:24 -0800 (PST)
X-Received: by 2002:a05:6000:40c9:b0:491:68e2:bf2f with SMTP id ffacd0b85a97d-4e55a8ce57bmr10286094f8f.52.1797257003846;
        Mon, 14 Dec 2026 06:03:23 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a1518d3sm11230715f8f.8.2026.12.14.06.03.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:03:20 -0800 (PST)
Date: Mon, 14 Dec 2026 09:03:17 -0500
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
	Mike Rapoport <rppt@kernel.org>
Subject: [PATCH v12 09/11] mm: skip zeroing in alloc_anon_folio for
 pre-zeroed pages
Message-ID: <8fcf4457ce17c54b68e30d6a6772e0deaca5c49e.1797256779.git.mst@redhat.com>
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
X-Mimecast-MFC-PROC-ID: AkbpN1EqBFk1JtYMuSFR_z2F-qH_YmrxOODabJy9mJ0_1797257005
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Initialize newly allocated anonymous multi-size THP folios through
folio_init_user().

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Assisted-by: LLM
---
 mm/memory.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/mm/memory.c b/mm/memory.c
index 0fb676dd2bd63..5648da88be71c 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5436,15 +5436,7 @@ static struct folio *alloc_anon_folio(struct vm_fault *vmf)
 			goto fallback;
 		}
 		folio_throttle_swaprate(folio, gfp);
-		/*
-		 * When a folio is not zeroed during allocation
-		 * (__GFP_ZERO not used) or user folios require special
-		 * handling, folio_zero_user() is used to make sure
-		 * that the page corresponding to the faulting address
-		 * will be hot in the cache after zeroing.
-		 */
-		if (user_alloc_needs_zeroing())
-			folio_zero_user(folio, vmf->address);
+		folio_init_user(folio, vmf->address);
 		return folio;
 next:
 		count_mthp_stat(order, MTHP_STAT_ANON_FAULT_FALLBACK);
-- 
MST


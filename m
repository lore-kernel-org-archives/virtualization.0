Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256979;
	b=l8Ye6kAX0pMjZRdP9eJhWKNGggFiSG4TX7n6ojo36s+rKN29q2JURCSeiCy6UTwsLT/Y
	 MESzv636Q4itZO7iPSVNawriQu6pLnwi5UtGUQRitSBFtfAkLua8xp66Yk2JR4WLKwH35
	 PuUPn+mareTxt+Mh8YYFnJLQN2WWy/rDkSjDOpxHFBQeX+RSL3M3EwpN/TKqo0DX7nCF2
	 8ztJgZ373gpaGuE3GpDLFdtx4DPYNxZ7Ta+dG9Q4fSpkz5s604sNKnbSRX7D5woYFG033
	 A2jLJQBDQKiQUWKdaLA22dRLkifWyCEes/zGJ5PJUoXpibSmLyIKu4hH9QauagU44Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256979;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mailer:X-Mutt-Fcc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=ZfytlPydjaH098Pt+Ix7UOG2nRnqAqR2gmn5uAYEz0g=;
	b=SkkF8HVskzB17CkqNIrHoogGckuCMheddXqTObKG2ywEisex6jmYhJ4xFZLwm4W8gSS4
	 6HM7i80jDchQdkmPf/zrkChAnO0AMWK1LQnFHukOy84PUVLmMDm8acLXS51GrtKbgTQQ8
	 kz/jcGDUeS6rCV/YQ1TdreFwvSu9W79g7nyKvdTA7AGT0cJhvuB2sRV8D92aWHy4lO+5s
	 awQedWaKBwSIkbD2U1iPNr8iVg5VX4AvjTqaGVP4YRfzAfkjRLQAWKpczcafgrcE3Vz0r
	 miEkf4TqwsB2bvBtos40RUQ1okWSOJCZ8WuTxGE9o6PAVy0zvtVnfSHn6xbOHTcLC7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OIv5GNQ6;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB08606A330
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 14:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EB08606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OIv5GNQ6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256978;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZfytlPydjaH098Pt+Ix7UOG2nRnqAqR2gmn5uAYEz0g=;
	b=OIv5GNQ6gmEa30zx3W1DTS0nc/T3Q72/6T45XZfRB85C0ZHs7IiUhY5+dI4mFBZwpH89qr
	u2W2Gx6yMu6ksuIeN7i1rh+3RyfQuTH4BO39Q9WCUJeNKj33Bq3tWPirytjuYGY53Zyiij
	lFf/wZf7ecB9M/odnOm5jz1fUnwy0Jo=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-133-H60a_XN9MCuiWD2NQB3Nrg-1; Mon, 14 Dec 2026 14:02:56 +0000
X-MC-Unique: H60a_XN9MCuiWD2NQB3Nrg-1
X-Mimecast-MFC-AGG-ID: H60a_XN9MCuiWD2NQB3Nrg_1797256975
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc3915415dso13420325e9.2
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 06:02:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256975; x=1797861775;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZfytlPydjaH098Pt+Ix7UOG2nRnqAqR2gmn5uAYEz0g=;
        b=hFcPe/Oh6CWZ7S2fi8zCQGExo0E4qVD8Fd9B5OPxVEsdkwIv0qq3rfQXa9K/SZhIXh
         uhjagQt+VvxPKxMGFNNbCy8pJ7mWn5n/QP0PdQyeVEE3Vf4SwoSFfPy5aLqCI4+GhaSo
         hujrQsIl5GIWGnHhOEoy6+S08Z/lNM0L+rvBZBIleZQNo0LQ3Dbg+2H8QZH2U5i1nFUX
         8CegDhuLV4JkQ6VohczBSB7p8lUf2rlMwwgYQPcspR0lD5MVpy4qMM7lpCL+uRj2kLhS
         N2QrSZXvfTN6QWRH4DQS7G9PvCH5bz0kguUaUoFaBCu5Bijgdzk5kIuXgLjyMBUf7H6Y
         7WgA==
X-Forwarded-Encrypted: i=1; AL+hErEAaY+xK2Q3bhMJAgRiBt+2elV2CKWBZ4rt6CkVduxKH3+FoY+ljhltrOYMjxYe41jJ9m6m44SgY2/8meP1cg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/yb1N4DYFPatQsXqW29kZqhRBw7YTxRVwS6KXl71ifNh/ig95Y
	4ysKVuNLdoeDDbq4/XNfkNjjb8YMYdnK7EYWh8bBLLNAgbQBo8vQcZVVG74l9gCKhGzoA/yjqqU
	XxePMUAs63GvBLLwjBMrie1BzbqxtozlLonI9GXXQy53SVqiEKx791Fm2guoocwOM7MZd
X-Gm-Gg: AZFdTZdJlictRNCYfK7oEseUUAgAF+27OeIyq0CUuGNYxWCSLRDE+bEELMHMaj6z/6D
	XyyFnAl2rYPCnV43wzHyY5LAIpXr07pN19q8UIG+VLwD4Dm1CVatg/U2o+31lH66k0OILGweZ/h
	e5ga23ZPp2VTUk3k3YqarJHY2OlWDbtmVZTDlWF4BCb+/h3dRJ/9jr4QFpI0YKDXazLLEV/F3P4
	sfH2ajyBJ3HTs4Pr/Rr1SxCTR1x40+4xQ7bVWzOMdqBtqlSeum7QqFGZ+s43xffr4XuDRKsctU1
	LU6SnX8FluaxJK8pVZ4riQwGFC3m8biYLMNJbwwskhLYE/6CtjGTtmBfxrdvcN0tjCg+DxNhA2A
	uJGci1XdKwzEP+DCCZcWmJTTRNCdVDCFSsHewzbQfwA==
X-Received: by 2002:a05:600c:4e08:b0:4bc:2d18:a4a with SMTP id 5b1f17b1804b1-4bc368921aamr111596525e9.18.1797256974594;
        Mon, 14 Dec 2026 06:02:54 -0800 (PST)
X-Received: by 2002:a05:600c:4e08:b0:4bc:2d18:a4a with SMTP id 5b1f17b1804b1-4bc368921aamr111595805e9.18.1797256974134;
        Mon, 14 Dec 2026 06:02:54 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm843845e9.15.2026.12.14.06.02.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:02:53 -0800 (PST)
Date: Mon, 14 Dec 2026 09:02:48 -0500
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
	Dan Williams <dan.j.williams@intel.com>,
	Dave Hansen <dave.hansen@intel.com>,
	David Hildenbrand <david@redhat.com>,
	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
	Luiz Capitulino <lcapitulino@redhat.com>,
	Michal Hocko <mhocko@kernel.org>,
	Nitesh Narayan Lal <nitesh@redhat.com>,
	Oscar Salvador <osalvador@suse.de>,
	Pankaj Gupta <pagupta@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@suse.cz>,
	Wei Wang <wei.w.wang@intel.com>,
	Yang Zhang <yang.zhang.wz@gmail.com>, wei qi <weiqi4@huawei.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>,
	Alexander Duyck <alexander.h.duyck@linux.intel.com>,
	Mel Gorman <mgorman@techsingularity.net>, linux-pm@vger.kernel.org
Subject: [PATCH v12 03/11] hibernation: clear PG_reported before saving image
Message-ID: <6bc7abf52926173ef5a085c2cac09fc99fe0cd4c.1797256779.git.mst@redhat.com>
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
X-Mimecast-MFC-PROC-ID: 015Ni1NwuOdpGDR2LDDWW81WflwQoPuLqSwxfLTkYuQ_1797256975
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Free buddy pages are excluded from the hibernation image, but the struct
page entries containing their PG_reported flags are saved.  If
PG_reported is set, then after resume, page reporting will never report
these pages. But this is wrong: the restore kernel may have written to
these free pages while loading the image. So if we don't re-report,
the host will not know these are free.

Clear the flag on save.

Fixes: 36e66c554b5c ("mm: introduce Reported pages")
Cc: Andrea Arcangeli <aarcange@redhat.com>
Cc: Dan Williams <dan.j.williams@intel.com>
Cc: Dave Hansen <dave.hansen@intel.com>
Cc: David Hildenbrand <david@redhat.com>
Cc: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
Cc: Luiz Capitulino <lcapitulino@redhat.com>
Cc: Matthew Wilcox <willy@infradead.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Nitesh Narayan Lal <nitesh@redhat.com>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Pankaj Gupta <pagupta@redhat.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>
Cc: Rik van Riel <riel@surriel.com>
Cc: Vlastimil Babka <vbabka@suse.cz>
Cc: Wei Wang <wei.w.wang@intel.com>
Cc: Yang Zhang <yang.zhang.wz@gmail.com>
Cc: wei qi <weiqi4@huawei.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <e3cf069554b2e274599c8f89016e81ad4228b7af.1797253228.git.mst@redhat.com>
---
 kernel/power/snapshot.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index d5dba0e50b2eb..2b32d882da5c4 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -1274,6 +1274,11 @@ static void mark_free_pages(struct zone *zone)
 		list_for_each_entry(page, free_list, buddy_list) {
 			unsigned long i;
 
+			/*
+			 * Free page contents are not preserved across hibernation.
+			 */
+			ClearPageReported(page);
+
 			pfn = page_to_pfn(page);
 			for (i = 0; i < (1UL << order); i++) {
 				if (!--page_count) {
-- 
MST


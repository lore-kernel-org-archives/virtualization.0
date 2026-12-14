Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257000;
	b=2+AoeNjdQUeRfJAwR+hFqP9grKQlxBluemVJTUqpAQmuGTkF601rNOCjNzdExPp3Ol8W
	 CN3gbBqxVJvm7dIYrRcBdNylioLOYXa7psxyxgbZHQCt/Oa8Yw1ubHXD2nFH8FQ/xn5iH
	 Z+wtpavBG4Tt+FM72q7jeG0uHSOjggEhPXopq7Xfl/XLreDyEDvXIi6NOa8s6drjKS6Ao
	 i/KE3mExQMz80KEyLEcjOLchpc/5c/Ph2dNww5pJC9lLjBIt1RNaVUDIunb30rhuZjLGF
	 Mh3evS6DCoXIQ1nSiJrOyi4vShmieDeEg7iYqFXPXbAqgPBLe2A31VvdVnrHQk+Bgow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257000;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mailer:X-Mutt-Fcc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=+mpRC5If/qCECMrfHfwuRO2q+VU7df5sXEfdx5u+S1I=;
	b=HSPLmmqrM1y1bMhNKbviNbeHwMbbV7UYJC+qO0T2+wFiesZ1f83vc4QkDR95hmsSWNRn
	 wd2jp8YSuzCJAR4H6jj/6Aj5Fp/JnEsLTh8WwZeCNT1MmH7jj1vAyH3UoB+AF1oOa8glR
	 2bDCgAWvd3UPjfOk2GR+Qf6oKySh0f/L7B+BAGGiFVMEtHIW/B+jTP4Y19juiJqt1BIaT
	 0mQ2iU7czqJ/bHG6dAyvcG2/CK9i72zPQMA7WVSAEQ8piXuirScggho0awRpCUqqeIxNu
	 OOlfBaI3k796fHNgVIpcdp3sg/N9bEYmqwJyKkmHhkvOLwBovtTwY/0P/GR9OgavXmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X+5KdPlQ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C311606A31D
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 14:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C311606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X+5KdPlQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256999;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+mpRC5If/qCECMrfHfwuRO2q+VU7df5sXEfdx5u+S1I=;
	b=X+5KdPlQeWVOcalnYqfX4pFuW+WP48DnlbIh8+nNRhRXwMW5SIT4lm4peqG8zroyE7E75k
	hs8a4STpPPqZqaggdft4gmcPHcpXUDG6a4w5Xb3gCCGKmfWwXVXyxAMQlHHf2QdK5ppkSJ
	7iTCkvGEbyOtnVCVhDzcl2xA2revTok=
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-134-Hw0fxAUCMqGQozIdpYg1Pw-1; Mon, 14 Dec 2026 14:03:15 +0000
X-MC-Unique: Hw0fxAUCMqGQozIdpYg1Pw-1
X-Mimecast-MFC-AGG-ID: Hw0fxAUCMqGQozIdpYg1Pw_1797256994
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5c3a0b8a7a3so341524e87.2
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 06:03:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256994; x=1797861794;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+mpRC5If/qCECMrfHfwuRO2q+VU7df5sXEfdx5u+S1I=;
        b=E79myc8g/uUxFDJUKbTEd9pmIMjgzdqtgC5+6tz017EhR6Kd88CEot4QOE8pna9jBr
         2RAqijrWd+UFGNpuzjKTs0RPZnISaCchNnc+VTktsPyzKltk3yRnOI7r5kX7N/H4NhLK
         jc9UvDdzaZJ7BWcKVW/rSm8RnEo0uFN42lXclaZX4bF+uTrI6tu1QsFZDhHx2sppHc2p
         zCg0tCbjlUJLIm1URrVsoMR8qLlqtTVpGW+ne6M1lRFRLtqYsMv3CmA0QM8ZGWdey+uy
         HuOJPxD7GHnPqEtuHGh7/VxX9G70JoaNbzCowiPK831YcGd0A8x7izD36L96/Gz24V69
         HHpw==
X-Forwarded-Encrypted: i=1; AL+hErF4TDiEnymENkqc0b1MhenGm6HUPmEVkKsF9l6da83NRlL6iDPz07nbVLvRPYXTw3fZ2/S9eDe8Q/NVMJ62RQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHNy+1tQFVrNd51hLMsUgD5IgebmMfigf+VOzg9tyG9bE/swJJE
	Qsh/1Hdrzzsu5bH/A8ohur8u2XJkjLAtAmzFgLiKP5gRNGMZTSR05rAkQSqjAdUjQGKHoDdqwPN
	Cq4N0eixiKYDUh0GdPWDf8AVZc3ktKdHk+QEg11+M1IjAt+umE07kTEFlxHDiQ8xtjh56
X-Gm-Gg: AZFdTZck+dJ95uJT6Qawv+JFGgw/eDk0q1eh+0KWfX5ij9GP863t8pjCol4gmcjSHSp
	XWLrGIKHyEqbVfWfkzbw94TIIAcDD2xs/Y1ncI/nC0QkbwhbxZdka97UJIpmc1fWvKRzzynd+Nc
	ivlpJSbjRLm48Z/niXCaP1AjAMLvCfHWGzm0kgNiGleswv9e/Lv86DMUECEFpUg90lUaRlCXwVH
	xm/Eryfe20X4RNM+uyoB45+bWwjyc3g9NYoyWEwG0Zc22ORD5UWsgciCnVz0Duy3el4Atocta8C
	dl21N3efeMapbwk8wwZYbHHoZggZw2lB9xohH2K4tV9bJ+sEeJJ/B8Euk3kpZ7FfFu2+P9M20ZB
	auJqtLlfRKTwmHwTaI2dutGrfICZeBtqkX9HxquCu1g==
X-Received: by 2002:a05:6512:2381:b0:5bf:a12b:9ba8 with SMTP id 2adb3069b0e04-5c515f7a6femr1536176e87.65.1797256993304;
        Mon, 14 Dec 2026 06:03:13 -0800 (PST)
X-Received: by 2002:a05:6512:2381:b0:5bf:a12b:9ba8 with SMTP id 2adb3069b0e04-5c515f7a6femr1536111e87.65.1797256992654;
        Mon, 14 Dec 2026 06:03:12 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10739672f8f.51.2026.12.14.06.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:03:10 -0800 (PST)
Date: Mon, 14 Dec 2026 09:03:07 -0500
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
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Barry Song <baohua@kernel.org>,
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>
Subject: [PATCH v12 07/11] mm: skip zeroing in vma_alloc_anon_folio_pmd for
 pre-zeroed pages
Message-ID: <585f6e40fa3b9478f8c768da9bc11ce2242bdf84.1797256779.git.mst@redhat.com>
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
X-Mimecast-MFC-PROC-ID: nG8We6Jk85qUpqEuCN8sP2Aqpyl-MRaX3vLjbZvmvrk_1797256994
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Initialize newly allocated anonymous PMD folios through folio_init_user(),
to skip initialization of PG_zeroed pages.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Assisted-by: LLM
---
 mm/huge_memory.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index bd44d58e86845..076494e174c28 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -1375,17 +1375,10 @@ static struct folio *vma_alloc_anon_folio_pmd(struct vm_area_struct *vma,
 
 	folio_throttle_swaprate(folio, gfp);
 
-       /*
-	* When a folio is not zeroed during allocation (__GFP_ZERO not used)
-	* or user folios require special handling, folio_zero_user() is used to
-	* make sure that the page corresponding to the faulting address will be
-	* hot in the cache after zeroing.
-	*/
-	if (user_alloc_needs_zeroing())
-		folio_zero_user(folio, addr);
+	folio_init_user(folio, addr);
 	/*
 	 * The memory barrier inside __folio_mark_uptodate makes sure that
-	 * folio_zero_user writes become visible before the set_pmd_at()
+	 * folio initialization becomes visible before the set_pmd_at()
 	 * write.
 	 */
 	__folio_mark_uptodate(folio);
-- 
MST


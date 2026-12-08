Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720649;
	b=r723wTWZ5HY+Qd3+op9qUUv5wu4e94b5/9OnHvTNcR5pxoTFtoutc/W7+fmKU0JannNi
	 xXd1NtLDIGaipfhkdiF98EtLXTj4TQ2ZuyJPCVAXk1oBi9Jp4vPt6Q8J51ndWMhK8Y3K1
	 c1fqiGR1pPd9sHkHqR5S8Ogv5J6QkqSXVSAIk2t6FYP1PAej+dzOY42VUe+1EyLa0Zy4Y
	 iXBLUxbvX5q1R1vvHO9dxgQahxS8ifcEgHEU52gQjQIPhi3PYDIHv23vBCo3OVelT6PzQ
	 ZJusOMTI2uNRVi21ZZnotZxuVjU5jbNZNX9lwNk5Ew9yD4JV76TcdA2XpISLLbnJYJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720649;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Level:
	 X-Spam-Flag;
	bh=xF4G9LGoW/WdjceCzTJDH084L01sYrB8dQlA7XSlsWo=;
	b=xRsURiGXfGt2AFpotuEblCrTRCdt2h9bnaWZJRtq8KOKRVkkvDljh5x+6c0Ol7h0Pfl4
	 38wbXccp++MDbm72pdPOfOMHYEZq4XzJlSD4DVSeitlBq62y6ryrAT1ZJa0nNKTy23L+1
	 YfhOwUOfRfngvRQjIA00Z5NJtn8KlruRSCX9eLXRsFy4P1Rj2UNzjh6CO4Hc/i+lyY+8f
	 g0cMe5VkjPst88GYbDATpWIXsnWM68DX6Yt0XosR/Dq1XJU/Zi9UPgnWxFLTBomDcL2EI
	 mLF/fPX8W+sDIk1eR4sWVylz7kt4ovS0jr65kI83sA1YOP6pv7HzZ2tAS3SGADOg7MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Yo9RUh7m;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Yo9RUh7m;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9840C606A32D
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 09:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9840C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Yo9RUh7m;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Yo9RUh7m
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id C312C1FDD3;
	Tue,  8 Dec 2026 09:04:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796720646; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=xF4G9LGoW/WdjceCzTJDH084L01sYrB8dQlA7XSlsWo=;
	b=Yo9RUh7mG6ldGQImf8aRuhEC4bd6VcDBqJ/DENvozEKrWFSz31gE2HP9BAEFhUYNgrliib
	VWkitGHX7Bs1ds2RXleV0nW0cFJFAej8D9eL56uO6aVHgOAxqe6dSRMKJ5+2d5pS4CMdps
	P+Qghhb+RQS6W0EXL6tY10Vt7oGkz3Y=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796720646; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=xF4G9LGoW/WdjceCzTJDH084L01sYrB8dQlA7XSlsWo=;
	b=Yo9RUh7mG6ldGQImf8aRuhEC4bd6VcDBqJ/DENvozEKrWFSz31gE2HP9BAEFhUYNgrliib
	VWkitGHX7Bs1ds2RXleV0nW0cFJFAej8D9eL56uO6aVHgOAxqe6dSRMKJ5+2d5pS4CMdps
	P+Qghhb+RQS6W0EXL6tY10Vt7oGkz3Y=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 08CC51339F;
	Tue,  8 Dec 2026 09:04:06 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id /O29NQXIF2unSQAAD6G6ig
	(envelope-from <jgross@suse.com>); Tue, 08 Dec 2026 09:04:06 +0000
From: Juergen Gross <jgross@suse.com>
To: linux-kernel@vger.kernel.org,
	x86@kernel.org,
	virtualization@lists.linux.dev,
	linux-mm@kvack.org
Cc: m.v.b@runbox.com,
	Juergen Gross <jgross@suse.com>,
	Ajay Kaher <ajay.kaher@broadcom.com>,
	Alexey Makhalov <alexey.makhalov@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>,
	xen-devel@lists.xenproject.org,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>
Subject: [PATCH 0/2] mm: Fix lazy MMU pause count wrap-around
Date: Tue,  8 Dec 2026 10:03:40 +0100
Message-ID: <20261208090342.2546852-1-jgross@suse.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_CC(0.00)[runbox.com,suse.com,broadcom.com,kernel.org,redhat.com,alien8.de,linux.intel.com,zytor.com,oracle.com,lists.xenproject.org,infradead.org];
	RCPT_COUNT_TWELVE(0.00)[21];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	TO_DN_SOME(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[runbox.com]
X-Spam-Score: -11.80
X-Spam-Level: 
X-Spam-Flag: NO

The rework of Xen lazy MMU mode introduced a regression regarding the
creation of new tasks.

This series is a different approach as the original suggested fix by
M. Vefa Bicakci [1].

[1]: https://lore.kernel.org/lkml/20261102-xen-lazy-mmu-v1-1-d99a3050b76d@runbox.com/

Juergen Gross (2):
  x86/mm: Introduce arch_lazy_mmu_mode_init_tsk()
  mm: Don't over-/underflow lazy mmu mode counters

 arch/x86/include/asm/paravirt.h | 10 ++++++++++
 arch/x86/include/asm/pgtable.h  |  1 +
 arch/x86/kernel/paravirt.c      |  2 ++
 arch/x86/kernel/process.c       |  2 ++
 arch/x86/xen/mmu_pv.c           | 10 ++++++++++
 include/linux/pgtable.h         | 17 +++++++++--------
 6 files changed, 34 insertions(+), 8 deletions(-)

-- 
2.56.0


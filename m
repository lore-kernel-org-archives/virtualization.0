Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720656;
	b=z3aiNrj11fNa+93bjVrlP6vytS8d6dcK3ix0ygZj+s50iW6pQiv4bRyZaHR2KC8laSA+
	 N27ZLQCRtE3h6vbYZ3escURXoLOliJIKxtaa/SkOxSaHjoZ7nn0Tgj1s2hn2P5jumhPOS
	 wx65A0puTt0XG/3XDM55SlKyOXGltQoqCeA2KleMooYY26HjcrtK+u/Wk0VNFLtfQjyAz
	 NT9qUlrMLvhzvbrx1JHO5Gd9Ri6WRYTscBGeilqFPpek8bXmoKlQ84zM90uy+7rFGpxw+
	 nj40Zszny4GeF0TNSWInMmO7UVRdex93l0Z/uODQSYGdldgZcuFZWLcRv8NDsT8EeOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720656;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=3KyknR6h3BX4XNFJbTsSRqq1qihey0Xh9Vfn/xdkEU4=;
	b=tW3DVBwvxYltX1xpbNb6JWdBB9C0XR42kKS+rlhDmEzLmw5Xudy+f8qkEt8HWTF4nYeG
	 /gI+iXmUiOR6naqC9A7jjKL0/wmL9jEf0fEPQssr0kp305390BJMMwn4HYZRxag8SWaUi
	 mlRD2BY9tCUZrzSX65rKwY0MusUkjPG/FUb/2v6QUxKalzZhgUKECzZtalu+RtF6jtLag
	 5xPhZaN2oRez34GxsoN528sl84hp6tpZaAdFDLkfsPPbOK4Hx5brbHrogpRBw2dYSGv0n
	 SozURc/qOVspFVK0VBJW4oQKHM9kakmSYhgtHo5+WEafZqqxb8DYiE7GvOPyOeZDwrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=qITAq+sD;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=hWjqh1X4;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E59606A31D
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 09:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96E59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=qITAq+sD;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=hWjqh1X4
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id AF54B33A61;
	Tue,  8 Dec 2026 09:04:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796720653; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3KyknR6h3BX4XNFJbTsSRqq1qihey0Xh9Vfn/xdkEU4=;
	b=qITAq+sDIrGE7rzahD04e+NbbREm6vSib42cgQTAjwPiGJA3cEAaFeAvwua0mSBsmffQe1
	+XgU9r/mBo6yG2b/b7F6laAy97AVZVMTk46LpvgFDHyPc19VNLhBl3o6ZprLrsduNNmXfK
	l9i9UJ+XGytF5wCrMtRNqPL+gCQC1es=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796720652; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3KyknR6h3BX4XNFJbTsSRqq1qihey0Xh9Vfn/xdkEU4=;
	b=hWjqh1X4/twQwOUKR5JuC6RD+I2aww5alyuvh4QnuzN791QKaIFq/gpITa4/QqJkB6V4ae
	hwiXY3z6PEEfUKKi1EdIaLJSF/NvBQl86YO2SYWTBsuV0lnlLbqvRtOrSaru4zQbso4QBb
	xx/9MMNBBOjf96xEJHzfT93W6ssbohQ=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 283711339F;
	Tue,  8 Dec 2026 09:04:12 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id BoL9AAzIF2uwSQAAD6G6ig
	(envelope-from <jgross@suse.com>); Tue, 08 Dec 2026 09:04:12 +0000
From: Juergen Gross <jgross@suse.com>
To: linux-kernel@vger.kernel.org,
	x86@kernel.org,
	virtualization@lists.linux.dev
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
	xen-devel@lists.xenproject.org
Subject: [PATCH 1/2] x86/mm: Introduce arch_lazy_mmu_mode_init_tsk()
Date: Tue,  8 Dec 2026 10:03:41 +0100
Message-ID: <20261208090342.2546852-2-jgross@suse.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208090342.2546852-1-jgross@suse.com>
References: <20261208090342.2546852-1-jgross@suse.com>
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
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-15.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	REPLY(-4.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[15];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,runbox.com:email,suse.com:email];
	FREEMAIL_CC(0.00)[runbox.com,suse.com,broadcom.com,kernel.org,redhat.com,alien8.de,linux.intel.com,zytor.com,oracle.com,lists.xenproject.org];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_HAS_DN(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	R_RATELIMIT(0.00)[to_ip_from(RLfdszjqhz8kzzb9uwpzdm8png)];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	FREEMAIL_ENVRCPT(0.00)[runbox.com]
X-Spam-Score: -15.80

New struct task_struct instances with the exception of the first one
are always initialized by dup_task_struct() using the task_struct of
the new process' parent, which is copied by arch_dup_task_struct().

When running as a Xen PV guest this creates a problem: the copied data
includes the lazy MMU mode data at the time of the copy_process()
call using the current process as the source. The new process,
however, is left in a state where it will be activated via a context
switch. The lazy MMU data in a Xen PV guest is differing between those
two states, as lazy MMU mode is always paused during a context switch.
With the mere copying of the data the new process won't have the lazy
MMU mode paused indicator set.

This will result in an underflow of the lazy MMU mode pause counter
as soon as the new process is being activated, leading to lazy MMU
mode basically never being active.

Introduce a new function arch_lazy_mmu_mode_init_tsk() being called
by arch_dup_task_struct() in order to set the lazy MMU mode paused
indicator in the new struct task_struct when running as a Xen PV guest.

The mode specific handling (Xen PV or not) is being selected by a
static_call(), defaulting to a nop function.

Reported-by: M. Vefa Bicakci <m.v.b@runbox.com>
Fixes: bec6f41a6fe5 ("x86/xen: Get rid of last XEN_LAZY_MMU uses")
Signed-off-by: Juergen Gross <jgross@suse.com>
---
 arch/x86/include/asm/paravirt.h | 10 ++++++++++
 arch/x86/include/asm/pgtable.h  |  1 +
 arch/x86/kernel/paravirt.c      |  2 ++
 arch/x86/kernel/process.c       |  2 ++
 arch/x86/xen/mmu_pv.c           | 10 ++++++++++
 5 files changed, 25 insertions(+)

diff --git a/arch/x86/include/asm/paravirt.h b/arch/x86/include/asm/paravirt.h
index 0591aa38fd85..88d4af7a01e8 100644
--- a/arch/x86/include/asm/paravirt.h
+++ b/arch/x86/include/asm/paravirt.h
@@ -481,6 +481,16 @@ static inline void arch_end_context_switch(struct task_struct *next)
 	PVOP_VCALL1(pv_ops, cpu.end_context_switch, next);
 }
 
+/* Dummy function for static_call() type. */
+void lazy_mmu_mode_init_tsk_func(struct task_struct *tsk);
+
+DECLARE_STATIC_CALL(lazy_mmu_mode_init_tsk, lazy_mmu_mode_init_tsk_func);
+
+static inline void arch_lazy_mmu_mode_init_tsk(struct task_struct *tsk)
+{
+	static_call(lazy_mmu_mode_init_tsk)(tsk);
+}
+
 static inline void arch_enter_lazy_mmu_mode(void)
 {
 }
diff --git a/arch/x86/include/asm/pgtable.h b/arch/x86/include/asm/pgtable.h
index 000fc6c1ca37..256d8c97456a 100644
--- a/arch/x86/include/asm/pgtable.h
+++ b/arch/x86/include/asm/pgtable.h
@@ -114,6 +114,7 @@ do {					\
 #define __pte(x)	native_make_pte(x)
 
 #define arch_end_context_switch(prev)	do {} while(0)
+#define arch_lazy_mmu_mode_init_tsk(tsk)	do {} while(0)
 static inline void arch_flush_lazy_mmu_mode(void) {}
 #endif	/* CONFIG_PARAVIRT_XXL */
 
diff --git a/arch/x86/kernel/paravirt.c b/arch/x86/kernel/paravirt.c
index 00b59d774389..1d02eda9ff39 100644
--- a/arch/x86/kernel/paravirt.c
+++ b/arch/x86/kernel/paravirt.c
@@ -56,6 +56,8 @@ DEFINE_ASM_FUNC(pv_native_save_fl, "pushf; pop %rax", .noinstr.text);
 DEFINE_ASM_FUNC(pv_native_irq_disable, "cli", .noinstr.text);
 DEFINE_ASM_FUNC(pv_native_irq_enable, "sti", .noinstr.text);
 DEFINE_ASM_FUNC(pv_native_read_cr2, "mov %cr2, %rax", .noinstr.text);
+
+DEFINE_STATIC_CALL_NULL(lazy_mmu_mode_init_tsk, lazy_mmu_mode_init_tsk_func);
 #endif
 
 static noinstr void pv_native_safe_halt(void)
diff --git a/arch/x86/kernel/process.c b/arch/x86/kernel/process.c
index 346c438ac880..fe00a8949f25 100644
--- a/arch/x86/kernel/process.c
+++ b/arch/x86/kernel/process.c
@@ -111,6 +111,8 @@ int arch_dup_task_struct(struct task_struct *dst, struct task_struct *src)
 	dst->thread.vm86 = NULL;
 #endif
 
+	arch_lazy_mmu_mode_init_tsk(dst);
+
 	return 0;
 }
 
diff --git a/arch/x86/xen/mmu_pv.c b/arch/x86/xen/mmu_pv.c
index 377c3c0d9f20..5477fb57f58b 100644
--- a/arch/x86/xen/mmu_pv.c
+++ b/arch/x86/xen/mmu_pv.c
@@ -2158,6 +2158,14 @@ static void xen_flush_lazy_mmu(void)
 	preempt_enable();
 }
 
+/* A new task is always created with lazy_mmu_state paused. */
+static void xen_lazy_mmu_mode_init_tsk(struct task_struct *tsk)
+{
+	struct lazy_mmu_state *state = &tsk->lazy_mmu_state;
+
+	state->pause_count = 1;
+}
+
 static void __init xen_post_allocator_init(void)
 {
 	pv_ops.mmu.set_pte = xen_set_pte;
@@ -2176,6 +2184,8 @@ static void __init xen_post_allocator_init(void)
 	pv_ops.mmu.make_pte = PV_CALLEE_SAVE(xen_make_pte);
 
 	pv_ops.mmu.write_cr3 = &xen_write_cr3;
+
+	static_call_update(lazy_mmu_mode_init_tsk, xen_lazy_mmu_mode_init_tsk);
 }
 
 void __init xen_init_mmu_ops(void)
-- 
2.56.0


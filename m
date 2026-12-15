Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323204;
	b=s5ec3Jz2AUUIxwh7xVEzeR612O7E1iRGiIYUycOBjuW1gVM4sz47oXt6v/7AQOpTUbCe
	 XPj7868sxpItUgRcSfLzsSqMFHyxc63M0PpCXszgkwb/O+XV411gcKUloU+dMIY6Pzr/K
	 sl0/eNLkFD1lRGm2MS/dgHNTZN4buq4NEVUgwGwjCiuQ3whr7MB2c2tT/E8CDFBLpswMq
	 492LJmT3eplYmagE9xD5gLFkdf4ZLc9wtBVdEnn+X8aFBoX+ZRfHU5C2PawTIqW93RbBC
	 +KKrTnCq08HCski29luAv3yeUm5Q6uodu43ZXRbAn6Yi70IGqWVR9fqsPGld5/jTxNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323204;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=LpuMkzBxCMlkpyC86aBIXfLpn4lb1y01xfEk/LvMfMM=;
	b=R+6bxybDgwn/65GkM6eJ9PaTaRjAuFKNcqhh9IqMDuWsxcH0BkxNYqACikXVVwMfUEN9
	 jBxK+P1RpOB0sz+ZCUkSk2q9gE+Cclv9QfBXz1E0G3cbZx3GIMfH89IQHCtoo3l1lIwj4
	 MH/FRe7jrxVjzb/Rq3V1VhkFTM9j3Is40Cdx9ordZ4thFQrXD8sgRu7LbCWHip+E2AVyG
	 Juw0u1LfW1p3+Xic5NsCHoSqHLkH6PZ99VXNtd6zgRjeMWqtsTaaYIPbSn+g/H4tseAap
	 xUcYYCd+kR4Ct/h919MRnlb8CsUO53hxNAQ5Eh+2lXAdJ6gQx5xzw2j5S/hdtdo6hZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iWgJX0Bo;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2257606A31D;
	Tue, 15 Dec 2026 08:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2257606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iWgJX0Bo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Lp
	uMkzBxCMlkpyC86aBIXfLpn4lb1y01xfEk/LvMfMM=; b=iWgJX0BoEv5s4nzn4l
	6pxrOoHk0yF/Lgb186fRUawU1rkN2NRYKX89h0vVxBcFaoldLq5N7bTGW3Ewdu6w
	jb8XhMyN3t2ubUukubxTuMYdFY1LeP5wRSunNoIoxXVXxvZXEddL7ZwZJAvdvAdy
	XosXIKxUC50drsyEQR+HS7CBQ=
Received: from zengchi (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wDnT46v+SBrtJNTOg--.56069S2;
	Tue, 15 Dec 2026 16:26:23 +0800 (CST)
From: Zeng Chi <zeng_chi911@163.com>
To: jgross@suse.com,
	ajay.kaher@broadcom.com,
	alexey.makhalov@broadcom.com,
	chenhuacai@kernel.org,
	kernel@xen0n.name,
	maobibo@loongson.cn
Cc: virtualization@lists.linux.dev,
	x86@kernel.org,
	loongarch@lists.linux.dev,
	zengchi@kylinos.cn
Subject: [PATCH] LoongArch: KVM: Fix off-by-one in pv_enable_steal_time()
Date: Tue, 15 Dec 2026 16:26:15 +0800
Message-Id: <20261215082615.3477299-1-zeng_chi911@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wDnT46v+SBrtJNTOg--.56069S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFW5Wr1kuFy8CFyUGFy8Xwb_yoW8Xr1kpa
	yqkF4rtrW8G3W7Ja9Fgrs5urW3J39rua12qF9rCFWYkrs7XF1jgFy8CFWrXF1Yvrn5Cw4F
	9Fna93srt3Wqqa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UDxhJUUUUU=
X-CM-SenderInfo: 52hqws5fklmiqr6rljoofrz/xtbC6A+MSGsg+a9QVwAA35

From: Zeng Chi <zengchi@kylinos.cn>

pv_enable_steal_time() checks that struct kvm_steal_time is in one page
by comparing PFN_DOWN(addr) with PFN_DOWN(addr + sizeof(*st)). However
addr + sizeof(*st) is the first byte after the structure, so the check
fails when the structure is located at the end of a page. In that case
"Illegal PV steal time addr" is printed and steal time is not enabled.

The structure is 64 bytes and aligned to 64 bytes, it never crosses a
page boundary, so this is the only case where the check can fail.

Use addr + sizeof(*st) - 1 to get the last byte of the structure.

Fixes: 03779999ac30 ("LoongArch: KVM: Add PV steal time support in guest side")
Signed-off-by: Zeng Chi <zengchi@kylinos.cn>
---
 arch/loongarch/kernel/paravirt.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/loongarch/kernel/paravirt.c b/arch/loongarch/kernel/paravirt.c
index e8965a3f8082..91a8ecfd8ba9 100644
--- a/arch/loongarch/kernel/paravirt.c
+++ b/arch/loongarch/kernel/paravirt.c
@@ -221,7 +221,7 @@ static int pv_enable_steal_time(void)
 	addr = per_cpu_ptr_to_phys(st);
 
 	/* The whole structure kvm_steal_time should be in one page */
-	if (PFN_DOWN(addr) != PFN_DOWN(addr + sizeof(*st))) {
+	if (PFN_DOWN(addr) != PFN_DOWN(addr + sizeof(*st) - 1)) {
 		pr_warn("Illegal PV steal time addr %lx\n", addr);
 		return -EFAULT;
 	}
-- 
2.25.1


No virus found
		Checked by Hillstone Network AntiVirus


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181107;
	b=JYOwBszBS/bOG4cLsKlwgz6Hf2NfK1yj5L1YUu3BiwWDxEFFLvs5Xqf2omNDTs36Jgy0
	 xpJ/8aX2J9CK9HRaIugx7fim7JAmSs2VzlnVXRsOaJfTziihyGGfcByfPW4rKK7Z2VL0F
	 WGWcUgE+f5QcCENU6r8aLba5UReLqFJtmrE5PhJ3Q+RjKdYi/MyI2x1is5vfrvdF8Hz3c
	 7YV6lv/JnD0c64eMsLbdu+XAE6VlhG0jVTem2e17UnIPtJhwgdi1lo3yajompTkYlW+Gn
	 qlLb4/QISkBoiQsA7iIuq/IfPZsE+NkAmRpt2vuCOYph9vXjQpiXRKd73ravT6gajmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QYGX4dPvmmpPyMInkbjad8qlXK/aSPyYSY32kI4byhI=;
	b=0xs2rNr8a+Mvs3LG9UhFlvqAAUzvOuXOTqV9LRrmoWfakZJgxrFjeyCv6yKzp2mD+89R
	 zfIfS+/efH2QlPaYvegTMWU2/LSb1fYCkTvM4KEieTECQRLoa6pYYZ9UmzwJm5HIbEzPd
	 yHMbfkSPDm5aB3JjX+s2mFJVrkytjbT7wa4aj6AvqK4jZ2GDkX4eQwbBtlnVZN4Qdr9o+
	 tMXXfO5JwQZLwXb7sZ1FMiFNvxSbGDhHKwj5oi8EPSITyigSsmnGWycwj7VgK9DP8fdVm
	 L9+lgTg8JuhCwheb2vg6IeDvIEsVEX/c9YrJMaAmuucxwmEWYWSeVN/dW5tNkSeWU9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nm9nNv/Z";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB339606A33F
	for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 16:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB339606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nm9nNv/Z
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so30072585e9.1
        for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 08:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797181105; x=1797785905; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QYGX4dPvmmpPyMInkbjad8qlXK/aSPyYSY32kI4byhI=;
        b=nm9nNv/Z9W2Sb+9WkbzNxvZGZBb2bEgFCUI1v2REI3Y+5QcUEQsfBWDH1IfTcaA8gy
         ZI1jhFvMNoxTtzFMN3fkhUwPT+vM6InVgS3yfo2vqP+0pYfppziF4mx24HHwE0LQOlFb
         aQ7Wo+XLeWxOAgvgVj1zbpuRcwxioZK0Y+jaKTT7A9MtJlEr4J0L/bB2No1PaJgXWTwu
         FVGrvyJdsHdLlkxPV5nuRV/+Olr873BVDhytwASrkXRnFqjXnPjTrBdpPZOKbAxj6v4h
         GahcUcyHWhryM+bvU9cumCU11ecUb+NI3DEipjcFKhQEMCsgIncVJPo9OriVYp4uYVFd
         9MrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797181105; x=1797785905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QYGX4dPvmmpPyMInkbjad8qlXK/aSPyYSY32kI4byhI=;
        b=TX2BaZoyHtvzHq5ICqO1Heq/wmr9LAtbwdp4+yHukz/81KzS7n9YBgvKjDY7SOT8Iy
         NKm6RJ37nDh08PVIoyZB+Qm+a6t6zGtBKz/7jBM6BnvJaMrBbHOWOT+qW34bxucbF3Ne
         51rToJJRvAJkL69CjE5TCJCbUO2pZiXH6NbXkUemWH51gs/PGKUhBBwcw5fqWggOvSsi
         hiGOt/7kA+LSRrPdxEA1TyB+UOkEogV/F/Wz7P50VpALKddm1sFgExN5EzgjRR2xMxAE
         paTqVv47XINLelWljX2tXXE+ZSbYD5mWS0nvbjvv1pwf7rDV4qytc6fXXH8LRI4fhTpz
         Jrcg==
X-Forwarded-Encrypted: i=1; AL+hErHTvwRtw1Ez5MOsde2/+6ZkwhapshjAHIoBfEuogS4pKEjdHdPbuFApywpL4YT+LeoWy/r99Uhz+HetiDrRRA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/ePSFaJFbkyq0sHU8vwytKidSFAv7IO2Z+v2YugYTB/CJ0wIxC
	JdPQxbvTLFDhjXNoyqzk9uFaQLLwBkquEWB4nYiK6mn+JyhB4zX3fb1g
X-Gm-Gg: AZFdTZdBFAZC9zJtb5QSIuaiEocGOnzsf8r8At4UOo5TeQIdQ3cvwZOKF7Z/np0nAQQ
	aWqZbqYnk/DtbeRoy9/Ok/p7i3Bjb/X2MAaw1WmEbNVOIMYWjrpfsdEWNs11eRwxFQJCKiyKKmu
	vOZU/uqM6LdHdyjnQOVDmpbCVPQpQkj56kCBZpAmAYpK5CGns36SLgQ8wRjTeUdDTGsLRNMoKWm
	k34iPX0Ykzma4Kam+ASfOHSjYJTIeOOlWziU+zS7ZJf9m2aKcSvbd6opFljyvNbhMzf/F56CC3y
	pTCmAOn9BagpV/Zny1KXU06L13KngKNP3OnQjYt1ruUpW7QuRh4Ba1WpXbcniHN2XioZQVc6tWi
	lpfWW64rjkFMlGxXk2XuPLuzsiS9qx7JvoX+AqYtM+6o7gNI2eDVKJIGVK1+8esrna1SHOhqjfM
	PaamgVSJ/ivpl+k0gS7ka60fW3vw9IMMSMI42Da+caWjMCdJRnE/c94E4w/Dse5/gxj8276kmBq
	6hIjR0/r800n0lc87GOaevwJU0B5Ez3GkzYYAmfesvgISVrW3+1TpSPz6ENLDzHlsn0R3Cy80Mb
	mH0+iuuxkXOJ04eANtFTfIjw848=
X-Received: by 2002:a05:600c:4e90:b0:4bc:1ec2:10a5 with SMTP id 5b1f17b1804b1-4bc368c536cmr65670895e9.27.1797181105213;
        Sun, 13 Dec 2026 08:58:25 -0800 (PST)
Received: from fedora ([2a0e:424:1894:0:1f95:4ca9:4558:4644])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aebf83sm192797585e9.4.2026.12.13.08.58.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:58:24 -0800 (PST)
From: Alessio Maroni <alessiomaroni0@gmail.com>
To: yury.norov@gmail.com,
	akpm@linux-foundation.org,
	david@kernel.org,
	mst@redhat.com,
	jasowangio@gmail.com,
	eperezma@redhat.com
Cc: linux@rasmusvillemoes.dk,
	xuanzhuo@linux.alibaba.com,
	linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	Alessio Maroni <alessiomaroni0@gmail.com>
Subject: [PATCH v4 2/2] virtio-mem: use bitmap_empty_from() and bitmap_full_from()
Date: Sun, 13 Dec 2026 17:58:18 +0100
Message-ID: <20261213165818.8642-3-alessiomaroni0@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213165818.8642-1-alessiomaroni0@gmail.com>
References: <20261213165818.8642-1-alessiomaroni0@gmail.com>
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

Signed-off-by: Alessio Maroni <alessiomaroni0@gmail.com>
---
 drivers/virtio/virtio_mem.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/drivers/virtio/virtio_mem.c b/drivers/virtio/virtio_mem.c
index b28d2da7d5b6..47754e838bf7 100644
--- a/drivers/virtio/virtio_mem.c
+++ b/drivers/virtio/virtio_mem.c
@@ -547,12 +547,7 @@ static bool virtio_mem_sbm_test_sb_plugged(struct virtio_mem *vm,
 {
 	const int bit = virtio_mem_sbm_sb_state_bit_nr(vm, mb_id, sb_id);
 
-	if (count == 1)
-		return test_bit(bit, vm->sbm.sb_states);
-
-	/* TODO: Helper similar to bitmap_set() */
-	return find_next_zero_bit(vm->sbm.sb_states, bit + count, bit) >=
-	       bit + count;
+	return bitmap_full_from(vm->sbm.sb_states, bit, bit + count);
 }
 
 /*
@@ -564,9 +559,7 @@ static bool virtio_mem_sbm_test_sb_unplugged(struct virtio_mem *vm,
 {
 	const int bit = virtio_mem_sbm_sb_state_bit_nr(vm, mb_id, sb_id);
 
-	/* TODO: Helper similar to bitmap_set() */
-	return find_next_bit(vm->sbm.sb_states, bit + count, bit) >=
-	       bit + count;
+	return bitmap_empty_from(vm->sbm.sb_states, bit, bit + count);
 }
 
 /*
-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565149;
	b=huS+ufKoIvYe8MkOWqpt9k48sVZuZT0BHtxhm8oWT1dsuw22muTD2BHXcHDw+dFgz8Eo
	 nLHJLyGfxIj+ZOEGjh/WTCyRcpycq2Z0cXE15vgWBy3jA/DYWSGCbardxQ9NiNC3o20Xz
	 rosPkIjv5MZVmxu5/CmzMc0axOYeHxb/nYMCdPDr8mEnRWwttOPFH3u+hzR//FX/Lzekx
	 9NndBmoKjAwdYEIEDWIGk8fvI94oKQNYbtvcH4zQfGHxlqGYRVsYczFdY3wy/+7vnRpZB
	 bAhQL7vEBtVVPEpTXyIANe59R15wHERpFnHzxQSC2bGijD0R3qWU9BKNbSa9vSWr0zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6wkT0x9NYf/ojfC917zm6MQ6BO69fxIed3ckhMozK1U=;
	b=2I1zSIgJgCy7txdbDgmUW9JrAkMlzM4MNhBLPM9DyVUpi6T8A1srzX2uqEi+ju8QZiAN
	 XYYFmsyvWqPt24wds6ciWa53m6hm0vfRHnh1wIcxIZLWnXLBdJ3uQsIGUkt3kc0+2kq25
	 QKud7rVh7G4smJqwFuc8qewvb2nWlkgR6f0/5DPRrzK9DxnyDe0oNWZpHVs5SZ9S1bX5B
	 EgXZ1FyMASrs7w/UjCOApl8YGlvontcKzTYvHbZi+uH7vnEWgkn36lUGQyC/9gsjMUcW3
	 70WIAK1VoXeLolGFhc2CCr9hBLAiIMst8neY8YOTf+vcS9QtWVWatNkJwj1NNMdfadA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pk4SwWV4;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06F0606A32F
	for <virtualization@lists.linux.dev>; Sun,  6 Dec 2026 13:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A06F0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pk4SwWV4
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb61185057so13563915e9.1
        for <virtualization@lists.linux.dev>; Sun, 06 Dec 2026 05:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565147; x=1797169947; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6wkT0x9NYf/ojfC917zm6MQ6BO69fxIed3ckhMozK1U=;
        b=Pk4SwWV4/LxEiU6t5zLAts2Fg0Xxg9+lkU4ADjaMdQb1JYldjaSDCAAnzgJQRZ0hms
         bg1BJOi+VqLxwehHr0S67QGjopwkwMIVIuWXmLYSfy0wP3XPci1+LNaXOwx8QMnPGutE
         Wuj4GswQ5QzRMhvHOUQ6L5i3Rm5lZOPWyftTkICZYgGmsNym6wIkqTpbfK0849T2mDgM
         h/saQEd9NFQBStItDOWH8tTtgZjGL6cI4q56QHNaAqPw7aBcra7ZOPbvma0uxr+CYMLw
         qT9feV5pQ+zP1VgSBWpZdNIs6bKx56TozVYhPqLh/Gf+Z5xxFw5C88yhj5wJqacISxlM
         fkdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565147; x=1797169947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6wkT0x9NYf/ojfC917zm6MQ6BO69fxIed3ckhMozK1U=;
        b=CCrG/V2+2NuUbRmU8/mkq5+EdlVRFI5y9I1y2jiFotbBk73k40NfL4SJjLtn6Wh+wb
         hjhv75ZE5c297Hax2RN70EIlVjf20ngxhnXd+o97pmWsaIVnWyAI4yrvFnbfjYWiS5q9
         Z/TFGvWG3jnG5Drxn7gsWGv4NqjeRprdA6F/Lx3HVbSRZm5Fd+y+Ucb/hnTtnwQdALbY
         T59s9I91EkJu1SW5DOp/zLz7NRWUFY1dKgNQ9iDrUUhzso086WZkE7S9BQPfSHPgNiSu
         BUUMejOMwYgwcTv9hUIlBIN+HX2RaHJeaxZmGPnuI4SITOThEqjYhHL+9sL5Cea5xYnq
         u7Qw==
X-Forwarded-Encrypted: i=1; AL+hErFQC8SkoEtOgZvN1aZC9ZGlezzpuPxYD9p30kei7iBG0UL1yOvdf/K92ScCCraEfD8/n9vFqQth605+zrtUeQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8E+AIdXO9351bEdP/UvaLa5s5/srYACAHNJv3VnunAXjzshvJk
	oH2x8+AFc7vP4Q21Gd2nIbOoOfSADqxSSWd+4Awuw0c2mca+nS4oTaQL
X-Gm-Gg: AZFdTZeugJAmwG34G6BIl7JLTozOfZfa5MVkNbBuZDpSnZofKFFsNUxFBwxAyiiPy4T
	wuTKMch05eSyrk8TAt4fGnxx/Bn7WXA6SBHY3s/4VT7YEsukMEBZH2EGnfDzEr1F1iy4tysGthy
	c5Y3TnZ5fkc4Ax1pRj3K6WbED3cwRqKVeC1tQi2g8X5+tbe+kzLVhDIIUbh/FxL1lWkqUvSj156
	XUIAAVCGW6YdoVbxeounQ82rPD9eqnNcaliPXYqC8griN5k1O1gTKEnWGF9OvCBreH+9d5djZ+F
	yT4wpHULyzJ9OZyNxDOifWZu6emC8/9zsWRPGXSV0zu/QUlPO0vnL1hk43JaAOn38gbhPhY2BP1
	7TamwJMOgeM99RoV2L2bCpS13Ql3VKE0AAtsPESnErBvQ8twAvmtkR9dF+157y3ENNNitPxf6Tg
	cChQA+p+2RjnvXp/WpHF+319xXu0NsJ7uCPsREOC5DJ5mDvyYpvjpLNBh/WRUky+8snfquH8iaJ
	LM4kXWXfNyjr/VyJUl82/YMU2pFCjn6KNLbey0gZG3aXnlKtlhINni1a0pcxRfUHG3keIypUxbz
	leWnNb6mKWWLZyRLhXdlll+Rk39HakASOQ/LQtK67PAfG//N
X-Received: by 2002:a05:600c:8b13:b0:4bb:d8f0:20a4 with SMTP id 5b1f17b1804b1-4bbeb8cde5dmr160158915e9.26.1796565147076;
        Sun, 06 Dec 2026 05:52:27 -0800 (PST)
Received: from fedora ([2a0e:424:154a:0:edd7:fad2:eec4:4c5b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ab8sm17132693f8f.20.2026.12.06.05.52.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:52:26 -0800 (PST)
From: Alessio Maroni <alessiomaroni0@gmail.com>
To: Yury Norov <yury.norov@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	"Michael S . Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Andrew Morton <akpm@linux-foundation.org>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alessio Maroni <alessiomaroni0@gmail.com>
Subject: [PATCH 1/2] bitmap: add bitmap_all_set() and bitmap_all_clear()
Date: Sun,  6 Dec 2026 14:52:19 +0100
Message-ID: <20261206135220.153130-2-alessiomaroni0@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206135220.153130-1-alessiomaroni0@gmail.com>
References: <20261206135220.153130-1-alessiomaroni0@gmail.com>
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

Add bitmap_all_set() and bitmap_all_clear() helpers to check whether
all bits in an arbitrary [start, start + nbits) range are set or
clear, generalizing bitmap_full() and bitmap_empty() with the same
(map, start, nbits) signature style as bitmap_set() and bitmap_clear().

Include compile-time fast paths for zero, single-bit, and small
single-word ranges, falling back to find_next_zero_bit() and
find_next_bit() otherwise. Add corresponding test cases in
lib/test_bitmap.c.

Signed-off-by: Alessio Maroni <alessiomaroni0@gmail.com>
---
 include/linux/bitmap.h | 47 ++++++++++++++++++++++++++++++++++++++++++
 lib/test_bitmap.c      | 38 ++++++++++++++++++++++++++++++++++
 2 files changed, 85 insertions(+)

diff --git a/include/linux/bitmap.h b/include/linux/bitmap.h
index 08de1467367e..bc6eff615f27 100644
--- a/include/linux/bitmap.h
+++ b/include/linux/bitmap.h
@@ -576,6 +576,53 @@ void bitmap_clear(unsigned long *map, unsigned int start, unsigned int nbits)
 		__bitmap_clear(map, start, nbits);
 }
 
+/**
+ * bitmap_all_set - check if all bits in a region are set
+ * @map: address to the bitmap memory region
+ * @start: bit offset of the region
+ * @nbits: number of bits to check
+ *
+ * Return: true if all @nbits bits starting at @start are set,
+ * false otherwise.
+ */
+static __always_inline
+bool bitmap_all_set(const unsigned long *map, unsigned int start,
+		    unsigned int nbits)
+{
+	if (unlikely(!nbits))
+		return true;
+	if (__builtin_constant_p(nbits) && nbits == 1)
+		return test_bit(start, map);
+	if (small_const_nbits(start + nbits))
+		return (*map & GENMASK(start + nbits - 1, start)) ==
+		       GENMASK(start + nbits - 1, start);
+
+	return find_next_zero_bit(map, start + nbits, start) >= start + nbits;
+}
+
+/**
+ * bitmap_all_clear - check if all bits in a region are clear
+ * @map: address to the bitmap memory region
+ * @start: bit offset of the region
+ * @nbits: number of bits to check
+ *
+ * Return: true if all @nbits bits starting at @start are clear,
+ * false otherwise.
+ */
+static __always_inline
+bool bitmap_all_clear(const unsigned long *map, unsigned int start,
+		      unsigned int nbits)
+{
+	if (unlikely(!nbits))
+		return true;
+	if (__builtin_constant_p(nbits) && nbits == 1)
+		return !test_bit(start, map);
+	if (small_const_nbits(start + nbits))
+		return !(*map & GENMASK(start + nbits - 1, start));
+
+	return find_next_bit(map, start + nbits, start) >= start + nbits;
+}
+
 static __always_inline
 void bitmap_shift_right(unsigned long *dst, const unsigned long *src,
 			unsigned int shift, unsigned int nbits)
diff --git a/lib/test_bitmap.c b/lib/test_bitmap.c
index ba09d057f47f..5b64aa420005 100644
--- a/lib/test_bitmap.c
+++ b/lib/test_bitmap.c
@@ -1541,6 +1541,8 @@ static void __init test_zero_nbits(void)
 	bitmap_xor(NULL, NULL, NULL, 0);
 	bitmap_zero(NULL, 0);
 
+	ret = bitmap_all_clear(NULL, 0, 0);
+	ret = bitmap_all_set(NULL, 0, 0);
 	ret = bitmap_and(NULL, NULL, NULL, 0);
 	ret = bitmap_empty(NULL, 0);
 	ret = bitmap_equal(NULL, NULL, 0);
@@ -1570,6 +1572,40 @@ static void __init test_zero_nbits(void)
 	ret = find_random_bit(NULL, 0);
 }
 
+static void __init test_bitmap_all_set_clear(void)
+{
+	DECLARE_BITMAP(bmap, 256);
+	unsigned int start, nbits;
+	bool expected_set, expected_clear;
+
+	bitmap_zero(bmap, 256);
+	bitmap_set(bmap, 3, 17);
+	bitmap_set(bmap, 60, 12);
+	bitmap_set(bmap, 128, 64);
+
+	expect_eq_uint(true, bitmap_all_set(bmap, 3, 0));
+	expect_eq_uint(true, bitmap_all_clear(bmap, 3, 0));
+	expect_eq_uint(true, bitmap_all_set(bmap, 3, 1));
+	expect_eq_uint(false, bitmap_all_set(bmap, 2, 1));
+	expect_eq_uint(true, bitmap_all_clear(bmap, 2, 1));
+	expect_eq_uint(true, bitmap_all_set(bmap, 3, 17));
+	expect_eq_uint(false, bitmap_all_set(bmap, 3, 18));
+
+	for (start = 0; start < 200; start++) {
+		for (nbits = 0; nbits <= 256 - start; nbits++) {
+			expected_set = find_next_zero_bit(bmap, start + nbits,
+							  start) >= start + nbits;
+			expected_clear = find_next_bit(bmap, start + nbits,
+						       start) >= start + nbits;
+
+			expect_eq_uint(expected_set,
+				       bitmap_all_set(bmap, start, nbits));
+			expect_eq_uint(expected_clear,
+				       bitmap_all_clear(bmap, start, nbits));
+		}
+	}
+}
+
 #undef TEST_BIT_LEN
 
 static void __init selftest(void)
@@ -1607,6 +1643,8 @@ static void __init selftest(void)
 	test_for_each_set_clump8();
 	test_for_each_set_bit_wrap();
 	test_bitmap_find_next_zero_area_off();
+	test_zero_nbits();
+	test_bitmap_all_set_clear();
 }
 
 KSTM_MODULE_LOADERS(test_bitmap);
-- 
2.56.1


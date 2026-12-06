Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575020;
	b=yCYHSrqY/wiGKWY2XgEE2djR9JFYyp7jLVqMO+0qhaM9hy2Sk9L4GlPJ/gdEonBbDvOx
	 nErE3i91QuOTdRFLXwFy0Eml4JablrzOAxPflRtYNeUvtE/MRnsYgaUOIS8mgal3M26lD
	 08jI09EJdofGI/Sv5p6uPwxWkFnfyh/QXKwMtyIa5gSsk/D2ZK+JANHZMZ7+y6O6KrGa2
	 tWD24UhlNXwkgXMzPcWECFivs7arHSwKjymkU5PrDXKa2SQsJ5USTfnuJEhB/MC7+bkkZ
	 qUoqhk73c6Epj8g1w4fwHyuG/OVZKfMEzYyBppuRax+HXd/cApm+RMq3cezfHhKUCfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rnazjlCCh9voLhQy96HrCf74HTVG2w6Vie101oMzeyo=;
	b=QwjKRf4uO9TIo/EL5LziwWckA2kAA3imKMXanDhEXhS3T+iTB7F4DUzR6DtMO85r2L7C
	 waDTa8z1VJUXfT3cppcW/X8yMu8WhJc6+SpSIgnSXb7GhIfvL4VHFaWu6FJQT9VMGlF6H
	 ouc9Gz+darROrRWhPVisGnGsUjCWzhD+i3civJjwxxErWKeJrO82+b6PdGCWHFYjpTqO1
	 96y/NJfafI18lZiE+MSy4t7LOCMblFaWRjR2ZIBcK6d8mBo6OTPTRgOWs8AlGgSM1SBns
	 u+1R4kpYS6UT9Nn/GxgpMlP6+n5BugpbBeCyUDE77ZbeXw4L7mmfwpNtWKZoZMerPjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GccOEsjJ;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B30D6606A321
	for <virtualization@lists.linux.dev>; Sun,  6 Dec 2026 16:36:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B30D6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GccOEsjJ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so28485825e9.1
        for <virtualization@lists.linux.dev>; Sun, 06 Dec 2026 08:36:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575018; x=1797179818; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rnazjlCCh9voLhQy96HrCf74HTVG2w6Vie101oMzeyo=;
        b=GccOEsjJoqR3wClSYkc7Cg+Oy1zyCbxvf8WAoUz17P9Wkw1TvqAVXykrRkvKh/dOk5
         yCGL1XO9kFnYBDEIwtFYsiH6e9QffB3By+UUCEqHLwV3DtpLEMUs8Ii+6gMjiy9LAvCv
         iPG9meDRy0WNm5CWCyb23Iyd0hglcRr2oJqSAshjj5z/34WjCHns25kf645iVE5iEQRw
         WSqwfqkdBXHX2OBASr/7+GdQQ58hcx5tp75ypoaUXe5XBGczBtCKzdQlzHdFXogIoNCc
         dc7OeFVPTj/GcOr5c4RneyJzzsm1jxXKAr/hGMJNc82cRSdVadP6vTO6kdr/ikdRXykM
         Ia4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575018; x=1797179818;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rnazjlCCh9voLhQy96HrCf74HTVG2w6Vie101oMzeyo=;
        b=s2n1BEfRgr2DgHqSUQGI7IeVkuoSup2joSue0dGKPajAkN4QdeVNv4NUDvmWlzc3Mi
         s/Oi0bI6bMXXiWbrfeFxrZXuSLf94WGoc8P+RDv60pQLEsaUF2FX11UclNtTNHX7Y242
         yq2U4EPUTtg0pwz5i2VNHvcbGK9olR0ANL/wC6i0d+PGIxkkM3Gqnd0wxuviv1RCdbX1
         Slk+dtYyvbf6hN4OpYk4oglZ842F4wkPKYDIm8BYgEZF9U8nqWBis5noPMPYjQhk3cKz
         vs9KjBkmxF+Kevg1KoC8oQnQipWFzYb3ZT1sOiv7kj/QL2yJ1KpW8YcUHjEyN+Jsfg9v
         p2Kw==
X-Forwarded-Encrypted: i=1; AL+hErEbGjulBnpTmsnDtrBeBVgGaI/tx735uTwhRKK/s69628nP31s/FQsGLE3pcQ3rbFT67EvxcoCjrPOJHgEG7w==@lists.linux.dev
X-Gm-Message-State: APuU4Z9V2uzoR3ARmIYtJU8PYLo7EPDJN4Chpa9SrYTwK9+7wD7S8hK3
	lVx3OO7hLst6fxP7b7wJFTBLQKbT/qZjDtEA14Gj42VXm/jLtGB1RszH
X-Gm-Gg: AZFdTZdXJkDZVkvFaOHJ3h2wASxFpVZaCl2GqLgxZ/YKOaqOeOMq511iEYwu5J3Gn9Z
	PZakdjLWml+SMSCbQ8mZwmi3vSqd6r8g4ENsoUG/m94upMWXjSXybyleMKNfJhw8dj9GS+ptJ8c
	53j51nqP78BamZvmodOWwFKwRcjZQMXN+x+X/vw4lZVcRYrYA3hn2T8lrmFaEM+oG7WBjafRpML
	AXp2NLdknbNelbB1mvow4rcpmva3ghCy1QEgTOK9DBZQeSfryD78x1AVBn86G7+OER0c6LLzbsn
	d/h5ClA5t0p9T5Ah44plQ5nD40kePNd45xUYHjcvu8lfBuA6V0rcXCwY0LioLzHUJA/FVJAclsw
	8Hb8OI282T7Jinl5F5VRFkkXK9gRlq3JGVi5kUhEF2fu9aiRaaAzoJ2/rSe79bg1UjHyPwQQelv
	72z7oAsU972QgN1FnDCo2KO7EJjv+1ddYNK+o63ldZx3nccxg3nQNYyOSb3364VEWuALVhOVdik
	Vu8HaLG2FRcz+OgjR9/y/5FOzNUzXCWYB6umzcDtI1w8cpz1VmpEJgc5bTFahr1lXnsuM9FGbvF
	zEpghZmii0J0OpXBS+dA7V9xJhM=
X-Received: by 2002:a05:600c:1da5:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bbeb6edf23mr196052215e9.2.1796575017948;
        Sun, 06 Dec 2026 08:36:57 -0800 (PST)
Received: from fedora ([2a0e:424:154a:0:edd7:fad2:eec4:4c5b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm543103115e9.11.2026.12.06.08.36.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:36:57 -0800 (PST)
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
Subject: [PATCH v2 1/2] bitmap: add bitmap_all_set() and bitmap_all_clear()
Date: Sun,  6 Dec 2026 17:36:40 +0100
Message-ID: <20261206163641.430682-2-alessiomaroni0@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206163641.430682-1-alessiomaroni0@gmail.com>
References: <20261206163641.430682-1-alessiomaroni0@gmail.com>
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
 include/linux/bitmap.h | 49 ++++++++++++++++++++++++++++++++++++++++++
 lib/test_bitmap.c      | 42 ++++++++++++++++++++++++++++++++++++
 2 files changed, 91 insertions(+)

diff --git a/include/linux/bitmap.h b/include/linux/bitmap.h
index 08de1467367e..feec00b0957c 100644
--- a/include/linux/bitmap.h
+++ b/include/linux/bitmap.h
@@ -61,6 +61,8 @@ struct device;
  *  bitmap_weight_andnot(src1, src2, nbits)     Hamming Weight of andnot'ed bitmap
  *  bitmap_weight_from(src, start, end)         Hamming Weight starting from @start
  *  bitmap_set(dst, pos, nbits)                 Set specified bit area
+ *  bitmap_all_set(src, pos, nbits)             Check if specified bit area is all set
+ *  bitmap_all_clear(src, pos, nbits)           Check if specified bit area is all clear
  *  bitmap_clear(dst, pos, nbits)               Clear specified bit area
  *  bitmap_find_next_zero_area(buf, len, pos, n, mask)  Find bit free area
  *  bitmap_find_next_zero_area_off(buf, len, pos, n, mask, mask_off)  as above
@@ -576,6 +578,53 @@ void bitmap_clear(unsigned long *map, unsigned int start, unsigned int nbits)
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
index ba09d057f47f..b696166d38b5 100644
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
@@ -1570,6 +1572,45 @@ static void __init test_zero_nbits(void)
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
+	expect_eq_uint(false, bitmap_all_clear(bmap, 3, 1));
+	expect_eq_uint(true, bitmap_all_set(bmap, 3, 17));
+	expect_eq_uint(false, bitmap_all_set(bmap, 3, 18));
+	expect_eq_uint(true, bitmap_all_clear(bmap, 20, 10));
+	expect_eq_uint(false, bitmap_all_clear(bmap, 0, 4));
+	expect_eq_uint(true, bitmap_all_clear(bmap, 72, 20));
+	expect_eq_uint(false, bitmap_all_clear(bmap, 120, 16));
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
@@ -1607,6 +1648,7 @@ static void __init selftest(void)
 	test_for_each_set_clump8();
 	test_for_each_set_bit_wrap();
 	test_bitmap_find_next_zero_area_off();
+	test_bitmap_all_set_clear();
 }
 
 KSTM_MODULE_LOADERS(test_bitmap);
-- 
2.56.1


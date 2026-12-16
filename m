Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446416;
	b=pRVQYbqPoiVOwmZ0deSsf5i+C0PL2sIaq3s66F+hxERuAMocXa1Cw5WrF8SBw4tQkYj/
	 dfyARxuh/RS9etD6bq/Ny4rYfsHiV5Q1Dls/raJhE1q8GqWXw4+9RUQaV9iuu5dN0gedt
	 3R5w726S6pIC4oSl3iedv3gXIgDqIjpqmALNl+JXFa8MBuuduWSJcIf2ROczeGjBg9eNQ
	 RZXAXP2QIGTMfb2tbbca6SilXpRv/mLZxqPEyU1ximDJHtmXKjfoNdDjTFNCP3pKhF9aY
	 MeoaXpz1JsC2eT2hlHL9tzyS3RpWmLLkroPgdYgC2T4UQFOxAsAWs8DQncsoKQArtfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PrWc3H924J7Qn8nVIQtVcIUTUTNU7TIg4Rp9kNbAkS4=;
	b=L8miPfMjlw3+bDLQmAsunzQ3K9f+lEmrZoShwEZTvRK+XRrYIPHKTrejau3hHOwpHxO9
	 uJSg6y8nJuO0g1xdbkKIOHT7Xp4ygd+Aw9HJEV+LjNKJXMUD6yZtx1+GR1Q3zThcmokOB
	 A+REU7xRCOc/c6DBMHKu3li3gFc5EhweWhhUiOJNYeFHOmPeBkL/VnQSvkwU0bUu20Bw+
	 yAldJEvuxoxHes7I3SK1xGjhi8O7PZNwMPldMdGE6Q+8M27g3wSM56ySkA3vRz+jDjC/Q
	 Umn/r51gyoMB51wH4tgmj/NtFD5dJRZxuaz1gJYXhmGzLWx5kKIdtgifUGukX6MdtqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFauqy33;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E91606A326
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 18:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9E91606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFauqy33
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so20469325e9.0
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 10:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797446414; x=1798051214; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PrWc3H924J7Qn8nVIQtVcIUTUTNU7TIg4Rp9kNbAkS4=;
        b=VFauqy33CO3htuHPDJnEhGIwLzBFmolQXanorynAc3gcYHpCYFhcdLFAepFP8HcV+w
         Jp6+9WuzuBVRuDRKUAdVTn78T7M4OKm45uVBRbYTAToK537nCh4wNix5xC7oPhz8nICX
         TxTBKKffZamGHZZLOwInU2+U6zj7jgW5/F07W5JL9LJGoQzGo4ZIubPEaZP1W+SndwqI
         BKVHJ8Vb1phWrzOqmjM3gC5/M75BimrjafHyOltCDyxeGFlX3XDie2WA2YCmaBjaaShr
         H32CV6By1Vb/iUhtj1fr68yVjLilqaq7KkKYhYw2bwpU7ghDvENsdM9dAt/Z0nbanTQR
         FikQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446414; x=1798051214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PrWc3H924J7Qn8nVIQtVcIUTUTNU7TIg4Rp9kNbAkS4=;
        b=v2SAoggKHECSDOfc01LyrmyXsK5IygDDbgIZ6PEvdP84Hx5JGfizAEV5v3bZdkl1Gv
         SH45rRu90M5ROO7tPhH3CvO62qe0yHx4vkivjHL2ToxOOVO0fM03rFnDuLHkiHtfsLKF
         AnXUd7/FEeNdTRjaDrDImxWXeONx1xx1JS3BNGdXtcoyjPeOUX5h90RjbQWkIxAppXEx
         xIft+CGStbERblTd0gSERgqoChW20XvfgXskRvFThw17FaoBVGS+SlTjoX2VQAHtgMuC
         6P7Dk9BCJbNYyMPa3YwmHRWPt1Av6aGhwAtnZ5enLMUbJTmVAuLz+N2Uy7oFUTcoQhVt
         9ijw==
X-Forwarded-Encrypted: i=1; AL+hErFFHfzpapXCJL+bbJfoBJdjrFl1gHaSZFxL+4OdI/MFeLfdzbYDnSR9jQTwJQU1h2Q0IPpXAtGssIlwBBZPJw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEeiH1Om6Zqpyevzy97nFG+Mf2REm+AN7zfnl+Re/JXzcew11k9
	u19Wx21ujBM6RQQHMyjxhO/TlUfIYJS3McHvCBI1x2/IgPzNRR5U95WO
X-Gm-Gg: AZFdTZd0AY0p5kz7LQ9DuJ2RsfhQEbBm9sUS5N5yZLxdsHHgG92LaiTAKTzYhTXOU5L
	ZyZkjbq3CrLQ2d8dwF2cnzBSAjT12QzYCQnbibnUaQYBE+YZjeNImpReJ/glO1loi2oToET33xF
	WolglxPR2ZlIYsh5BYi8SKdHMvUpjUG4wLgpMqoSmIY9Jdhf15LRzTFQp4XzfOk0iQlITqJ646S
	aqvaTEHUSJmxlaRWNs09eRT/hdikHmZ9W8nEY2So9Nnao0X/Q0QHy37vLcWHcmLEHJ2+Vs0j+25
	xRbF7jIsZETQp6d8ZNWxNd00Yx1bw1lgMCwNDC6wsumuIavVDMi+BTS2Qdduco2poZ1bwlE12Sk
	EpTkRAebAu1qqfUyVj6cZvwfLrtYGVwYLaSSmDYqIppX4jAxj1eHZNiOlPYyX2v4+CWvIWxl0Sn
	PRLXd0oNSiR9S5pwVuK3T5vZRz5UrkQ/rvL+ltrLljUQ66mPBua3U95cTNWiGaV3N/OusHAniZi
	To74KmEVkNbRKn5Z5aOAfjFSPBZaJmN82RhIEUZQ7ud8yjqaLDL1RauuOQwlqRTrtg0A5q+wOaE
	u6CR4zDtE2lkD0t/sUg6TrI2JMo7/Zx9rXEHjCUT0hlb2QZ6
X-Received: by 2002:a05:600c:1d07:b0:4a2:a9:ed87 with SMTP id 5b1f17b1804b1-4bd936bdbeamr68059225e9.19.1797446413994;
        Wed, 16 Dec 2026 10:40:13 -0800 (PST)
Received: from fedora ([2a0e:424:1894:0:1f95:4ca9:4558:4644])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e5fsm8100461f8f.38.2026.12.16.10.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:40:13 -0800 (PST)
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
Subject: [PATCH v5 1/2] bitmap: add bitmap_empty_from() and bitmap_full_from()
Date: Wed, 16 Dec 2026 19:40:07 +0100
Message-ID: <20261216184008.10246-2-alessiomaroni0@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216184008.10246-1-alessiomaroni0@gmail.com>
References: <20261216184008.10246-1-alessiomaroni0@gmail.com>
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

Add bitmap_empty_from() and bitmap_full_from() to check whether all
bits in a specified bitmap region are respectively clear or set.

Both helpers operate on the half-open interval [start, end), allowing
callers to check a subregion without manually adjusting the bitmap
pointer or implementing their own bit-search logic.

Use small_const_nbits() to select the constant-size fast path, with
GENMASK() to restrict the operation to the requested region. For
other cases, use find_next_bit() and find_next_zero_bit() to detect
whether a bit violates the expected state.

Treat empty regions as satisfying both conditions, preserving the
conventional bitmap semantics.

Extend test_bitmap_empty_full_from() to cover bitmap regions spanning
300 bits, including ranges beyond the first unsigned long and
non-word-aligned boundaries.

Exercise every non-empty interval in the bitmap and calculate the
expected results independently using test_bit(), avoiding an oracle
that relies on the helpers being tested.

Suggested-by: Yury Norov <yury.norov@gmail.com>
Signed-off-by: Alessio Maroni <alessiomaroni0@gmail.com>
---
 include/linux/bitmap.h | 47 ++++++++++++++++++++
 lib/test_bitmap.c      | 97 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 144 insertions(+)

diff --git a/include/linux/bitmap.h b/include/linux/bitmap.h
index 08de1467367e..6e146b2a01eb 100644
--- a/include/linux/bitmap.h
+++ b/include/linux/bitmap.h
@@ -62,6 +62,8 @@ struct device;
  *  bitmap_weight_from(src, start, end)         Hamming Weight starting from @start
  *  bitmap_set(dst, pos, nbits)                 Set specified bit area
  *  bitmap_clear(dst, pos, nbits)               Clear specified bit area
+ *  bitmap_empty_from(map, start, end)          Check if all bits in [start, end) are clear
+ *  bitmap_full_from(map, start, end)           Check if all bits in [start, end) are set
  *  bitmap_find_next_zero_area(buf, len, pos, n, mask)  Find bit free area
  *  bitmap_find_next_zero_area_off(buf, len, pos, n, mask, mask_off)  as above
  *  bitmap_shift_right(dst, src, n, nbits)      *dst = *src >> n
@@ -576,6 +578,51 @@ void bitmap_clear(unsigned long *map, unsigned int start, unsigned int nbits)
 		__bitmap_clear(map, start, nbits);
 }
 
+/**
+ * bitmap_empty_from - check if all bits in a region are clear
+ * @map: address to the bitmap memory region
+ * @start: bit offset of the region (inclusive)
+ * @end: end bit offset of the region (exclusive)
+ *
+ * Return: true if all bits in [@start, @end) are clear, false otherwise.
+ */
+static __always_inline
+bool bitmap_empty_from(const unsigned long *map, unsigned int start,
+		       unsigned int end)
+{
+	if (small_const_nbits(end)) {
+		if (unlikely(start >= end))
+			return true;
+
+		return !(*map & GENMASK(end - 1, start));
+	}
+
+	return find_next_bit(map, end, start) >= end;
+}
+
+/**
+ * bitmap_full_from - check if all bits in a region are set
+ * @map: address to the bitmap memory region
+ * @start: bit offset of the region (inclusive)
+ * @end: end bit offset of the region (exclusive)
+ *
+ * Return: true if all bits in [@start, @end) are set, false otherwise.
+ */
+static __always_inline
+bool bitmap_full_from(const unsigned long *map, unsigned int start,
+		      unsigned int end)
+{
+	if (small_const_nbits(end)) {
+		if (unlikely(start >= end))
+			return true;
+
+		return (*map & GENMASK(end - 1, start)) ==
+			GENMASK(end - 1, start);
+	}
+
+	return find_next_zero_bit(map, end, start) >= end;
+}
+
 static __always_inline
 void bitmap_shift_right(unsigned long *dst, const unsigned long *src,
 			unsigned int shift, unsigned int nbits)
diff --git a/lib/test_bitmap.c b/lib/test_bitmap.c
index ba09d057f47f..ecf25a62a7db 100644
--- a/lib/test_bitmap.c
+++ b/lib/test_bitmap.c
@@ -1541,6 +1541,11 @@ static void __init test_zero_nbits(void)
 	bitmap_xor(NULL, NULL, NULL, 0);
 	bitmap_zero(NULL, 0);
 
+	ret = bitmap_empty_from(NULL, 0, 0);
+	ret = bitmap_empty_from(NULL, 5, 5);
+	ret = bitmap_full_from(NULL, 0, 0);
+	ret = bitmap_full_from(NULL, 5, 5);
+
 	ret = bitmap_and(NULL, NULL, NULL, 0);
 	ret = bitmap_empty(NULL, 0);
 	ret = bitmap_equal(NULL, NULL, 0);
@@ -1570,6 +1575,97 @@ static void __init test_zero_nbits(void)
 	ret = find_random_bit(NULL, 0);
 }
 
+static void __init test_bitmap_empty_full_from(void)
+{
+	DECLARE_BITMAP(bmap, 300);
+	unsigned int start, end, bit;
+	bool expected_full, expected_empty;
+
+	bitmap_zero(bmap, 300);
+	expect_eq_uint(true, bitmap_empty_from(bmap, 0, BITS_PER_LONG));
+	expect_eq_uint(false, bitmap_full_from(bmap, 0, BITS_PER_LONG));
+	expect_eq_uint(true, bitmap_empty_from(bmap, 8, BITS_PER_LONG));
+	expect_eq_uint(true, bitmap_empty_from(bmap, 0, 1));
+	expect_eq_uint(true, bitmap_empty_from(bmap, BITS_PER_LONG - 1, BITS_PER_LONG));
+
+	bitmap_set(bmap, 0, BITS_PER_LONG);
+	expect_eq_uint(true, bitmap_full_from(bmap, 0, BITS_PER_LONG));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 0, BITS_PER_LONG));
+	expect_eq_uint(true, bitmap_full_from(bmap, 8, BITS_PER_LONG));
+	expect_eq_uint(true, bitmap_full_from(bmap, 0, 1));
+	expect_eq_uint(true, bitmap_full_from(bmap, BITS_PER_LONG - 1, BITS_PER_LONG));
+
+	bitmap_zero(bmap, 300);
+	bitmap_set(bmap, 0, 4);
+	bitmap_set(bmap, 12, 20);
+	expect_eq_uint(true, bitmap_empty_from(bmap, 4, 12));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 3, 12));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 4, 13));
+
+	bitmap_fill(bmap, 300);
+	bitmap_clear(bmap, 4, 8);
+	expect_eq_uint(false, bitmap_full_from(bmap, 4, 12));
+	expect_eq_uint(true, bitmap_full_from(bmap, 0, 4));
+	expect_eq_uint(true, bitmap_full_from(bmap, 12, 32));
+
+	bitmap_zero(bmap, 300);
+	bitmap_set(bmap, 3, 17);
+	bitmap_set(bmap, 60, 12);
+	bitmap_set(bmap, 128, BITS_PER_LONG);
+	bitmap_set(bmap, 255, 1);
+	bitmap_set(bmap, 299, 1);
+
+	expect_eq_uint(true, bitmap_full_from(bmap, 3, 4));
+	expect_eq_uint(false, bitmap_full_from(bmap, 2, 3));
+	expect_eq_uint(true, bitmap_empty_from(bmap, 2, 3));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 3, 4));
+
+	/* Single-bit intervals beyond the first unsigned long */
+	expect_eq_uint(true, bitmap_empty_from(bmap, 127, 128));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 128, 129));
+	expect_eq_uint(false, bitmap_full_from(bmap, 127, 128));
+	expect_eq_uint(true, bitmap_full_from(bmap, 128, 129));
+	expect_eq_uint(true, bitmap_full_from(bmap, 255, 256));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 255, 256));
+	expect_eq_uint(true, bitmap_full_from(bmap, 299, 300));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 299, 300));
+
+	expect_eq_uint(true, bitmap_full_from(bmap, 3, 20));
+	expect_eq_uint(false, bitmap_full_from(bmap, 3, 21));
+	expect_eq_uint(false, bitmap_full_from(bmap, 2, 20));
+	expect_eq_uint(true, bitmap_full_from(bmap, 60, 72));
+	expect_eq_uint(false, bitmap_full_from(bmap, 59, 72));
+	expect_eq_uint(false, bitmap_full_from(bmap, 60, 73));
+	expect_eq_uint(true, bitmap_full_from(bmap, 128, 128 + BITS_PER_LONG));
+	expect_eq_uint(false, bitmap_full_from(bmap, 127, 128 + BITS_PER_LONG));
+	expect_eq_uint(false, bitmap_full_from(bmap, 128, 129 + BITS_PER_LONG));
+	expect_eq_uint(true, bitmap_empty_from(bmap, 20, 60));
+	expect_eq_uint(true, bitmap_empty_from(bmap, 72, 128));
+	expect_eq_uint(true, bitmap_empty_from(bmap, 128 + BITS_PER_LONG, 255));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 128 + BITS_PER_LONG, 256));
+	expect_eq_uint(true, bitmap_empty_from(bmap, 256, 299));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 256, 300));
+
+	for (start = 0; start < 300; start++) {
+		for (end = start + 1; end <= 300; end++) {
+			expected_full = true;
+			expected_empty = true;
+
+			for (bit = start; bit < end; bit++) {
+				if (!test_bit(bit, bmap))
+					expected_full = false;
+				else
+					expected_empty = false;
+			}
+
+			expect_eq_uint(expected_full,
+				       bitmap_full_from(bmap, start, end));
+			expect_eq_uint(expected_empty,
+				       bitmap_empty_from(bmap, start, end));
+		}
+	}
+}
+
 #undef TEST_BIT_LEN
 
 static void __init selftest(void)
@@ -1607,6 +1703,7 @@ static void __init selftest(void)
 	test_for_each_set_clump8();
 	test_for_each_set_bit_wrap();
 	test_bitmap_find_next_zero_area_off();
+	test_bitmap_empty_full_from();
 }
 
 KSTM_MODULE_LOADERS(test_bitmap);
-- 
2.56.1


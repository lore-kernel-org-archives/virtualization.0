Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181105;
	b=TkP0is9uhn6QOZ7AkIfU/Xo5f1QfDwUEis7n6+2wcJQv+87s1ACEiAJwedRzm6UHBorD
	 7SA/AzSBvj0PpSZBL0TEZ6bFo/BgbulsdgSVbFBa2bDkv5K7Iq/BM/2H0VnrQPGvx4CsR
	 fIqoN52dELcqL1oRtk+o8NZSJtEKKuKxbjpo0PmZXM2vKEHQM81khT5vlnv3z7m9E5fo/
	 cumUiRc/NVNSn+H/HNJ2vdog/dDiwgklBGTd+7oOVM+vdC03PNHe1qBReODQ71H9vb65K
	 R5EONliceEToIpipMj3kDvn0X6aDBFFjKAUd/JEhsZI8oV3Wg+1n9dUDrC9bRKRu2dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SiTcVuRvIjqDWeCTNQWvA+1wn0vqWkOAGnJWb0r7SNw=;
	b=fhnxhyJzzDFaPkrRjmcgvx22EU10+Wy6aORZzHNwOkFNx4TVb3Udw7wHcuaDheGquTMH
	 GLUeIh8Xa9qs2XMlb/E5TCd3mVqa7/DCo1CVfhn/Z0HhNBN/7e6jft71deVckbEDyXfpD
	 Ue1HgozZntgnCkERLKko18HOtf96dpygrJgTdi0ouVhduKYPo1A6On4Pie6nZ8hwrA53F
	 yPKIoLqPw8ijALaJZ3JDPF3sUTShNeHnI2cGy9Z67gthHnR0RoUOLoYwVtJybzSZY/jv4
	 CdS+YR2AEmvsjfDfUnh0XC1NMfST/IBdC4taSQ7xVvgx1XkJsrLEhNrQ5X5Zuk0jU5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lVWBP2kN;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B112606A339
	for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 16:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B112606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lVWBP2kN
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so25298305e9.3
        for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 08:58:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797181103; x=1797785903; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SiTcVuRvIjqDWeCTNQWvA+1wn0vqWkOAGnJWb0r7SNw=;
        b=lVWBP2kNUUKkl5sRx5Ky6pzEv1b6Ur1C5t3DAEJqAGw24b19dBstcbNqO4BGlAtkSp
         rnLYIsFNScaNSx8uxfAPtbsFgj+miNHnTpzwFHd9LmqpYPBnabtnYWHSmlQmUnESHq/q
         4EEnrev6z9tH5gen0FB4Exo4g5jsC/Bmi1Am59zHMc36lMnXumFekqeLYHT+ClKD8gYQ
         +EvBSI/nuBeLU7dGTT6j70JXd7ckFnbqni/H2UR7hJZwASEw8vfpkRZum6Xrdo3k6W4h
         xlapWqP3bKiPAVx3HWWV3DwcF1Wr7uuXockmGb8Ri3MSeyRGMwjZ3FRxkgoruD5CLgBH
         sRtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797181103; x=1797785903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SiTcVuRvIjqDWeCTNQWvA+1wn0vqWkOAGnJWb0r7SNw=;
        b=hTWO2ZYnbFe/LVQdzeCYSL3zEnjRcpciTbiXGFmYeP5YMVkjTrSq0yKT9kPzei1ZIf
         xZ3CiS/Vn51Oeeu9PHUvBiTpANHX02DR8o0j6hS4lRcfm40TJoL1tC++kP3qshNfRXw8
         ZBz9kRdseNtnN7lZOaJz/YiS4n8tw9Ynt3PZolXDiicd5mcFrlbRkQJzMbvQZCBV25kh
         GQD4n0JampC88AydQJB6SI75dv7XvV6UwClJAymcJ+QGtiL25pBOKdlTYh3ou6luEqx9
         qDDGpZ1m0Txfce09iVXmp0l6S41fyXB338mopMPIiyRwKlXQJhWrkP7jI5nyk+0osbya
         gBtw==
X-Forwarded-Encrypted: i=1; AL+hErF1dwKWgETUGyG27ZmLmbKRYNNbDJq/FWstrno38VRZzR4jd7UZ0ilXoVzPRJETbzEAXnuXk9TYQiHdkA0qNA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8LirRjQhyk6C9nQCxXkEXJjqmLU0xHok47hAa0uk3VdrNg9jP7
	2cQTaGhSq/ig25RDRkY8vt8EXtVGBlOyD1+3nUOjk0Glc1rblhI1iHbH
X-Gm-Gg: AZFdTZfXmlAU8TRiUePyLd3JV1/USwHqVPWP7NxvUjqQsfl+9vUBcqE9O/F3lGoD86H
	qbKPm+Tr9VbmHNRwkdZiNiSLlsFY4ZA7gFbOIqXz+uhPng3b7IKHwvVSIH800/ZBjNR6aNdh6fs
	Usj0VtVlbvFKHYtftyNHOfOpzC4BmbvK3uKolHJVNJ1BgT5vwgQVdO0VsnrfmjVUXn9PCi8inG5
	HTzVIij8+TgBC7dC8RIHlWlQpNakC6R7dbWSdK5OW21yDJbJCkDEaDZUSwSfF4XgdKaSMNbv9ul
	0+i2nUqRpYlSvOWCLLEiYnkx7rc8aYPckSeJxtKqfSusV5Jx1BGuOrBjm4Fwm4rLQHqZoiNhOXc
	zz8I16QrDJxxuvCBItcyCANXcn8hSP8++Hx9KtF0Y6Nu4ve6AUuD47vKKK1kXNlOPfJgtslZzWc
	+9UR8rHw97hBPzN6kEALsnYMUcRWjeNgbLd5wdiW7bZHpLwIhIfYV7QmOOXOaDwtvL6WQoc/DEA
	5XUDU7EU9dSa2ldaAt2XUh2upbTfuWcxwm6aWTVnS0UbiXrIOp+afsE8OauuEcuIGLOFpzqh1tG
	93CFbDF1Qv27sQJygkQ59myw2LI=
X-Received: by 2002:a05:600c:1d29:b0:4bc:319b:358 with SMTP id 5b1f17b1804b1-4bc3686d34emr84223815e9.6.1797181103359;
        Sun, 13 Dec 2026 08:58:23 -0800 (PST)
Received: from fedora ([2a0e:424:1894:0:1f95:4ca9:4558:4644])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aebf83sm192797585e9.4.2026.12.13.08.58.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:58:22 -0800 (PST)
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
Subject: [PATCH v4 1/2] bitmap: add bitmap_empty_from() and bitmap_full_from()
Date: Sun, 13 Dec 2026 17:58:17 +0100
Message-ID: <20261213165818.8642-2-alessiomaroni0@gmail.com>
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
 include/linux/bitmap.h | 51 +++++++++++++++++++++++
 lib/test_bitmap.c      | 92 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 143 insertions(+)

diff --git a/include/linux/bitmap.h b/include/linux/bitmap.h
index 08de1467367e..22e163260edf 100644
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
@@ -576,6 +578,55 @@ void bitmap_clear(unsigned long *map, unsigned int start, unsigned int nbits)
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
+	if (unlikely(start >= end))
+		return true;
+
+	if (small_const_nbits(end))
+		return !(*map & GENMASK(end - 1, start));
+
+	if (end - start == 1)
+		return !test_bit(start, map);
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
+	if (unlikely(start >= end))
+		return true;
+
+	if (small_const_nbits(end))
+		return (*map & GENMASK(end - 1, start)) ==
+		       GENMASK(end - 1, start);
+
+	if (end - start == 1)
+		return test_bit(start, map);
+
+	return find_next_zero_bit(map, end, start) >= end;
+}
+
 static __always_inline
 void bitmap_shift_right(unsigned long *dst, const unsigned long *src,
 			unsigned int shift, unsigned int nbits)
diff --git a/lib/test_bitmap.c b/lib/test_bitmap.c
index ba09d057f47f..e4329b19e998 100644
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
@@ -1570,6 +1575,92 @@ static void __init test_zero_nbits(void)
 	ret = find_random_bit(NULL, 0);
 }
 
+static void __init test_bitmap_empty_full_from(void)
+{
+	DECLARE_BITMAP(bmap, 256);
+	unsigned int start, end, bit;
+	bool expected_full, expected_empty;
+
+	bitmap_zero(bmap, 256);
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
+	bitmap_zero(bmap, 256);
+	bitmap_set(bmap, 0, 4);
+	bitmap_set(bmap, 12, 20);
+	expect_eq_uint(true, bitmap_empty_from(bmap, 4, 12));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 3, 12));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 4, 13));
+
+	bitmap_fill(bmap, 256);
+	bitmap_clear(bmap, 4, 8);
+	expect_eq_uint(false, bitmap_full_from(bmap, 4, 12));
+	expect_eq_uint(true, bitmap_full_from(bmap, 0, 4));
+	expect_eq_uint(true, bitmap_full_from(bmap, 12, 32));
+
+	bitmap_zero(bmap, 256);
+	bitmap_set(bmap, 3, 17);
+	bitmap_set(bmap, 60, 12);
+	bitmap_set(bmap, 128, BITS_PER_LONG);
+	bitmap_set(bmap, 255, 1);
+
+	expect_eq_uint(true, bitmap_full_from(bmap, 3, 4));
+	expect_eq_uint(false, bitmap_full_from(bmap, 2, 3));
+	expect_eq_uint(true, bitmap_empty_from(bmap, 2, 3));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 3, 4));
+
+	/* Single-bit fast paths: end > BITS_PER_LONG */
+	expect_eq_uint(true, bitmap_empty_from(bmap, 127, 128));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 128, 129));
+	expect_eq_uint(false, bitmap_full_from(bmap, 127, 128));
+	expect_eq_uint(true, bitmap_full_from(bmap, 128, 129));
+	expect_eq_uint(true, bitmap_full_from(bmap, 255, 256));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 255, 256));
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
+
+	for (start = 0; start <= 256; start++) {
+		for (end = start; end <= 256; end++) {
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
@@ -1607,6 +1698,7 @@ static void __init selftest(void)
 	test_for_each_set_clump8();
 	test_for_each_set_bit_wrap();
 	test_bitmap_find_next_zero_area_off();
+	test_bitmap_empty_full_from();
 }
 
 KSTM_MODULE_LOADERS(test_bitmap);
-- 
2.56.1

